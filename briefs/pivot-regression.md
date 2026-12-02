# Round-1 findings to re-check (29 Nov – 3 Dec 2026)

Mark each one you reach as **Fixed** (with a screenshot), **Still present** (screenshot + steps)
or **Not reached**. Where the bug depends on a text size or device, say which you tested on.
Do not spend your whole budget here: it is a checklist, exploration still matters.

| Id | Where | What was wrong |
|---|---|---|
| R1 | Home, iPad | Home rendered blank (only header + tab bar; content at ~10 % opacity in dark). |
| R2 | Train → Finish | "Some sets aren't ticked" → **Mark them done** left the sets uncounted (summary 1 set, +0 XP). |
| R3 | Home, large text | Home did not scroll; last row ("See full plan", tour card) stuck under the tab bar, taps dead. |
| R4 | Log sheet | Tile subtitles cut at Large ("How long you…", "Photo or barc…"); titles cut to 2–3 letters at AX sizes. |
| R5 | Logger, AX sizes | "Finish" → "Fi…", rest-timer buttons "…", column headers wrapping "SE/T", "REP/S". |
| R6 | Paywall, SE / large text | Yearly card half-covered by the "No payment now" line + CTA, Monthly card and "More plans" behind the CTA, no scroll; "7 days free, then billed…" truncated; CTA "Start my 7-day fr…"; footer "Resto/re Ter/ms Priv/acy". |
| R7 | Paywall | "Save 75%" badge while Yearly vs visible Monthly is 48 %. |
| R8 | Plan, AX XXXL | Week-strip glyphs overlapped; time column "6…"; titles broken mid-word. |
| R9 | Train | Both buttons "Start…" at AX sizes; hero card "Bench Press, Incline Bench Pr…" from Large up; "Chec/k in". |
| R10 | Water sheet, AX XXXL | "+250 ml" button read "+ 2…". |
| R11 | You / Settings, AX | Stat tiles "2…", "To…"; segmented "Pro… Crew Bad…"; "Day str…" at XXXL. |
| R12 | Focus & Block, AX XXXL | Form labels "F…", "Not…", "S…"; "Nothing's blocked rig…". |
| R13 | Food search | No results → blank area, no message; "Can't find it?" chips "Sca… Cre… Qui…" at AX M. |
| R14 | Coach tips | Words split mid-word ("anythi/ng"), body off the bottom edge, "Got it" squeezed; tips cover what they point at. |
| R15 | Arabic / RTL | Layout not mirrored (back arrow, chevrons, week strip, tab order) but the "Pivot" wordmark WAS mirrored. |
| R16 | Workout summary | "+0 XP" with hint "Finish at least 2 sets to earn XP" after ≥2 sets; plan task not auto-ticked. |
| R17 | Streak | Home 13–14 vs celebration N+1 vs notification nudge "3 days in a row"; "T" highlighted on a Monday. |
| R18 | Launch | Badge sheet + two coach tips + streak sheet + 20 %-off offer + notification prompt stacked on launch, even with `-PivotQuiet`; "First lift" for a profile with 6 workouts. |
| R19 | Sheets | Paywall, Add task, Add exercise opened 2–5 s after the tap with no feedback; stale sheet after Save caused a mis-tap. |
| R20 | Home / You | Live-workout pill over content, no inset, no dismiss, persisted across launches. |
| R21 | Numbers, AX | "1,177… / 2,290" in the diary; greeting "Hey,…" / "Hey, A…". |
| R22 | Quick add | Sheet opened too short: Energy field hidden by footer + Add button. |
| R23 | Task sheet | "Remove from today" off-screen at half height; time chip "6:00 PM–6:5…". |
| R24 | Workout header | Title "Morning…" / "Evenin…" from Large up; summary hint hidden behind Share/Done; started "Push" but named "Evening workout". |
| R25 | Train caption | Very long task name wrapped to 3 lines in "TODAY'S PLAN ·"; input showed only the tail. |
| R26 | Food setup | Skipping Sprout "About you" silently changed the calorie goal 2,000 → 2,200. |
| R27 | Ask bar → Coach | Typed text lost when the Coach chat opened; sign-in sheet had no close button. |
| R28 | iPad | Header under the compat window's controls; ~40 % of a 13" screen empty. |
| R29 | Dates / locale | "Monday, 20 Jmd. II" under ar_SA; English weekday letters "M T W T F S S"; "39 UK chains" promoted in every locale. |
| R30 | Touch targets | Coach 40×40, island rows 43 pt, "New" 61×20, "View diary" 80×20, paywall footer links ~21 pt, Sheet Grabber 24 pt. |
| R31 | Dynamic Type | Tab bar labels and Male/Female/Average control did not scale. |
| R32 | Settings | Account e-mail "review@heypivotai…" truncated; "Upgrade to Pro" card five lines tall at AX XXXL. |
| R33 | Train | "This week 4 of 3 workouts". |
| R34 | Onboarding | Green ✓ overlapping "Don't lose Atlas"; "Rather not say" looked pre-selected on the body step. |
| R35 | Settings | Apple Health shown as "Connected" in the Simulator. |
| R36 | en-US | Units defaulted to Metric; "For the maths" (British spelling). |
| R37 | Workout | Low-contrast orange "+ Add exercise" on pink. |
| R38 | Home | Ticking "Lunch scan" left the Food ring at 0 %. |
| R39 | Paywall close | Routed through a "One-time offer" page with cut fine print ("Cancel any…"). |
| R40 | Plan | No "Add task" in Plan's More menu (only in the Log sheet). |
| R41 | Logger | Rest-timer card covered ~150 pt of the set list. |
