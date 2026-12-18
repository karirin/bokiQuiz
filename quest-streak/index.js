"use strict";
const {initializeApp} = require("firebase-admin/app");
const {getDatabase} = require("firebase-admin/database");
const {getFirestore} = require("firebase-admin/firestore");
const {getMessaging} = require("firebase-admin/messaging");
const {onCall} = require("firebase-functions/v2/https");
const {onValueWritten} = require("firebase-functions/v2/database");
const {onSchedule} = require("firebase-functions/v2/scheduler");
const logger = require("firebase-functions/logger");
const {buildLimeStreakActivities} = require("./lime-streak-activities");
initializeApp({databaseURL:"https://bokiquiz-default-rtdb.firebaseio.com"});
const activities=buildLimeStreakActivities({db:getDatabase(),firestore:getFirestore(),messaging:getMessaging(),log:logger.warn});
exports.registerLimeStreakActivity=onCall({region:"us-central1",memory:"256MiB",maxInstances:3},activities.register);
exports.refreshLimeStreakActivities=onSchedule({region:"us-central1",memory:"256MiB",maxInstances:1,timeoutSeconds:540,
 schedule:"*/15 * * * *",timeZone:"Asia/Tokyo",retryCount:2,minBackoffSeconds:30,maxBackoffSeconds:120},activities.refreshAll);
exports.syncLimeStreakLogin=onValueWritten({region:"us-central1",memory:"256MiB",maxInstances:3,ref:"/users/{uid}/lastLoginDate"},activities.loginChanged);

// Authentication deletion also purges device tokens if the app cannot complete cleanup.
exports.cleanupLimeStreakAccount=require("firebase-functions/v1").region("us-central1")
 .runWith({maxInstances:3,failurePolicy:true}).auth.user().onDelete((user)=>activities.accountDeleted(user.uid));
