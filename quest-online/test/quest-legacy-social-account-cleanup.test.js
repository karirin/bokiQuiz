"use strict";
const test = require("node:test"), assert = require("node:assert/strict");
const {isDeepStrictEqual} = require("node:util");
const {buildLegacySocialAccountCleanup, mergeLegacySocialContext} = require("../quest-legacy-social-account-cleanup");
const copy = value => value == null ? null : structuredClone(value);
function at(root, path) { let value = root; for (const key of path.split("/")) { if (value == null || !Object.hasOwn(value, key)) return null; value = value[key]; } return copy(value); }
function put(root, path, value) {
  const keys = path.split("/"); let parent = root;
  for (const key of keys.slice(0, -1)) { if (!Object.hasOwn(parent, key) || typeof parent[key] !== "object" || parent[key] === null) Object.defineProperty(parent, key, {value: {}, writable: true, configurable: true, enumerable: true}); parent = parent[key]; }
  const key = keys.at(-1); if (value == null) delete parent[key]; else Object.defineProperty(parent, key, {value: copy(value), writable: true, configurable: true, enumerable: true});
}
function fixture(data = {}) {
  const store = {data: copy(data), reads: [], mutations: [], onCAS: null, onRemove: null,
    async get(path) { this.reads.push(path); assert(path.split("/").length >= 2, "No root collection scan: " + path); return at(this.data, path); },
    async compareAndSet(path, expected, next) { if (this.onCAS && await this.onCAS(path, expected, next) === false) return false; if (!isDeepStrictEqual(at(this.data, path), expected)) return false; this.mutations.push([path, copy(next)]); put(this.data, path, next); return true; },
    async remove(path) { if (this.onRemove) await this.onRemove(path); this.mutations.push([path, null]); put(this.data, path, null); }};
  const taskStore = {records: new Map(), saves: 0, onSave: null, async get(uid) {return copy(this.records.get(uid));}, async save(uid, context) {this.saves++; if (this.onSave) await this.onSave(uid, context); this.records.set(uid, mergeLegacySocialContext(this.records.get(uid), context));}};
  return {store, taskStore, cleanup: buildLegacySocialAccountCleanup({store, taskStore})};
}
function sharedGuild(members = {u: {joinedAt: 1}, p: {joinedAt: 20}}) {
  return {name: "Guild", indexScope: "all", leaderUid: "u", inviteCode: "INVITE", members,
    guildProgress: {totalExperience: 9999, rankRewardClaims: {bronze: {u: true, p: true}}},
    guildBoss: {summonCorrectAnswers: 88, current: {bossHP: 777, bossMaxHP: 1000, players: {u: {totalDamage: 300, name: "U"}, p: {totalDamage: 23, name: "P"}}}},
    raid: {oldWeek: {bossHP: 555, players: {u: {name: "U"}, p: {name: "P"}}}},
    guildMissions: {weekly: {week: {counters: {answers: 50}, players: {u: {answers: 10}, p: {answers: 40}}, loginDays: {day: {u: true, p: true}}, activityDays: {day: {u: true, p: true}}, claims: {mission: {u: true, p: true}}}}, lifetime: {counters: {loginDays: 100}, loginDays: {day: {u: true, p: true}}, claims: {mission: {u: true, p: true}}}},
    feed: {mine: {uid: "u", name: "U"}, other: {uid: "p", name: "P"}}};
}
test("known graph only: reverse edges, scoped histories and day maps; other rewards untouched", async () => {
  const f = fixture({users: {u: {friendCode: "CODE"}, p: {money: 700}}, friendCodes: {CODE: "u", OTHER: "z"},
    friends: {u: {p: {since: 1}}, p: {u: {since: 1}, z: {since: 2}}},
    friendRequests: {u: {incoming: {}}, outgoing: {u: {}, z: {}}}, sentFriendRequests: {u: {outgoing: {}}, incoming: {u: {}, z: {}}},
    friendCheerHistory: {p: {mine: {senderUid: "u"}, keep: {senderUid: "z"}}, unknown: {orphan: {senderUid: "u"}}},
    helperHistory: {p: {mine: {borrowerUid: "u"}, keep: {borrowerUid: "z"}}}, helperThanks: {p: {pendingCoins: 999}},
    friendGreetings: {p: {day: {u: true, z: true}}}, friendCheers: {p: {day: {u: true, z: true}}}, helperUsage: {p: {day: {u: true, z: true}}}, battleUsage: {p: {day: {u: true, z: true}}}});
  const result = await f.cleanup("u");
  assert.equal(at(f.store.data, "friends/p/u"), null); assert.deepEqual(at(f.store.data, "friends/p/z"), {since: 2});
  assert.equal(at(f.store.data, "friendRequests/outgoing/u"), null); assert.equal(at(f.store.data, "sentFriendRequests/incoming/u"), null);
  assert.equal(at(f.store.data, "friendCheerHistory/p/mine"), null); assert.equal(at(f.store.data, "helperHistory/p/mine"), null);
  assert.deepEqual(at(f.store.data, "friendCheerHistory/unknown/orphan"), {senderUid: "u"});
  for (const root of ["friendGreetings", "friendCheers", "helperUsage", "battleUsage"]) assert.deepEqual(at(f.store.data, root + "/p/day"), {z: true});
  assert.deepEqual(at(f.store.data, "helperThanks/p"), {pendingCoins: 999}); assert.deepEqual(at(f.store.data, "users/p"), {money: 700});
  assert.equal(at(f.store.data, "friendCodes/CODE"), null); assert.equal(at(f.store.data, "friendCodes/OTHER"), "z");
  assert(result.completed && result.residual.some(note => note.includes("outside"))); assert(f.taskStore.records.has("u"));
  const after = copy(f.store.data); await f.cleanup("u"); assert.deepEqual(f.store.data, after); assert.deepEqual(f.taskStore.records.get("u").peers, ["incoming", "outgoing", "p"]);
});
test("metadata save failure performs no RTDB mutation", async () => {
  const f = fixture({friends: {u: {p: true}, p: {u: true}}}); f.taskStore.onSave = () => {throw Error("disk");};
  await assert.rejects(f.cleanup("u"), /disk/); assert.deepEqual(f.store.mutations, []);
});
test("retry uses private captured IDs after owner index vanished", async () => {
  const f = fixture({friends: {u: {p: true}, p: {u: true}}, friendRequests: {p: {u: true}}}); let failed = false;
  f.store.onCAS = path => {if (path === "friendRequests/p/u" && !failed) {failed = true; put(f.store.data, "friends/u", null); throw Error("connection");}};
  await assert.rejects(f.cleanup("u"), /connection/); assert.deepEqual(f.taskStore.records.get("u").peers, ["p"]);
  await f.cleanup("u"); assert.equal(at(f.store.data, "friendRequests/p/u"), null);
});
test("friend code reused by another account is preserved after a CAS race", async () => {
  const f = fixture({users: {u: {friendCode: "CODE"}}, friendCodes: {CODE: "u"}}); let raced = false;
  f.store.onCAS = path => {if (path === "friendCodes/CODE" && !raced) {raced = true; put(f.store.data, path, "new-owner"); return false;}};
  await f.cleanup("u"); assert.equal(at(f.store.data, "friendCodes/CODE"), "new-owner");
});
test("persistent CAS conflict is bounded and keeps resumable context", async () => {
  const f = fixture({friends: {u: {p: true}, p: {u: true}}}); let calls = 0;
  f.store.onCAS = path => {if (path === "friends/p/u") {calls++; return false;}};
  await assert.rejects(f.cleanup("u"), error => error.code === "LEGACY_CAS_RETRY"); assert.equal(calls, 5); assert.deepEqual(f.taskStore.records.get("u").peers, ["p"]); assert.deepEqual(at(f.store.data, "friends/u"), {p: true});
});
test("guild leader transfers to oldest joinedAt then UID; personal entries only", async () => {
  const guild = sharedGuild({u: {joinedAt: 1}, z: {joinedAt: 10}, a: {joinedAt: 10}, missing: {name: "no date"}});
  const f = fixture({userGuild: {u: "g"}, guilds: {g: guild}, guildIndex: {all: {g: {leaderUid: "u", memberCount: 4, guildExperience: 9999}}}, guildInviteCodes: {INVITE: "g"}});
  await f.cleanup("u"); const after = at(f.store.data, "guilds/g"); assert.equal(after.leaderUid, "a"); assert(!Object.hasOwn(after.members, "u")); assert.equal(at(f.store.data, "guildIndex/all/g/memberCount"), 3);
  assert.equal(after.guildProgress.totalExperience, 9999); assert.equal(after.guildBoss.current.bossHP, 777); assert.deepEqual(after.guildBoss.current.players, {p: {totalDamage: 23, name: "P"}});
  assert.deepEqual(after.guildProgress.rankRewardClaims.bronze, {p: true}); assert.deepEqual(after.guildMissions.weekly.week.players, {p: {answers: 40}}); assert.deepEqual(after.guildMissions.weekly.week.counters, {answers: 50});
  for (const field of ["claims", "loginDays", "activityDays"]) assert(!JSON.stringify(after.guildMissions.weekly.week[field]).includes('"u"'));
  assert.deepEqual(after.feed, {other: {uid: "p", name: "P"}}); assert.equal(at(f.store.data, "guildInviteCodes/INVITE"), "g"); assert.equal(at(f.store.data, "userGuild/u"), null);
});
test("deleting a non-leader keeps the live leader and other members", async () => {
  const guild = sharedGuild(); guild.leaderUid = "p";
  const f = fixture({userGuild: {u: "g"}, guilds: {g: guild}, guildIndex: {all: {g: {memberCount: 2, leaderUid: "p"}}}});
  await f.cleanup("u"); assert.equal(at(f.store.data, "guilds/g/leaderUid"), "p"); assert.equal(at(f.store.data, "guildIndex/all/g/memberCount"), 1);
});
test("last member removes only its guild/index and still-matching invite", async () => {
  const guild = sharedGuild({u: {joinedAt: 1}}); delete guild.indexScope; guild.targetExam = "legacy";
  const f = fixture({userGuild: {u: "g"}, guilds: {g: guild, other: {members: {z: {}}}}, guildIndex: {legacy: {g: {memberCount: 1}, other: {memberCount: 1}}}, guildInviteCodes: {INVITE: "new-guild"}});
  await f.cleanup("u"); assert.equal(at(f.store.data, "guilds/g"), null); assert.equal(at(f.store.data, "guildIndex/legacy/g"), null); assert.equal(at(f.store.data, "guildInviteCodes/INVITE"), "new-guild"); assert.deepEqual(at(f.store.data, "guilds/other"), {members: {z: {}}});
});
test("guild metadata survives failure immediately after last-guild CAS", async () => {
  const f = fixture({userGuild: {u: "g"}, guilds: {g: sharedGuild({u: {joinedAt: 1}})}, guildIndex: {all: {g: {memberCount: 1}}}, guildInviteCodes: {INVITE: "g"}}); let fail = false;
  f.store.onCAS = (path, before, after) => {if (path === "guilds/g" && after === null) fail = true;};
  const get = f.store.get.bind(f.store); f.store.get = async path => {if (path === "guilds/g" && fail) {fail = false; throw Error("disconnected");} return get(path);};
  await assert.rejects(f.cleanup("u"), /disconnected/); assert.deepEqual(f.taskStore.records.get("u").guilds[0].inviteCodes, ["INVITE"]);
  f.store.onCAS = null; await f.cleanup("u"); assert.equal(at(f.store.data, "guildInviteCodes/INVITE"), null); assert.equal(at(f.store.data, "guildIndex/all/g"), null);
});
test("concurrent join defeats last-member deletion; re-read preserves the new member", async () => {
  const f = fixture({userGuild: {u: "g"}, guilds: {g: sharedGuild({u: {joinedAt: 1}})}, guildIndex: {all: {g: {memberCount: 1, leaderUid: "u"}}}}); let raced = false;
  f.store.onCAS = path => {if (path === "guilds/g" && !raced) {raced = true; put(f.store.data, "guilds/g/members/new", {joinedAt: 2}); return false;}};
  await f.cleanup("u"); assert.deepEqual(at(f.store.data, "guilds/g/members"), {new: {joinedAt: 2}}); assert.equal(at(f.store.data, "guildIndex/all/g/memberCount"), 1); assert.equal(at(f.store.data, "guilds/g/leaderUid"), "new");
});
test("member-count refresh retries when membership changes during index update", async () => {
  const f = fixture({userGuild: {u: "g"}, guilds: {g: sharedGuild()}, guildIndex: {all: {g: {memberCount: 2, leaderUid: "u", guildExperience: 123}}}}); let changed = false;
  f.store.onCAS = path => {if (path === "guildIndex/all/g" && !changed) {changed = true; put(f.store.data, "guilds/g/members/new", {joinedAt: 50});}};
  await f.cleanup("u"); assert.equal(at(f.store.data, "guildIndex/all/g/memberCount"), 2); assert.equal(at(f.store.data, "guildIndex/all/g/guildExperience"), 123);
});
test("related battles clean only matching participants; unrelated battle and rewards stay", async () => {
  const f = fixture({userBattles: {u: {mine: {}, foreign: {}}, p: {mine: {}, foreign: {}}}, battles: {mine: {challengerUid: "u", opponentUid: "p", status: "waiting"}, foreign: {challengerUid: "z", opponentUid: "p"}}, users: {p: {money: 100}}, leagueResults: {p: {paid: true}}});
  await f.cleanup("u"); assert.equal(at(f.store.data, "battles/mine"), null); assert.equal(at(f.store.data, "userBattles/p/mine"), null); assert.deepEqual(at(f.store.data, "battles/foreign"), {challengerUid: "z", opponentUid: "p"}); assert.deepEqual(at(f.store.data, "userBattles/p/foreign"), {}); assert.deepEqual(at(f.store.data, "users/p"), {money: 100}); assert.deepEqual(at(f.store.data, "leagueResults/p"), {paid: true});
});
test("battle counterpart index is recoverable after the battle was deleted", async () => {
  const f = fixture({userBattles: {u: {b: {}}, p: {b: {}}}, battles: {b: {challengerUid: "u", opponentUid: "p"}}}); let fail = true;
  f.store.onCAS = path => {if (path === "userBattles/p/b" && fail) {fail = false; throw Error("timeout");}};
  await assert.rejects(f.cleanup("u"), /timeout/); assert.equal(at(f.store.data, "battles/b"), null); assert.deepEqual(f.taskStore.records.get("u").battleFacts, [{id: "b", peers: ["p"]}]);
  put(f.store.data, "userBattles/u", null); await f.cleanup("u"); assert.equal(at(f.store.data, "userBattles/p/b"), null);
});
test("task merge is monotonic, private, owner-bound and preserves all concurrent IDs", () => {
  const a = {schema: 1, uid: "u", peers: ["a"], battleIDs: ["b"], battleFacts: [{id: "b", peers: ["a"]}], friendCodes: ["X"], guilds: [{id: "g", scopes: ["all"], inviteCodes: ["I"]}], notes: [], completed: true};
  const b = {schema: 1, uid: "u", peers: ["z"], battleIDs: ["c"], battleFacts: [{id: "b", peers: ["z"]}], friendCodes: ["Y"], guilds: [{id: "g", scopes: ["legacy"], inviteCodes: ["J"]}], notes: [], completed: false};
  const merged = mergeLegacySocialContext(a, b); assert.deepEqual(merged.peers, ["a", "z"]); assert.deepEqual(merged.battleFacts[0].peers, ["a", "z"]); assert.deepEqual(merged.guilds[0].scopes, ["all", "legacy"]); assert(merged.completed); assert.throws(() => mergeLegacySocialContext(a, {...b, uid: "other"}), /owner/);
});
test("invalid UID/path or corrupted private task fails before any RTDB mutation", async () => {
  const f = fixture(); await assert.rejects(f.cleanup("../wrong"), error => error.code === "LEGACY_INVALID_ID"); assert.equal(f.store.reads.length, 0);
  f.taskStore.records.set("u", {schema: 1, uid: "other"}); await assert.rejects(f.cleanup("u"), error => error.code === "LEGACY_INVALID_TASK"); assert.equal(f.store.mutations.length, 0);
});
test("special own property names cannot pollute prototypes", async () => {
  const f = fixture(JSON.parse('{"friends":{"__proto__":{"p":true},"p":{"__proto__":true,"other":true}}}'));
  await f.cleanup("__proto__"); assert.equal(at(f.store.data, "friends/p/__proto__"), null); assert.equal(at(f.store.data, "friends/p/other"), true); assert.equal({}.polluted, undefined);
});
