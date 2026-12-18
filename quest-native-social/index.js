"use strict";
const {onValueCreated, onValueUpdated, onValueWritten} = require("firebase-functions/v2/database");
const {onCall,HttpsError} = require("firebase-functions/v2/https");
const {buildNativeReferralAvailability} = require("./native-referral-policy");
const {onSchedule} = require("firebase-functions/v2/scheduler");
const {logger} = require("firebase-functions");
const {initializeApp} = require("firebase-admin/app");
const {getDatabase} = require("firebase-admin/database");
const {getFirestore} = require("firebase-admin/firestore");
const {getAuth} = require("firebase-admin/auth");
const {getMessaging} = require("firebase-admin/messaging");
const config = require("./project.json");
const {buildNativeSocial} = require("./native-social");
const emulator = Boolean(process.env.FIREBASE_DATABASE_EMULATOR_HOST);
const project = process.env.GCLOUD_PROJECT || config.projectId;
if (!emulator && project !== config.projectId) throw new Error("Dedicated project mismatch");
if (emulator && !project.startsWith("demo-")) throw new Error("Tests must use a demo project");
const instance = emulator ? `${project}-default-rtdb` : config.databaseInstance;
initializeApp({projectId: project, databaseURL: emulator ? `https://${instance}.firebaseio.com` : config.databaseURL});
const handlers = buildNativeSocial({db: getDatabase(), store: getFirestore(), auth: getAuth(), messaging: getMessaging(), config, logger});
const options = {region: "us-central1", memory: "256MiB", maxInstances: 3, instance};
exports.notifyFriendRequest = onValueCreated({...options, ref: "/friendRequests/{toUid}/{fromUid}"}, handlers.notifyFriendRequest);
exports.notifyBattleStatus = onValueUpdated({...options, ref: "/battles/{battleId}"}, handlers.notifyBattleStatus);
exports.notifyGuildRaidStarted = onValueWritten({...options, ref: "/guilds/{guildId}/guildBoss/current"}, handlers.notifyGuildRaidStarted);
exports.notifyGuildRaidCompleted = onValueUpdated({...options, ref: "/guilds/{guildId}/guildBoss/current"}, handlers.notifyGuildRaidCompleted);
exports.notifyGuildMissionReward = onValueUpdated({...options, ref: "/guilds/{guildId}/guildProgress"}, handlers.notifyGuildMissionReward);
exports.notifyGuildRankReward = onValueUpdated({...options, ref: "/guilds/{guildId}/guildProgress"}, handlers.notifyGuildRankReward);
exports.awardReferralOnFriendship = onValueCreated({...options, retry: true, ref: "/friends/{inviteeUid}/{inviterUid}"}, handlers.awardReferralOnFriendship);
exports.sendReviewReminders = onSchedule({region: "us-central1", memory: "256MiB", maxInstances: 1,
  schedule: "*/15 * * * *", timeZone: "Asia/Tokyo"}, handlers.sendReviewReminders);

exports.nativeReferralAvailability = onCall({region:"us-central1",memory:"256MiB",maxInstances:3},
  buildNativeReferralAvailability({store:getFirestore(),db:getDatabase(),auth:getAuth(),createError:(code,message)=>new HttpsError(code,message)}));
