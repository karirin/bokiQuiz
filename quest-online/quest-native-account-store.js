"use strict";
const {isDeepStrictEqual} = require("node:util");

function createNativeAccountStore({databaseURL, projectID, getAccessToken, emulatorHost = process.env.FIREBASE_DATABASE_EMULATOR_HOST,
  fetchImpl = globalThis.fetch, timeoutMillis = 20000, maxConcurrent = 4}) {
  const origin = new URL(databaseURL);
  if (origin.protocol !== "https:" || origin.username || origin.password || origin.pathname !== "/" ||
    !origin.hostname.startsWith(projectID + "-default-rtdb.") || !/\.(firebaseio\.com|firebasedatabase\.app)$/.test(origin.hostname)) throw new Error("Unexpected legacy account database");
  const roots = new Set(["users", "friends", "friendRequests", "sentFriendRequests", "userBattles", "friendCodes", "userGuild", "battles",
    "friendCheerHistory", "helperHistory", "friendGreetings", "friendCheers", "helperUsage", "battleUsage", "guilds", "guildIndex", "guildInviteCodes"]);
  let running = 0; const waiting = [];
  async function limited(action) {
    if (running >= maxConcurrent) await new Promise(resolve => waiting.push(resolve));
    else running++;
    try { return await action(); }
    finally { const next = waiting.shift(); if (next) next(); else running--; }
  }
  async function request(path, method, body, headers = {}) {
    const segments = path.split("/");
    if (segments.length < 2 || !roots.has(segments[0]) || segments.some(segment => !segment || /[.#$\[\]/\u0000-\u001f\u007f]/u.test(segment))) throw new Error("Invalid scoped legacy deletion path");
    return limited(async () => {
      const encoded = segments.map(encodeURIComponent).join("/") + ".json";
      const url = emulatorHost ? `http://${emulatorHost}/${encoded}?ns=${encodeURIComponent(projectID + "-default-rtdb")}` : new URL(encoded, origin).href;
      const token = emulatorHost ? "owner" : await getAccessToken();
      if (!token || typeof token !== "string") throw new Error("Missing legacy cleanup credential");
      const response = await fetchImpl(url, {method, headers: {Authorization: "Bearer " + token, ...headers,
        ...(body === undefined ? {} : {"Content-Type": "application/json"})}, ...(body === undefined ? {} : {body: JSON.stringify(body)}), signal: AbortSignal.timeout(timeoutMillis)});
      if (response.status === 412) return {conflict: true};
      if (!response.ok) { const error = new Error("Legacy account operation returned HTTP " + response.status); error.status = response.status; throw error; }
      return {value: method === "GET" ? await response.json() : null, etag: response.headers.get("etag")};
    });
  }
  return {
    get: async path => (await request(path, "GET")).value,
    remove: async path => { await request(path, "DELETE"); },
    compareAndSet: async (path, expected, value) => {
      const current = await request(path, "GET", undefined, {"X-Firebase-ETag": "true"});
      if (!isDeepStrictEqual(current.value, expected)) return false;
      if (!current.etag) throw new Error("Missing native deletion revision");
      const written = await request(path, "PUT", value, {"if-match": current.etag});
      return written.conflict !== true;
    },
  };
}
module.exports = {createNativeAccountStore};
