"use strict";
const RELEASE_PATH = "questNativeSocialRelease/current";
const validKey = (value) => typeof value === "string" && value.length > 0 && value.length <= 200 && !/[.#$\[\]/\x00-\x1f\x7f]/.test(value);
function releaseEnabled(release, kind, now) {
  if (release?.active !== true || release.protocolVersion !== 1 || release.strictRulesVersion !== 1 || !Number.isFinite(release.cutoverAt) ||
      release.cutoverAt <= 0 || release.cutoverAt > now) return false;
  if (kind === "referral") return release.referralActive === true && release.strictRulesVersion === 1 && release.receiptProtectionVersion === 1;
  return release.notificationsActive === true && (kind !== "review" || release.reviewRemindersActive === true);
}
async function accountAvailable({store, auth}, uid) {
  if (!validKey(uid) || uid.length > 128 || (await store.doc(`questDeletedAccounts/${uid}`).get()).exists) return false;
  try { return (await auth.getUser(uid)).disabled !== true; }
  catch (error) { if (["auth/user-not-found","auth/invalid-uid"].includes(error.code)) return false; throw error; }
}
async function referralReady({store,db,clock=Date.now}) {
  const release = (await store.doc(RELEASE_PATH).get()).data();
  if (!releaseEnabled(release, "referral", clock())) return null;
  if ((await db.ref("referralPolicyV1/cutoverAt").get()).val() !== release.cutoverAt) return null;
  return release;
}
function buildNativeReferralAvailability(deps) {
  return async (request) => {
    if (!request.auth?.uid || !(await accountAvailable(deps, request.auth.uid))) {
      throw deps.createError("unauthenticated", "Authentication required");
    }
    const ready = await referralReady(deps);
    return {protocolVersion:1,available:!!ready,rewardCoins:5000,requiresApple:true,oncePerApple:true};
  };
}
function wrapNativeReferralHandler(deps) {
  return async (event) => {
    const release = await referralReady(deps);
    if (!release) return false;
    const {inviteeUid,inviterUid} = event.params || {};
    if (![inviteeUid,inviterUid].every(validKey) || inviteeUid === inviterUid ||
        !(await accountAvailable(deps,inviteeUid)) || !(await accountAvailable(deps,inviterUid))) return false;
    return deps.handler(event,release);
  };
}
module.exports={RELEASE_PATH,validKey,releaseEnabled,accountAvailable,referralReady,buildNativeReferralAvailability,wrapNativeReferralHandler};
