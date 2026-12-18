"use strict";
const {createHash} = require("node:crypto");
const {sendLearningReminder} = require("./learning-reminders");
const REFERRAL_REWARD_COINS = 5000;
const TIME_ZONE = "Asia/Tokyo";
const {RELEASE_PATH,releaseEnabled} = require("./native-referral-policy");
const CATEGORY_SETTING = {review_due: "learning", friend_request: "friends", battle_invite: "battles",
  battle_result: "battles", guild_reward: "guild", guild_raid_started: "guild", referral_reward: "friends"};
const object = (value) => value && typeof value === "object" && !Array.isArray(value) ? value : {};
const number = (value) => Number.isFinite(Number(value)) ? Number(value) : 0;
const safeKey = (value) => String(value).replace(/[.#$\[\]/]/g, "_").slice(0, 180);
const validKey = (value) => typeof value === "string" && value.length > 0 && value.length <= 200 && !/[.#$\[\]/\x00-\x1f\x7f]/.test(value);
const hash = (value) => createHash("sha256").update(JSON.stringify(value)).digest("hex");
function buildNativeSocial({db, store, auth, messaging, config, clock = Date.now,
  logger = {warn() {}, error() {}}}) {
  const exports = {};
  const DATABASE_EVENT_OPTIONS = {}, SCHEDULE_OPTIONS = {};
  const onValueCreated = (_options, handler) => handler;
  const onValueUpdated = onValueCreated, onValueWritten = onValueCreated, onSchedule = onValueCreated;
  const getFirestore = () => store, getAuth = () => auth, getMessaging = () => messaging;
  async function accountAvailable(uid) {
    if (!validKey(uid) || uid.length > 128) return false;
    if ((await store.collection("questDeletedAccounts").doc(uid).get()).exists) return false;
    try { return (await auth.getUser(uid)).disabled !== true; }
    catch (error) { if (["auth/user-not-found","auth/invalid-uid"].includes(error.code)) return false; throw error; }
  }
async function notificationEnabled(uid, type) {
  const setting = CATEGORY_SETTING[type];
  if (!setting) return true;
  const snapshot = await db.ref(`notificationPreferences/${uid}/${setting}`).get();
  return snapshot.val() !== false;
}

async function claimDelivery(uid, type, deliveryKey) {
  const ref = db.ref(`notificationDeliveries/${type}/${uid}/${safeKey(deliveryKey)}`);
  const result = await ref.transaction((current) => {
    if (current !== null) return;
    return clock();
  }, undefined, false);
  return {claimed: result.committed, ref};
}

async function tokenRecords(uid) {
  const snapshot = await db.ref(`pushTokens/${uid}`).get();
  const records = [];
  snapshot.forEach((child) => {
    const value = object(child.val());
    if (typeof value.token === "string" && value.token.length > 0) {
      records.push({key: child.key, token: value.token});
    }
  });
  return records;
}

async function sendToUser({uid, type, deliveryKey, title, body, data = {}, expiresAt}) {
  if (!validKey(uid) || !(await accountAvailable(uid)) || !(await notificationEnabled(uid, type))) return false;

  const records = await tokenRecords(uid);
  if (records.length === 0) return false;

  const delivery = await claimDelivery(uid, type, deliveryKey);
  if (!delivery.claimed) return false;

  const stringData = Object.fromEntries(
      Object.entries({...data, type}).map(([key, value]) => [key, String(value)]),
  );

  try {
    const response = await getMessaging().sendEachForMulticast({
      tokens: records.map((record) => record.token),
      notification: {title, body},
      data: stringData,
      apns: {
        headers: {
          "apns-priority": "10",
          ...(expiresAt ? {"apns-expiration": String(Math.floor(expiresAt / 1000))} : {}),
        },
        payload: {
          aps: {
            sound: "default",
            badge: 1,
            "thread-id": type,
          },
        },
      },
    });

    const removals = {};
    response.responses.forEach((item, index) => {
      const code = item.error?.code;
      if (code === "messaging/registration-token-not-registered" ||
          code === "messaging/invalid-registration-token") {
        removals[`pushTokens/${uid}/${records[index].key}`] = null;
      }
    });
    if (Object.keys(removals).length > 0) {
      try {
        await db.ref().update(removals);
      } catch (error) {
        logger.warn("Invalid push tokens could not be removed", {uid, error});
      }
    }

    if (response.successCount === 0) {
      await delivery.ref.remove();
      return false;
    }
    // 配信済みの通知がある時間帯は、学習へのお誘いを控える。
    // 記録の失敗で送信済み通知を再送しないよう、配信の成否とは分けて扱う。
    try {
      await db.ref(`notificationDeliveries/recent/${uid}`).transaction(
          (current) => Math.max(number(current), clock()), undefined, false,
      );
    } catch (error) {
      logger.warn("Recent push delivery could not be recorded", {uid, error});
    }
    return true;
  } catch (error) {
    await delivery.ref.remove();
    logger.error("Push delivery failed", {uid, type, deliveryKey, error});
    throw error;
  }
}

async function guildMemberIds(guildId) {
  const snapshot = await db.ref(`guilds/${guildId}/members`).get();
  return snapshot.exists() ? Object.keys(object(snapshot.val())) : [];
}

async function sendToGuild(guildId, message) {
  const members = await guildMemberIds(guildId);
  await Promise.all(members.map((uid) => sendToUser({...message, uid})));
}

exports.notifyFriendRequest = onValueCreated(
    {...DATABASE_EVENT_OPTIONS, ref: "/friendRequests/{toUid}/{fromUid}"},
    async (event) => {
      const value = object(event.data.val());
      const fromUid = event.params.fromUid;
      const name = value.name || "冒険者";
      await sendToUser({
        uid: event.params.toUid,
        type: "friend_request",
        deliveryKey: fromUid,
        title: "フレンド申請が届きました",
        body: `${name}さんからフレンド申請が届いています。`,
        data: {fromUid},
      });
    },
);

exports.notifyBattleStatus = onValueUpdated(
    {...DATABASE_EVENT_OPTIONS, ref: "/battles/{battleId}"},
    async (event) => {
      const before = object(event.data.before.val());
      const battle = object(event.data.after.val());
      if (!battle.status || battle.status === before.status) return;

      const {battleId} = event.params;
      if (battle.status === "waiting_opponent") {
        const categories = config.categories;
        await sendToUser({
          uid: battle.opponentUid, type: "battle_invite", deliveryKey: battleId,
          title: `${battle.challengerName || "冒険者"}さんから対戦`,
          body: `${categories[battle.category] || "クイズ"}の5問クイズが届きました。`,
          data: {battleId},
        });
      } else if (battle.status === "finished") {
        const recipients = new Set([battle.challengerUid, battle.opponentUid].filter(Boolean));
        await Promise.all([...recipients].map((uid) => sendToUser({
          uid, type: "battle_result", deliveryKey: battleId,
          title: "対戦結果が確定しました",
          body: "勝敗と獲得したリーグポイントを確認しよう。",
          data: {battleId},
        })));
      }
    },
);


exports.awardReferralOnFriendship = onValueCreated(
    {
      ...DATABASE_EVENT_OPTIONS,
      instance: process.env.FIREBASE_DATABASE_EMULATOR_HOST ?
        `${process.env.GCLOUD_PROJECT}-default-rtdb` : config.databaseInstance,
      ref: "/friends/{inviteeUid}/{inviterUid}",
      retry: true,
    },
    async (event, release) => {
      const {inviteeUid, inviterUid} = event.params;
      if (![inviteeUid, inviterUid].every(validKey) ||
          !(await accountAvailable(inviteeUid)) || !(await accountAvailable(inviterUid))) return;
      const since = event.data.val()?.since;
      if (!inviteeUid || !inviterUid || inviteeUid === inviterUid || !Number.isFinite(since)) return;
      // Rules verify the sender and approver. Also check the actor when Eventarc includes it.
      if (event.authType !== "unknown" &&
          (event.authType !== "app_user" || ![inviteeUid, inviterUid].includes(event.authId))) return;

      const inviteRef = db.ref(`referralInvites/${inviteeUid}`);
      const [inviteSnapshot, policy] = await Promise.all([
        inviteRef.get(),
        db.ref("referralPolicyV1/cutoverAt").get(),
      ]);
      const cutoverAt = policy.val();
      const invite = object(inviteSnapshot.val());
      // Older rows were writable by anyone. Only records created after the rules took effect can qualify.
      if (cutoverAt !== release.cutoverAt || !Number.isFinite(cutoverAt) ||
          since > clock() + 300000 || !Number.isFinite(invite.createdAt) ||
          since < cutoverAt || invite.createdAt < cutoverAt || invite.createdAt > since + 300000) return;
      if (invite.inviterUid !== inviterUid || invite.status === "rewarded") return;
      if (invite.status !== "pending" && invite.status !== "awarding") return;

      if (invite.status === "pending") {
        const [friendsSnapshot, reciprocal] = await Promise.all([
          db.ref(`friends/${inviteeUid}`).get(),
          db.ref(`friends/${inviterUid}/${inviteeUid}/since`).get(),
        ]);
        const friends = object(friendsSnapshot.val());
        if (Object.keys(friends).length !== 1 || friends[inviterUid]?.since !== since ||
            reciprocal.val() !== since) return;
      } else if (invite.eligibleAt !== since) {
        return;
      }

      const appleId = await referralAppleId(inviteeUid);
      if (!appleId) return;

      const reservation = await inviteRef.transaction((currentValue) => {
        if (currentValue === null) return null;
        const current = object(currentValue);
        if (current.inviterUid !== inviterUid || current.createdAt !== invite.createdAt) return;
        if (current.status === "pending" || (current.status === "awarding" && current.eligibleAt === since)) {
          return {...current, status: "awarding", eligibleAt: since};
        }
      }, undefined, false);
      if (!reservation.committed || reservation.snapshot.child("status").val() !== "awarding") return;

      if (!await reserveReferral(appleId, inviteeUid, inviterUid)) {
        await inviteRef.transaction((current) => current && current.inviterUid === inviterUid ? {...current,status:"ineligible"} : undefined, undefined, false);
        return;
      }

      const rewardId = safeKey(`referral-${inviteeUid}`);
      await Promise.all([
        applyReferralCoins(inviterUid, rewardId),
        applyReferralCoins(inviteeUid, rewardId),
      ]);

      await sendReferralNotifications(inviteRef, inviteeUid, inviterUid, rewardId);
    },
);

async function sendReferralNotifications(inviteRef, inviteeUid, inviterUid, rewardId) {
  await Promise.all([
    sendToUser({
      uid: inviterUid,
      type: "referral_reward",
      deliveryKey: rewardId,
      title: "紹介特典 5,000コイン",
      body: "招待した友達とフレンドになりました。コインを受け取りました。",
      data: {inviteeUid, rewardCoins: REFERRAL_REWARD_COINS},
    }),
    sendToUser({
      uid: inviteeUid,
      type: "referral_reward",
      deliveryKey: rewardId,
      title: "紹介特典 5,000コイン",
      body: "招待コードでフレンドになりました。コインを受け取りました。",
      data: {inviterUid, rewardCoins: REFERRAL_REWARD_COINS},
    }),
  ]);
  await inviteRef.transaction((current) => current && current.inviterUid === inviterUid && current.status === "awarding" ?
    {...current,status:"rewarded",rewardedAt:clock(),rewardCoins:REFERRAL_REWARD_COINS} : undefined, undefined, false);
}

async function referralAppleId(uid) {
  try {
    const record = await getAuth().getUser(uid);
    return record.disabled ? null : record.providerData.find((provider) => provider.providerId === "apple.com")?.uid;
  } catch (error) {
    if (error.code !== "auth/user-not-found") throw error;
    return null;
  }
}

async function reserveReferral(appleId, inviteeUid, inviterUid) {
  const store = getFirestore();
  const recipientKey = createHash("sha256").update(appleId).digest("hex");
  const pairKey = createHash("sha256").update(JSON.stringify([inviteeUid, inviterUid].sort())).digest("hex");
  const recipientRef = store.collection("referralRecipientsV1").doc(recipientKey);
  const pairRef = store.collection("referralPairsV1").doc(pairKey);
  return store.runTransaction(async (transaction) => {
    const receipts = await transaction.getAll(recipientRef, pairRef);
    for (const receipt of receipts) {
      const existing = receipt.data();
      if (existing && (existing.inviteeUid !== inviteeUid || existing.inviterUid !== inviterUid)) return false;
    }
    const grant = {inviteeUid, inviterUid, createdAt: clock()};
    for (const receipt of receipts) {
      if (!receipt.exists) transaction.create(receipt.ref, grant);
    }
    return true;
  });
}

function referralReceiptKeys(user) {
  const keys = JSON.parse(user.referralReceiptKeysV1 ?? "[]");
  if (!Array.isArray(keys) || keys.some((key) => typeof key !== "string")) {
    throw new Error("Invalid referral receipt history");
  }
  return keys;
}

async function applyReferralCoins(uid, rewardId) {
  const userRef = db.ref(`users/${uid}`);
  const transaction = await userRef.transaction((rawUser) => {
    // The RTDB SDK may initially call this with an uncached null before retrying at the server.
    if (rawUser === null) return null;
    if (typeof rawUser !== "object" || Array.isArray(rawUser)) return;
    const keys = referralReceiptKeys(rawUser);
    if (keys.includes(rewardId)) return;
    if (!Number.isSafeInteger(rawUser.userMoney) || rawUser.userMoney < 0 ||
        rawUser.userMoney > Number.MAX_SAFE_INTEGER - REFERRAL_REWARD_COINS) return;
    return {
      ...rawUser,
      userMoney: number(rawUser.userMoney) + REFERRAL_REWARD_COINS,
      referralReceiptKeysV1: JSON.stringify([...keys, rewardId]),
    };
  }, undefined, false);

  const user = object(transaction.snapshot.val());
  if (!referralReceiptKeys(user).includes(rewardId)) {
    throw new Error("Failed to commit referral reward");
  }
  await store.runTransaction(async (transaction) => {
    const marker = await transaction.get(store.doc(`questDeletedAccounts/${uid}`));
    if (marker.exists) return;
    transaction.set(store.collection("questNativeReferralWalletReceipts").doc(hash([uid,rewardId])),
      {uid,rewardId,coins:REFERRAL_REWARD_COINS,protocolVersion:1,recordedAt:clock()},{merge:true});
  });
}

exports.notifyGuildRaidStarted = onValueWritten(
    {...DATABASE_EVENT_OPTIONS, ref: "/guilds/{guildId}/guildBoss/current"},
    async (event) => {
      const before = object(event.data.before.val());
      const raid = object(event.data.after.val());
      if (raid.status !== "active") return;
      if (before.raidId === raid.raidId && before.status === "active") return;
      const guildId = event.params.guildId;
      const raidId = safeKey(raid.raidId || String(raid.createdAt || clock()));
      await sendToGuild(guildId, {
        type: "guild_raid_started",
        deliveryKey: `${guildId}-${raidId}`,
        title: "ギルドボス出現",
        body: `ボス「${raid.bossName || "謎のボス"}」が現れました。仲間と討伐しよう！`,
        data: {guildId, raidId},
      });
    },
);

exports.notifyGuildRaidCompleted = onValueUpdated(
    {...DATABASE_EVENT_OPTIONS, ref: "/guilds/{guildId}/guildBoss/current"},
    async (event) => {
      const before = object(event.data.before.val());
      const after = object(event.data.after.val());
      if (before.status === "completed" || after.status !== "completed") return;
      const {guildId} = event.params;
      const raidId = safeKey(after.raidId || String(after.createdAt || clock()));
      await sendToGuild(guildId, {
        type: "guild_reward",
        deliveryKey: `raid-${raidId}`,
        title: "ギルドボス討伐",
        body: "討伐完了！ギルド全体で100問正解すると、次のボスが出現します。",
        data: {guildId, raidId},
      });
    },
);

exports.notifyGuildMissionReward = onValueUpdated(
    {...DATABASE_EVENT_OPTIONS, ref: "/guilds/{guildId}/guildProgress"},
    async (event) => {
      const before = object(event.data.before.val());
      const after = object(event.data.after.val());
      const beforeAwards = flattenMissionAwards(object(before.missionAwards));
      const afterAwards = flattenMissionAwards(object(after.missionAwards));
      const newAwardKeys = afterAwards.filter((key) => !beforeAwards.includes(key));
      if (newAwardKeys.length === 0) return;

      const guildId = event.params.guildId;
      await sendToGuild(guildId, {
        type: "guild_reward",
        deliveryKey: `mission-${newAwardKeys.sort().join("+")}`,
        title: "ギルドミッション達成",
        body: "達成報酬を受け取れます。ギルドを確認しよう。",
        data: {guildId, missionId: newAwardKeys[0]},
      });
    },
);

exports.notifyGuildRankReward = onValueUpdated(
    {...DATABASE_EVENT_OPTIONS, ref: "/guilds/{guildId}/guildProgress"},
    async (event) => {
      const before = object(object(event.data.before.val()).rankAchievements);
      const after = object(object(event.data.after.val()).rankAchievements);
      const newRanks = Object.keys(after).filter((rank) => before[rank] === undefined);
      if (newRanks.length === 0) return;

      const guildId = event.params.guildId;
      const rank = newRanks.sort((a, b) => guildRankOrder(a) - guildRankOrder(b)).at(-1);
      await sendToGuild(guildId, {
        type: "guild_reward",
        deliveryKey: `rank-${rank}`,
        title: `ギルドが${guildRankName(rank)}に到達`,
        body: "到達報酬を受け取れます。ギルドを確認しよう。",
        data: {guildId, rank},
      });
    },
);

function flattenMissionAwards(awards) {
  const keys = [];
  const lifetime = object(awards.lifetime);
  Object.keys(lifetime).forEach((missionId) => keys.push(`lifetime/${missionId}`));
  const weekly = object(awards.weekly);
  Object.entries(weekly).forEach(([weekId, rawMissions]) => {
    Object.keys(object(rawMissions)).forEach((missionId) => keys.push(`weekly/${weekId}/${missionId}`));
  });
  return keys;
}

exports.sendReviewReminders = onSchedule(
    {...SCHEDULE_OPTIONS, schedule: "*/15 * * * *", timeZone: TIME_ZONE},
    async (event) => {
      const invokedAt = clock();
      const scheduledAt = Date.parse(event.scheduleTime);
      const now = Number.isFinite(scheduledAt) ? scheduledAt : invokedAt;
      // 起動が少し遅れても予定枠を使う。大幅に遅れたお誘いは送らない。
      if (invokedAt - now > 10 * 60 * 1000) return;
      const tokenUsers = object((await db.ref("pushTokens").get()).val());
      const uids = Object.keys(tokenUsers);
      await mapLimit(uids, 2, async (uid) => {
        if (!validKey(uid) || !(await accountAvailable(uid))) return;
        if ((await db.ref(`notificationPreferences/${uid}/learningTransport`).get()).val() === "local") return;
        await sendLearningReminder({uid, now, db, sendToUser});
      });
    },
);


function guildRankName(rank) {
  return {bronze: "ブロンズ", silver: "シルバー", gold: "ゴールド", platinum: "プラチナ",
    diamond: "ダイヤモンド", master: "マスター", legend: "レジェンド"}[rank] || rank;
}
function guildRankOrder(rank) {
  return ["beginner", "bronze", "silver", "gold", "platinum", "diamond", "master", "legend"].indexOf(rank);
}
async function mapLimit(items, limit, operation) {
  for (let index = 0; index < items.length; index += limit) {
    await Promise.all(items.slice(index, index + limit).map(operation));
  }
}
  const guarded = {};
  for (const [name, handler] of Object.entries(exports)) {
    guarded[name] = async (event) => {
      const release = object((await store.doc(RELEASE_PATH).get()).data());
      const kind = name === "awardReferralOnFriendship" ? "referral" :
        (name === "sendReviewReminders" ? "review" : "notification");
      if (!releaseEnabled(release, kind, clock())) return false;
      return handler(event, release);
    };
  }
  return {...guarded, testSendToUser: sendToUser};
}
module.exports = {buildNativeSocial, releaseEnabled, validKey, RELEASE_PATH};
