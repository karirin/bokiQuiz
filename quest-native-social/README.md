# Native Social backend

This independent codebase belongs only to the project in `project.json`. It contains native friend/battle/guild notifications, the existing learning reminder delivery contract, and Apple-linked referral rewards. It excludes weekly-league schedules, purchases, videos, HP League, and Streak.

Deployment is pending: elementary RTDB is owner-disabled; Boki Cloud Functions requires an enabled plan/API. Do not enable either database, billing, or public reward rollout as part of source deployment. `release.inactive.json` is documentation and is never imported as an active runtime default.

## Private release protocol

Admin-only Firestore document `questNativeSocialRelease/current` has:

- `active`, `notificationsActive`, `reviewRemindersActive`, `referralActive`: booleans
- `protocolVersion`: 1
- `strictRulesVersion`, `receiptProtectionVersion`: 1 only after the corresponding production rules are verified
- `cutoverAt`: positive finite millisecond timestamp, at or before current server time

All gates default false. For referrals, RTDB `referralPolicyV1/cutoverAt` must equal the private cutover. The authenticated `nativeReferralAvailability` callable verifies the Auth user, disabled status and private deletion marker, then returns only `{protocolVersion:1,available,rewardCoins:5000,requiresApple:true,oncePerApple:true}`. No client read of private configuration is needed. Missing/denied/unreachable configuration or endpoint cannot advertise rewards.

Before activating notifications or referral rewards, production RTDB rules must enforce actor-owned pending invite creation/cancellation with server timestamp, first reciprocal friendship proof, and immutable receipt keys. Existing broad ancestor writes must be removed or constrained in a separately verified rules change: a restrictive descendant alone is insufficient. Otherwise a client could forge friendship proof or erase wallet receipt keys. Set attestation fields only after owner/non-owner/malformed/receipt-write tests pass. Never grant legacy unverified rows retrospectively; both candidate and friendship timestamps must be after strict cutover.

Firestore `referralRecipientsV1` (Apple UID SHA256), `referralPairsV1` (sorted UID-pair SHA256), `questNativeReferralWalletReceipts`, `questDeletedAccounts`, and `questNativeSocialRelease` are server-only and must have no client grants. Reservations retain the once-per-Apple/pair claim; each native user transaction adds 5,000 coins and an immutable idempotency key. Bad money/receipt JSON fails without replacement. Partial wallet transactions resume; successful sides cannot be paid twice.

Before activation add `where('uid','==',deletedUID)` cleanup of `questNativeReferralWalletReceipts` to the existing Auth-deletion backend. Keep Apple/pair reservations as non-public anti-reissue records according to the account-deletion retention contract. Auth deletion must continue purging `pushTokens/{uid}`, notification preferences/deliveries and native owner data. No new deletion trigger is introduced here.

## Notifications

Each handler checks the private release and strictRulesVersion=1 before reading game data. Broad client writes can forge notification events too, so notification activation requires the same verified rules boundary. Delivery checks recipient Auth existence, disabled state and deletion marker. Dedup uses Admin RTDB `transaction(callback, undefined, false)`, never an invalid boolean completion callback. Dead FCM tokens are removed; all-failed requests release the delivery key for retry; successful delivery is not repeated because recent-activity bookkeeping failed.

The elementary bridge stores SHA256-token child keys under own RTDB `pushTokens/{uid}` and owner preferences. `learningTransport: 'local'` preserves the existing local learning reminder authority; server reviews skip that user. Existing user permission actions remain authoritative, and startup never prompts. Boki uses its existing server reminder authority.

## Validation

Run the actual Node executable through the shared resource wrapper:

`/Users/apple/.codex/bin/codex-heavy-task -- /opt/homebrew/bin/node --test --test-concurrency=2 test/native-social.test.js`

Dependencies are pinned to firebase-admin 14.2.0 and firebase-functions 7.3.2 on Node 22. The lockfile is derived from the existing pinned Streak codebase; no dependency install is needed for pure focused tests. Production deployment, real APNs delivery, device provisioning, whole-app type checking and App Store upload remain pending.
