# Mission: test Pivot AI as a real new user (iOS)

Read AGENT_BRIEF.md first for the tools and the report format. This file adds what is
specific to Pivot. Everything in AGENT_BRIEF.md still applies (screenshot after every action,
write only under `results/<persona>/`), with one change: **your action budget is the number in
your mission line** ("Action budget for this run"), not 30. Use all of it. Stop earlier only if the
app crashes twice or after 4 different attempts on the same blocked step.

Then read `briefs/pivot-regression.md`: the bugs found in the previous round. Re-check every one
you reach and mark it in your report (see "Report extras").

## What Pivot is
A self-improvement app for 16–28 year olds: an AI-built daily **Plan**, a **workout logger**
(Train), a **food diary** with photo and barcode scans (Scan / Log), steps, sleep, an optional
Screen Time **app blocker** (Focus), and a **You** tab with profile, streaks and settings. Four
characters (Atlas = gym, Sprout = food, Sage = phone/focus, Snooze = sleep) gain XP and level up
from what the user logs; a fifth, Vogue, is locked. Pro is a subscription (paywall).

Navigation: a floating "Liquid Glass" tab bar **Home · Food · [centre Log button] · Train · You**.
**Plan is not a tab**: open it from Home ("See full plan" or the shortcuts). Focus / Block live
behind Sage on Home and in the Log sheet. That is the intended layout: do not report "no Plan tab"
as a bug, but do report it if you cannot reach Plan at all.

## How the app was launched for you
- Launch flags are printed in your mission line (`Launch flags in use: ...`).
- `-PivotScreen home -PivotQuiet 1` (optionally `-PivotPro 1` = treated as Pro, `-PivotAwayDays N` = your history ended N days ago, `-PivotNet flaky`): the app opened straight on Home with two weeks of demo data
  (user "Alex", 24) and **no sign-in**. Onboarding was skipped. Server features (AI coach, meal
  scans, workout builder) have no account behind them: when they fail, report HOW they fail
  (clear message vs spinner forever vs crash), not that they fail. `-PivotQuiet` is meant to
  suppress badge / streak / coach-tip pop-ups on launch: if any still appear, report it once.
- `none`: the app starts on the Welcome screen. Go through onboarding fully and read every step
  at your text size. Use the test e-mail pattern from your persona; the e-mail code will never
  arrive, so test the code screen's error handling (wrong code, empty, resend) and then "I already
  have an account" with the credentials in your mission line, if you were given any. Never write
  credentials in the report.
- `relaunch` keeps the same flags. `home` then `open` is a real background/return.

## iPad (compatibility window)
Pivot is an iPhone app; on iPad it runs letterboxed in an iPhone-sized window. Report the
letterboxing once. `screen.py` prints a NOTE on iPad: the element list is then in the app's own
coordinates, **do not tap those numbers**. Read the position on the image and tap that. Spend
your first two actions calibrating: tap one clearly visible button at its image position, take a
screenshot, confirm it reacted. If a sheet "will not close", try its own button at the image
position, then `dismiss-sheet`, then a tap on the dimmed area above it, before you call it a bug.

## Simulator limits (not bugs — don't report these as bugs)
- Screen Time blocking (Family Controls), Apple Health data, the camera and real purchases do not
  work in the Simulator. Test each flow up to its permission prompt / empty state and judge the
  **messaging** there. A crash or a dead end with no explanation IS a bug.
- The paywall uses a local StoreKit file: prices appear in USD whatever your locale. Do not report
  the currency. "Purchase" may show a sandbox sheet; cancel it.
- The UI is English only in v1. Report English text in a non-English locale ONCE as a single
  "localisation" line — but DO report layout breakage caused by your locale (RTL mirroring,
  long German strings, date / number formats, Islamic calendar dates).
- The `type.py` tool pastes. If the app vanishes right after typing, relaunch and retry once with
  plain ASCII; if it still happens, report it with the exact text and say it is unconfirmed.

## What to check (adapt to your persona's goal; your goal gets at least half your budget)
1. **Home**: header, island (characters), Crew level, four ring cards, streak, "Up next", tour card,
   shortcuts. Scroll to the very bottom: does the last row come out from under the tab bar? Can
   you tap "See full plan"? Dismiss every pop-up with its own button and say how many there were.
2. **Plan**: open from Home. Day view, week strip (every day), open a task sheet (is "Remove from
   today" reachable?), tick, snooze, reorder, add a task with a long name, check Home's preview
   matches.
3. **Log sheet** (centre button): are all tile titles AND subtitles readable? Food search with
   results and with none (what does the empty state say?), quick add (all fields reachable?),
   manual sleep, water (+250 ml), the Ask bar (does typed text survive into the Coach chat?).
4. **Train**: start from a template, add an exercise, log sets, leave some unticked, Finish →
   the "Some sets aren't ticked" prompt → check that the summary's set count, volume and XP match
   what you logged. Open History and a past workout. Note how long each sheet takes to appear.
5. **Food**: Sprout "About you" setup (Skip and complete), diary day view, add by search, portion
   editing, health score, Scan up to the camera permission. Re-check calorie goal and totals.
6. **Focus / Block** (via Sage or the Log sheet): start a focus session, block apps up to the
   Screen Time permission, read every label at your text size.
7. **You / Settings**: stat tiles and segmented control readable? Profile, units, notifications,
   Privacy & data, Help (replay tour), Pro / Manage subscription, Delete account (do NOT confirm).
8. **Paywall**: open from Settings "Upgrade to Pro". Are BOTH plan cards fully visible (scroll if
   needed)? Is the renewal / "then billed" line readable? Restore / Terms / Privacy / Fair use
   tappable? Does "Save N%" match the two visible prices? Close → the one-time offer → "No thanks".
9. **Background and return** (`home`, then `open`) mid-sheet, mid-workout, mid-typing: state kept?
10. **Your persona's own goal** from personas.json.

## Network, timing and sign-in (final round)
- Your mission line says `Network at start:`. `off` = the app's server is unreachable; `slow` = ~128 kbit/s with
  +600 ms; `midway` = normal until your goal tells you to cut it. You can change it any time with
  `bash scripts/ios/network.sh off | slow | on` (only the app's own server is affected; your tools keep working).
  `-PivotNet flaky` in the launch flags means the app itself drops or delays requests.
- Timing: run `date +%s` right before the tap and right after the screenshot that shows the result. Report a
  **Timing table**: action, network, seconds to first visible response, seconds to done, loading state shown (y/n).
  Anything over 2 s without a loading state, or over 10 s at all, is at least Minor; a spinner that never ends or
  an error with no way out is Major.
- Offline behaviour to judge: does the app say it is offline, keep what you logged, let you retry, and sync it
  when the network is back without duplicates?
- If your mission line contains sign-in details, sign in early (it unlocks the AI coach, meal scans, online
  food search and sync, which you must cover). If it doesn't, stay signed out: that is deliberate.
- Every button you meet: press it once and say if it did nothing. Add a **Buttons** line per screen in your
  coverage table: pressed / did nothing / broken.

## What counts as a bug here (severity)
- **Blocker**: crash, frozen screen, cannot leave a screen, data lost (a logged set, a typed
  text, a ticked task disappears), a wrong total after a confirmed action.
- **Major**: a core action (log food, log a set, tick a task, open the paywall) fails or has no
  feedback; text truncated so the meaning is lost ("Start…", "Lo…"); a button unreachable at your
  text size; content stuck under the floating tab bar, notch or home indicator; a price or
  subscription term that cannot be read on the paywall.
- **Minor**: clipped or overlapping text that is still readable, wrong plural / number / date
  format for your locale, inconsistent numbers between screens (streak, XP), a sheet that opens
  late with no feedback (say how many seconds), a silent change of a setting.
- **Cosmetic**: misalignment, odd spacing, animation glitches, touch targets under 44 pt (report
  each kind once, with the screens).

## Report extras for Pivot
At the end of `report.md` add:
1. A table **screen → OK / issue numbers** so the developer sees coverage at a glance.
2. A table **Regression: R-id → Fixed / Still present (screenshot) / Not reached** for every item
   in `briefs/pivot-regression.md` that your flows touched. "Fixed" needs a screenshot showing it.
3. In the summary: device, iOS version, text size, theme, launch flags, and how many pop-ups you
   had to dismiss before Home was usable.
