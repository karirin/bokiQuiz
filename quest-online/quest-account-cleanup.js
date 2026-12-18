"use strict";
const {createNativePathRemover, buildNativeAccountCleanup} = require("./quest-native-account-cleanup");
const {createNativeAccountStore} = require("./quest-native-account-store");
const {buildLegacySocialAccountCleanup, mergeLegacySocialContext} = require("./quest-legacy-social-account-cleanup");

function buildQuestAccountCleanup({firestore, databaseURL, projectID, getAccessToken, ownerRoots, privateCollections,
  privateUserQueryCollections = [],
  now = Date.now, emulatorHost = process.env.FIREBASE_DATABASE_EMULATOR_HOST, nativeStore, removeNativePath}) {
  const config = {databaseURL, projectID, getAccessToken, emulatorHost};
  const store = firestore();
  if (!Array.isArray(privateUserQueryCollections) || privateUserQueryCollections.some(name =>
    typeof name !== "string" || !/^[A-Za-z][A-Za-z0-9]{0,99}$/.test(name))) throw new Error("Invalid private cleanup collection");
  async function purgePrivateUserQueries(uid) {
    for (const name of privateUserQueryCollections) {
      const query = store.collection(name).where("uid", "==", uid).limit(250);
      while (true) {
        const snapshot = await query.get();
        if (snapshot.docs.length === 0) break;
        const batch = store.batch();
        for (const document of snapshot.docs) batch.delete(document.ref);
        await batch.commit();
        if (snapshot.docs.length < 250) break;
      }
    }
  }
  const legacy = buildLegacySocialAccountCleanup({store: nativeStore || createNativeAccountStore(config), taskStore: {
    get: async uid => (await store.collection("questAccountDeletionTasks").doc(uid).get()).data()?.legacySocial || null,
    save: async (uid, incoming) => {
      const ref = store.collection("questAccountDeletionTasks").doc(uid);
      await store.runTransaction(async transaction => {
        const before = (await transaction.get(ref)).data()?.legacySocial;
        transaction.set(ref, {legacySocial: mergeLegacySocialContext(before, incoming)}, {merge: true});
      });
    },
  }});
  const native = buildNativeAccountCleanup({firestore: store, paths: ownerRoots,
    removeNativePath: removeNativePath || createNativePathRemover(config),
    prepareNativeAccountCleanup: async uid => {
      const result = await legacy(uid);
      await store.collection("questDeletedAccounts").doc(uid).set({legacyResidual: result.residual || []}, {merge: true});
    }, now});
  return async user => {
    const uid = user?.uid;
    if (typeof uid !== "string" || !uid || uid.length > 128 || /[.#$\[\]/\u0000-\u001f\u007f]/u.test(uid)) throw new Error("Invalid deleted account UID");
    // The marker precedes deletion so queued writes cannot recreate a private
    // backup after its cleanup. It is server-owned and intentionally has no TTL.
    await store.collection("questDeletedAccounts").doc(uid).set({deletedAtMillis: now()}, {merge: true});
    await Promise.all(privateCollections.map(name => store.recursiveDelete(store.collection(name).doc(uid))));
    await purgePrivateUserQueries(uid);
    return native(uid);
  };
}
module.exports = {buildQuestAccountCleanup};
