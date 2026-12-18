"use strict";

function createNativePathRequest({databaseURL, projectID, getAccessToken, emulatorHost = process.env.FIREBASE_DATABASE_EMULATOR_HOST, fetchImpl = globalThis.fetch, timeoutMillis = 20000}) {
  const origin = new URL(databaseURL);
  if (origin.protocol !== "https:" || origin.username || origin.password || origin.pathname !== "/" ||
      !origin.hostname.startsWith(projectID + "-default-rtdb.") ||
      !/\.(firebaseio\.com|firebasedatabase\.app)$/.test(origin.hostname)) throw new Error("Unexpected native account database");
  return async function requestNativePath(segments, method, value) {
    if (!Array.isArray(segments) || segments.length !== 2 || segments.some(segment => typeof segment !== "string" || !segment || segment.includes("/"))) throw new Error("Invalid native account deletion path");
    const path = segments.map(encodeURIComponent).join("/") + ".json";
    const url = emulatorHost ? `http://${emulatorHost}/${path}?ns=${encodeURIComponent(projectID + "-default-rtdb")}` : new URL(path, origin).href;
    const token = emulatorHost ? "owner" : await getAccessToken();
    if (typeof token !== "string" || !token) throw new Error("Missing native account cleanup credential");
    const response = await fetchImpl(url, {method, headers: {Authorization: "Bearer " + token, ...(method === "PUT" ? {"Content-Type": "application/json"} : {})},
      ...(method === "PUT" ? {body: JSON.stringify(value)} : {}), signal: AbortSignal.timeout(timeoutMillis)});
    if (!response.ok) {
      const error = new Error("Native account deletion returned HTTP " + response.status);
      error.status = response.status;
      throw error;
    }
  };
}

function createNativePathRemover(options) {
  const request = createNativePathRequest(options);
  return segments => request(segments, "DELETE");
}

function createNativeAccountMarker(options) {
  const request = createNativePathRequest(options);
  return uid => request(["deletedAccountsV1", uid], "PUT", true);
}

function buildNativeAccountCleanup({firestore, removeNativePath, markNativeAccountDeleted, prepareNativeAccountCleanup, paths, now = Date.now}) {
  const roots = [...new Set(paths)];
  if (!roots.length || roots.some(root => typeof root !== "string" || !/^[A-Za-z][A-Za-z0-9]*$/.test(root))) throw new Error("Invalid native account cleanup roots");
  return async function cleanupNativeAccount(uid) {
    if (typeof uid !== "string" || !uid || uid.length > 128 || uid.includes("/")) throw new Error("Invalid deleted account UID");
    const task = firestore.collection("questAccountDeletionTasks").doc(uid);
    await task.set({nativeDataPending: true, state: "pending", requestedAtMillis: now(), paths: roots}, {merge: true});
    const errors = [];
    if (markNativeAccountDeleted) {
      try { await markNativeAccountDeleted(uid); } catch (error) { errors.push(error); }
    }
    if (!errors.length && prepareNativeAccountCleanup) {
      try { await prepareNativeAccountCleanup(uid); } catch (error) { errors.push(error); }
    }
    if (!errors.length) {
      const results = await Promise.allSettled(roots.map(root => removeNativePath([root, uid])));
      errors.push(...results.filter(result => result.status === "rejected").map(result => result.reason));
    }
    if (!errors.length) {
      await task.delete();
      return {completed: true, deferred: false};
    }
    const disabled = errors.every(error => error?.status === 423);
    await task.set({nativeDataPending: true, state: disabled ? "databaseDisabled" : "retrying",
      lastAttemptAtMillis: now(), lastStatuses: errors.map(error => Number.isInteger(error?.status) ? error.status : 0)}, {merge: true});
    // An owner-disabled database needs an explicit recovery decision. Keep a private
    // durable deletion record without turning that decision into a retry storm.
    if (disabled) return {completed: false, deferred: true};
    throw new AggregateError(errors, "Native account cleanup must be retried");
  };
}

module.exports = {createNativePathRemover, createNativeAccountMarker, buildNativeAccountCleanup};
