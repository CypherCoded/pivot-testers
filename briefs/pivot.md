# Mission: test Pivot AI as a real new user (iOS)

Read AGENT_BRIEF.md first for the tools and the report format. This file adds what is
specific to Pivot. Everything in AGENT_BRIEF.md still applies (screenshot after every action,
~30-action budget, write only under `results/<persona>/`).

## What Pivot is
A self-improvement app for 16–28 year olds: an AI-built daily **Plan**, a **workout logger**
(Train), a **food diary** with photo and barcode scans (Scan / Log), steps, sleep, an optional
Screen Time **app blocker** (Focus), and a **You** tab with profile, streaks and settings. Four
characters (Atlas = gym, Sprout = food, Sage = phone/focus, Snooze = sleep) gain XP and level up
from what the user logs; a fifth, Vogue, is locked. Pro is a subscription (paywall).

The tab bar is a floating "Liquid Glass" bar: Home · Plan · [centre Log button] · Train · You.

## How the app was launched for you
- Launch flags are printed in your mission line (`Launch flags in use: ...`).
- `-PivotScreen home -PivotQuiet` (the default): the app opened straight on Home with two weeks of
  demo data (user "Alex", 24) and **no sign-in**. Onboarding was skipped. Server features
  (AI coach, meal scans, workout builder) have no account behind them: when they fail, report
  HOW they fail (clear message vs spinner forever vs crash), not that they fail.
- No flags (repo variable PIVOT_LAUNCH_ARGS=none): the app starts on the Welcome screen. Go through onboarding fully. Use the test
  e-mail pattern from your persona; the e-mail code will never arrive, so test the code
  screen's error handling and the "I already have an account" path, then stop onboarding there
  unless you were given sign-in credentials in your mission line.
- `relaunch` keeps the same flags.

## Simulator limits (not bugs — don't report these as bugs)
- Screen Time blocking (Family Controls), Apple Health data, the camera and real purchases do not
  work in the Simulator. Test each flow up to its permission prompt / empty state and judge the
  **messaging** there. A crash or a dead end with no explanation IS a bug.
- The paywall uses a local StoreKit file: prices should still appear. "Purchase" may show a
  sandbox sheet; cancel it.

## What to check, in this order
1. **Home**: the four ring cards, header, character circles ("coming soon" silhouettes are
   intended), streak, today's plan preview. Scroll everything. Anything cut, overlapping or
   unreadable at YOUR text size?
2. **Plan**: open a task, tick one, add a task, reorder/snooze if offered.
3. **Log sheet** (centre button): food search, manual sleep, water, the Ask bar. Type odd input
   (empty, 500 characters, emoji, your language's characters).
4. **Train**: start a workout, add an exercise, log a set, finish → summary. Check history.
5. **Food**: diary day view, add food by search, portion editing, the health score out of 10.
6. **You / Settings**: profile, units, notifications, Privacy & data, Help (replay tour),
   Pro / Manage subscription, Delete account (do NOT confirm deletion).
7. **Paywall**: open from any Pro feature. Prices visible? Terms/Privacy/Restore present?
   Close works?
8. **Rotation and return**: send the app to the background (`home`, then `open`) mid-task and
   come back: is state kept?
9. **Your persona's own goal** from personas.json.

## What counts as a bug here (severity)
- **Blocker**: crash, frozen screen, cannot leave a screen, data lost after background/return.
- **Major**: a core action (log food, log a set, tick a task, open paywall) fails or has no
  feedback; text truncated so the meaning is lost; tap target unreachable at your text size;
  content hidden under the floating tab bar, notch or home indicator with no way to scroll it out.
- **Minor**: clipped or overlapping text that is still readable, wrong plural/number/date
  format for your locale, inconsistent capitalisation, missing dark-mode contrast.
- **Cosmetic**: misalignment, odd spacing, animation glitches.
- Untranslated text: Pivot ships in English only for v1. Report English text in a non-English
  locale ONCE as a single "localisation" item, not per screen — but DO report layout breakage
  caused by your locale (RTL mirroring, long German/Finnish-style strings, number formats).
- iPad: Pivot is an iPhone app; on iPad it runs in iPhone-compatibility mode. Report letterboxing
  only once; report real breakage (blank areas, unreachable controls) normally.

## Report extras for Pivot
At the end of `report.md` add a short table: screen → OK / issue numbers, so the developer can
see coverage at a glance. Name the device, iOS version, text size and theme in the summary.
