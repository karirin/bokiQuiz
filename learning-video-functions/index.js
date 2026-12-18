const fs = require("node:fs");
const path = require("node:path");
const {onCall} = require("firebase-functions/v2/https");
const {initializeApp} = require("firebase-admin/app");
const {getFirestore} = require("firebase-admin/firestore");
const {getStorage} = require("firebase-admin/storage");
const {Environment, SignedDataVerifier} = require("@apple/app-store-server-library");
const {buildLearningVideoAccess} = require("./learning-video-access");

initializeApp();

const roots = ["AppleIncRootCertificate.cer", "AppleRootCA-G2.cer", "AppleRootCA-G3.cer"]
    .map((file) => fs.readFileSync(path.join(__dirname, "certs", file)));
const bundleID = "Swift-Beginners-app.boki";
const appleID = 6740277636;
const verifiers = [Environment.PRODUCTION, Environment.SANDBOX].map((environment) => ({
  environment,
  verifier: new SignedDataVerifier(roots, true, environment, bundleID,
      environment === Environment.PRODUCTION ? appleID : undefined),
}));

exports.learningVideoAccess = onCall(
    {region: "us-central1", memory: "256MiB", maxInstances: 3,
      serviceAccount: "learning-video-access@bokiquiz.iam.gserviceaccount.com"},
    buildLearningVideoAccess({
      catalog: require("./learning-video-catalog.json"),
      verifiers,
      storage: getStorage,
      firestore: getFirestore,
    }),
);
