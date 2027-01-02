#!/usr/bin/env bash
set -euo pipefail
base64 -d signing/mission-exam-pass-new-1.0-unsigned.apk.b64 > unsigned.apk
echo "c64aad4b69b432bdd67f5ffaa382a0a566702933448e0ff7cfdc809fd85152ff  unsigned.apk" | sha256sum -c -
openssl enc -d -aes-256-cbc -pbkdf2 -iter 600000 -in signing/mission-new.keystore.enc -out mission-new.keystore -pass env:KEYSTORE_PASS
BT="$(ls -d "$ANDROID_HOME"/build-tools/*/ | sort -V | tail -1)"
"$BT/apksigner" sign --min-sdk-version 21 --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true --ks mission-new.keystore --ks-key-alias mission --ks-pass env:KEYSTORE_PASS --key-pass env:KEYSTORE_PASS --out mission-exam-pass-new-1.0.apk unsigned.apk
"$BT/apksigner" verify mission-exam-pass-new-1.0.apk
rm -f mission-new.keystore unsigned.apk
cp mission-exam-pass-new-1.0.apk mission-exam-pass.apk
SHA=$(sha256sum mission-exam-pass.apk | cut -d' ' -f1)
SIZE=$(stat -c%s mission-exam-pass.apk)
printf '{"channel":"new","versionCode":5,"versionName":"1.0","apkUrl":"https://raw.githubusercontent.com/mdmunna140804-ai/mission-exam-pass/main/mission-exam-pass.apk","sha256":"%s","apkSizeBytes":%s,"blocked":false,"message":"Mission Exam Pass 1.0 Update 5 — অভিন্ন প্রশ্নপত্র practice, HSC 2027 syllabus, Prediction Exam। পুরোনো app থাকলে আগে uninstall করে তারপর install করো, সবাই fresh শুরু করবে।","permissions":["INTERNET (update check/download, leaderboard opt-in, Assistant, YouTube class)","ACCESS_NETWORK_STATE (online/offline আছে কিনা বোঝার জন্য)","REQUEST_INSTALL_PACKAGES (app-এর ভিতর থেকে update install)","RECORD_AUDIO (শুধু mic বোতাম চাপলে voice-এ প্রশ্ন শোনার জন্য)"],"counts":{"mcq":6084,"cq":929,"subjects":8}}\n' "$SHA" "$SIZE" > version.json
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git add mission-exam-pass.apk version.json
git commit -m "Publish Mission Exam Pass 1.0 update 5" || echo "nothing to publish"
git push
