const {initializeApp, applicationDefault} = require("firebase-admin/app");
const {getFirestore} = require("firebase-admin/firestore");
initializeApp({databaseURL: "https://bokiquiz-default-rtdb.firebaseio.com"});

const {buildQuestAccountCleanup} = require("./quest-account-cleanup");
const accountCleanupConfig = require("./quest-account-cleanup-config.json");
const accountCleanupRuntime = {...accountCleanupConfig, firestore: getFirestore,
  ...(process.env.FIREBASE_DATABASE_EMULATOR_HOST ? {projectID: process.env.GCLOUD_PROJECT, databaseURL: `https://${process.env.GCLOUD_PROJECT}-default-rtdb.firebaseio.com`} : {}),
  getAccessToken: async () => (await applicationDefault().getAccessToken()).access_token};
exports.cleanupQuestOnlineAccount = require("firebase-functions/v1").region("us-central1")
  .runWith({timeoutSeconds: 120, memory: "256MB", maxInstances: 1, failurePolicy: true})
  .auth.user().onDelete(buildQuestAccountCleanup(accountCleanupRuntime));
