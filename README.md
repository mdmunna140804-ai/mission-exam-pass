# Mission Exam Pass 🎓

**This app was created by Mohammad Munna.**

Free HSC Commerce exam practice app for students — সবার জন্য ফ্রি, যাতে সবাই পড়তে পারে।

> 🎓 **শুধুমাত্র HSC Commerce ছাত্র-ছাত্রীদের জন্য। Finance আছে** — যার ফিনান্স লাগবে সে ফিনান্স পড়বে, যার মার্কেটিং লাগবে সে মার্কেটিং, দুটোই আছে।
> Subject (8টা): বাংলা দ্বিতীয় পত্র, English দ্বিতীয় পত্র, হিসাববিজ্ঞান দ্বিতীয় পত্র, ব্যবসায় সংগঠন ও ব্যবস্থাপনা দ্বিতীয় পত্র, প্রোডাকশন ম্যানেজমেন্ট ও মার্কেটিং দ্বিতীয় পত্র, ফিনান্স দ্বিতীয় পত্র, অর্থনীতি দ্বিতীয় পত্র, ICT।

## Download
[⬇️ Mission Exam Pass app download করো — এক button-এই APK নামবে](https://mdmunna140804-ai.github.io/mission-exam-pass/)

নতুন **Version 1.0**। পুরোনো Mission Exam Pass থাকলে আগে uninstall করে তারপর নতুনটা install করো — সবাই fresh শুরু করবে, পুরোনো progress/backup আসবে না। কোনো টাকা লাগবে না, কোনো account লাগবে না।

Direct APK: https://raw.githubusercontent.com/mdmunna140804-ai/mission-exam-pass/main/mission-exam-pass.apk

## যা যা আছে
- HSC Commerce-এর 8টা subject (বাংলা, English, হিসাববিজ্ঞান, ব্যবসায় সংগঠন ও ব্যবস্থাপনা, প্রোডাকশন ম্যানেজমেন্ট ও মার্কেটিং, ফিনান্স, অর্থনীতি — দ্বিতীয় পত্র, আর ICT)
- প্রশ্নের সংখ্যার একমাত্র source `version.json`-এর `counts` (app-এর ভিতরে runtime BANK থেকে গোনা হয়; website-এ সেখান থেকেই দেখানো হয়)
- Chapter-wise MCQ / CQ practice
- Mixed MCQ / Mixed CQ
- Board-style (AI-created) ও AI Created প্রশ্নের আলাদা folder
- Board 2026 pattern-এ full exam mode
- English grammar + writing practice, বাংলা ব্যাকরণ + নির্মিতি + প্রবন্ধ
- Study timer / alarm
- Score, streak আর weak chapter tracking
- 🔁 ভুলের খাতা + আজকের Revision (1 → 3 → 7 দিনের spaced repetition)
- ⭕ Timed OMR Mock (subject অনুযায়ী 30 MCQ, ICT 25 MCQ, timer সহ)
- 🎯 Subject readiness % (chapter practice + শেষ exam-এর score থেকে)
- 🗓️ Routine session done টিক + মিস হলে এক চাপে খালি slot-এ সরানো
- ❄️ Streak freeze (সপ্তাহে 1টা, 1 দিন বাদ গেলেও streak ভাঙবে না)

## Offline + Online
সব practice **offline**-এই চলে — internet লাগে না। Internet থাকলে app নিজে check করে নতুন version এসেছে কিনা।

## Privacy ও safety
- সাধারণ practice offline; score/progress/নাম/ছবি নিজের device-এই থাকে, account লাগে না, বিজ্ঞাপন/analytics নেই
- 🏆 Leaderboard: শুধু নিজে opt-in করলে নাম, score, গড় %, exam সংখ্যা ও random ID Firebase (Firestore)-এ যায়। Opt-in ছাড়া নাম/score যায় না; ছবি কখনোই upload হয় না
- 💬 Feedback: নিজে লিখে পাঠালে সেই লেখা Cloudflare Worker হয়ে developer-এর কাছে যায়
- 🤖 Gemini Assistant: প্রশ্ন করলে শুধু সেই প্রশ্নের লেখা Google Gemini-তে যায়; photo-check-এ বেছে নেওয়া ছবি শুধু ওই check-এর জন্য
- ▶️ YouTube Class খুললে video/thumbnail YouTube থেকে load হয় (তখন YouTube তাদের নিয়মে IP/device তথ্য দেখতে পায়)
- Permission মোট ৪টি: INTERNET (update check/download, leaderboard opt-in, Assistant, YouTube class), ACCESS_NETWORK_STATE (online/offline বোঝার জন্য), REQUEST_INSTALL_PACKAGES (app-এর ভিতর থেকে এক চাপে update install), RECORD_AUDIO (শুধু mic বোতাম চাপলে voice-এ প্রশ্ন শোনার জন্য; runtime-এ Allow না করলে mic চলবে না)
- Update/download-এর আগে version, size, permission ও SHA-256 দেখানো হয়; SHA-256 না মিললে download/install আটকানো হয়

## পরে আসবে / online version-এ
এই feature গুলো এখনো app-এ নেই — online version-এ আসতে পারে, এখনকার offline app-এ এগুলো চলবে না:
- 📷 Photo তুলে অঙ্ক/প্রশ্ন solve (AI)
- 🚫 App blocking (পড়ার সময় অন্য app বন্ধ রাখা)
- 👥 Study group / বন্ধুদের সাথে sync (leaderboard opt-in এখন আছে, উপরে Privacy দেখো)

সবার উপকার হোক, কেউ যেন ক্ষতিগ্রস্ত না হয় — এই উদ্দেশ্যেই app-টা সবার জন্য খোলা। ❤️
