"use strict";
const {isDeepStrictEqual} = require("node:util");
const MAX_ATTEMPTS = 5;
const own = (object, key) => Object.prototype.hasOwnProperty.call(object, key);
const object = value => value !== null && typeof value === "object" && !Array.isArray(value);
const valueAt = (value, key) => object(value) && own(value, key) ? value[key] : undefined;
const clone = value => value == null ? null : structuredClone(value);
const nullable = value => value === undefined ? null : value;
function segment(value) {
  if (typeof value !== "string" || !value.length || value.length > 768 || /[.#$\[\]/\u0000-\u001f\u007f]/u.test(value)) {
    throw Object.assign(new Error("Invalid legacy social path segment"), {code: "LEGACY_INVALID_ID"});
  }
  return value;
}
function union(...arrays) { return [...new Set(arrays.flat().map(segment))].sort(); }
function context(uid, value) {
  if (value == null) return {schema: 1, uid, peers: [], battleIDs: [], battleFacts: [], friendCodes: [], guilds: [], notes: [], completed: false};
  if (!object(value) || value.schema !== 1 || value.uid !== uid) throw Object.assign(new Error("Invalid legacy cleanup task owner/schema"), {code: "LEGACY_INVALID_TASK"});
  return value;
}
/** Use this inside taskStore.save's transaction, never overwrite accumulated IDs. */
function mergeLegacySocialContext(existing, incoming) {
  const uid = segment(incoming.uid), a = context(uid, existing), b = context(uid, incoming);
  const battleFacts = [];
  for (const fact of [...(a.battleFacts || []), ...(b.battleFacts || [])]) {
    const id = segment(fact.id), old = battleFacts.find(item => item.id === id);
    if (old) old.peers = union(old.peers, fact.peers || []);
    else battleFacts.push({id, peers: union(fact.peers || [])});
  }
  const guilds = [];
  for (const guild of [...(a.guilds || []), ...(b.guilds || [])]) {
    const id = segment(guild.id), old = guilds.find(item => item.id === id);
    if (old) { old.scopes = union(old.scopes, guild.scopes || []); old.inviteCodes = union(old.inviteCodes, guild.inviteCodes || []); }
    else guilds.push({id, scopes: union(guild.scopes || []), inviteCodes: union(guild.inviteCodes || [])});
  }
  return {schema: 1, uid, peers: union(a.peers || [], b.peers || []), battleIDs: union(a.battleIDs || [], b.battleIDs || []),
    battleFacts: battleFacts.sort((x, y) => x.id < y.id ? -1 : x.id > y.id ? 1 : 0),
    friendCodes: union(a.friendCodes || [], b.friendCodes || []), guilds: guilds.sort((x, y) => x.id < y.id ? -1 : x.id > y.id ? 1 : 0),
    notes: [...new Set([...(a.notes || []), ...(b.notes || [])])].sort(), completed: a.completed === true || b.completed === true};
}
function deleteAt(root, path) {
  let target = root;
  for (const key of path.slice(0, -1)) { if (!object(target) || !own(target, key)) return; target = target[key]; }
  if (object(target)) delete target[path.at(-1)];
}
function removePersonalGuildData(guild, uid) {
  const next = clone(guild);
  deleteAt(next, ["members", uid]);
  deleteAt(next, ["guildBoss", "current", "players", uid]);
  for (const week of Object.keys(valueAt(next, "raid") || {})) deleteAt(next, ["raid", week, "players", uid]);
  const rankClaims = valueAt(valueAt(next, "guildProgress"), "rankRewardClaims");
  for (const rank of Object.keys(object(rankClaims) ? rankClaims : {})) deleteAt(next, ["guildProgress", "rankRewardClaims", rank, uid]);
  const missions = valueAt(next, "guildMissions");
  const containers = [["guildMissions", "lifetime"]];
  const weeks = valueAt(missions, "weekly");
  for (const week of Object.keys(object(weeks) ? weeks : {})) containers.push(["guildMissions", "weekly", week]);
  for (const path of containers) {
    let box = next;
    for (const key of path) box = valueAt(box, key);
    if (!object(box)) continue;
    deleteAt(next, [...path, "players", uid]);
    for (const field of ["loginDays", "activityDays", "claims"]) {
      const values = valueAt(box, field);
      for (const key of Object.keys(object(values) ? values : {})) deleteAt(next, [...path, field, key, uid]);
    }
  }
  const feed = valueAt(next, "feed");
  for (const [id, item] of Object.entries(object(feed) ? feed : {})) if (valueAt(item, "uid") === uid) deleteAt(next, ["feed", id]);
  return next;
}
function cleanedGuild(guild, uid) {
  if (!object(guild) || !object(valueAt(guild, "members"))) throw Object.assign(new Error("Malformed native guild membership"), {code: "LEGACY_INVALID_GUILD"});
  const next = removePersonalGuildData(guild, uid), members = Object.keys(next.members);
  // An already empty unrelated guild is not an account-owned deletion target.
  if (!members.length) return own(guild.members, uid) || guild.leaderUid === uid ? null : next;
  if (next.leaderUid === uid) {
    const joined = id => {
      const time = valueAt(valueAt(next.members, id), "joinedAt");
      return typeof time === "number" && Number.isFinite(time) ? time : Infinity;
    };
    next.leaderUid = members.sort((a, b) => joined(a) - joined(b) || (a < b ? -1 : a > b ? 1 : 0))[0];
  }
  if (own(next, "memberCount")) next.memberCount = members.length;
  return next;
}
function guildInfo(id, guild) {
  const scope = valueAt(guild, "indexScope") || valueAt(guild, "targetExam") || "all";
  const invite = valueAt(guild, "inviteCode");
  return {id: segment(id), scopes: [segment(scope)], inviteCodes: typeof invite === "string" && invite.length ? [segment(invite)] : []};
}
/** store.get/CAS/remove are exact-path operations; taskStore.save must atomically use mergeLegacySocialContext. */
function buildLegacySocialAccountCleanup({store, taskStore}) {
  if (!store || !taskStore) throw new TypeError("store and private taskStore are required");
  return async function cleanup(uid) {
    segment(uid);
    let task = context(uid, await taskStore.get(uid));
    async function persist(patch) {
      const delta = {...context(uid, null), ...patch, uid};
      task = mergeLegacySocialContext(await taskStore.get(uid), mergeLegacySocialContext(task, delta));
      await taskStore.save(uid, task);
      task = mergeLegacySocialContext(task, await taskStore.get(uid) || task);
    }
    async function cas(path, transform) {
      for (let attempt = 0; attempt < MAX_ATTEMPTS; attempt++) {
        const before = nullable(await store.get(path)), after = nullable(transform(clone(before)));
        if (isDeepStrictEqual(before, after)) return after;
        if (await store.compareAndSet(path, before, after)) return after;
      }
      throw Object.assign(new Error("Legacy cleanup changed concurrently; retry the saved task"), {code: "LEGACY_CAS_RETRY", path});
    }
    const roots = ["friends", "friendRequests", "sentFriendRequests", "userBattles"];
    const snapshots = await Promise.all(roots.map(root => store.get(`${root}/${uid}`)));
    const peerIDs = snapshots.slice(0, 3).flatMap(value => Object.keys(object(value) ? value : {})).filter(id => id !== uid);
    const battleIDs = Object.keys(object(snapshots[3]) ? snapshots[3] : {});
    const [code, membership] = await Promise.all([store.get(`users/${uid}/friendCode`), store.get(`userGuild/${uid}`)]);
    const notes = [];
    if (code != null && typeof code !== "string") notes.push("Malformed own friendCode was not expanded into a global search");
    if (membership != null && typeof membership !== "string") notes.push("Malformed own userGuild was not expanded into a global search");
    await persist({peers: peerIDs, battleIDs, friendCodes: typeof code === "string" && code ? [code] : [],
      guilds: typeof membership === "string" && membership ? [{id: membership, scopes: [], inviteCodes: []}] : [], notes});
    // Persist each battle's reverse IDs before removing the shared record or either index.
    for (const id of task.battleIDs) {
      let removed = false;
      for (let attempt = 0; attempt < MAX_ATTEMPTS; attempt++) {
        const before = nullable(await store.get(`battles/${id}`));
        if (before == null) { removed = true; break; }
        const participants = [valueAt(before, "challengerUid"), valueAt(before, "opponentUid")];
        if (!participants.includes(uid)) break;
        const peers = participants.filter(value => typeof value === "string" && value && value !== uid);
        await persist({peers, battleFacts: [{id, peers}]});
        if (await store.compareAndSet(`battles/${id}`, before, null)) { removed = true; break; }
        if (attempt === MAX_ATTEMPTS - 1) throw Object.assign(new Error("Battle changed concurrently"), {code: "LEGACY_CAS_RETRY", path: `battles/${id}`});
      }
      if (removed) for (const peer of task.battleFacts.find(fact => fact.id === id)?.peers || []) await cas(`userBattles/${peer}/${id}`, () => null);
    }
    for (const peer of task.peers) {
      for (const root of ["friends", "friendRequests", "sentFriendRequests"]) await cas(`${root}/${peer}/${uid}`, () => null);
      for (const [root, field] of [["friendCheerHistory", "senderUid"], ["helperHistory", "borrowerUid"]]) {
        const entries = await store.get(`${root}/${peer}`);
        for (const [id, entry] of Object.entries(object(entries) ? entries : {})) {
          if (valueAt(entry, field) !== uid) continue;
          segment(id); await cas(`${root}/${peer}/${id}`, current => valueAt(current, field) === uid ? null : current);
        }
      }
      for (const root of ["friendGreetings", "friendCheers", "helperUsage", "battleUsage"]) {
        const days = await store.get(`${root}/${peer}`);
        for (const [day, values] of Object.entries(object(days) ? days : {})) {
          if (!object(values) || !own(values, uid)) continue;
          segment(day); await cas(`${root}/${peer}/${day}/${uid}`, () => null);
        }
      }
    }
    for (const friendCode of task.friendCodes) await cas(`friendCodes/${friendCode}`, current => current === uid ? null : current);
    for (const remembered of task.guilds) {
      let stable = false;
      for (let attempt = 0; attempt < MAX_ATTEMPTS; attempt++) {
        const path = `guilds/${remembered.id}`, before = nullable(await store.get(path));
        if (before != null) {
          await persist({guilds: [guildInfo(remembered.id, before)]});
          const after = cleanedGuild(before, uid);
          if (!isDeepStrictEqual(before, after) && !await store.compareAndSet(path, before, after)) continue;
        }
        const current = nullable(await store.get(path));
        if (current != null && !isDeepStrictEqual(cleanedGuild(current, uid), current)) continue;
        const info = task.guilds.find(guild => guild.id === remembered.id);
        for (const scope of info.scopes) {
          // No index is created. Re-read authoritative membership after updating an existing row.
          await cas(`guildIndex/${scope}/${remembered.id}`, row => {
            if (current == null) return null;
            if (!object(row)) return row;
            return {...row, memberCount: Object.keys(current.members).length, ...(typeof current.leaderUid === "string" ? {leaderUid: current.leaderUid} : {})};
          });
        }
        if (!isDeepStrictEqual(current, nullable(await store.get(path)))) continue;
        if (current == null) for (const invite of info.inviteCodes) await cas(`guildInviteCodes/${invite}`, value => value === remembered.id ? null : value);
        stable = true; break;
      }
      if (!stable) throw Object.assign(new Error("Guild changed concurrently"), {code: "LEGACY_CAS_RETRY", path: `guilds/${remembered.id}`});
    }
    await cas(`userGuild/${uid}`, current => task.guilds.some(guild => guild.id === current) ? null : current);
    // Exact own indices only. App-specific owner roots are deleted by the outer handler afterwards.
    for (const root of roots) await store.remove(`${root}/${uid}`);
    await persist({completed: true, notes: ["Only indexed peers/battles and userGuild-discovered guilds were visited; orphan reverse relations and histories outside that known scope may remain. No reward/payment callbacks were run."]});
    return {uid, completed: true, peerCount: task.peers.length, battleCount: task.battleIDs.length, guildCount: task.guilds.length, residual: task.notes};
  };
}
module.exports = {buildLegacySocialAccountCleanup, mergeLegacySocialContext};
