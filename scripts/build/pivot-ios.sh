#!/usr/bin/env bash
# Pivot (native SwiftUI, XcodeGen project): generates Pivot.xcodeproj, builds the Debug
# Simulator app (arm64, unsigned) and copies it to build-out/Pivot.app.
# Runs with cwd = the app dir (src/). Supabase host + anon key come from the BUILD_ARGS secret
# as xcodebuild arguments:  PIVOT_SUPABASE_HOST=xxx.supabase.co PIVOT_SUPABASE_ANON_KEY=eyJ...
# Debug (not Release) on purpose: the -PivotScreen / -PivotQuiet launch flags exist only in Debug.
# Full tool output goes to results/build-ios.log (encrypted artifact); only the first compiler
# errors are echoed to the job log so a failure is diagnosable without decrypting.
set -uo pipefail
ROOT=${GITHUB_WORKSPACE:-$PWD}; LOG="$ROOT/results/build-ios.log"; mkdir -p "$ROOT/results"
# The template captures this script's stdout/stderr into the private log, so diagnostics go to the
# job summary ($GITHUB_STEP_SUMMARY), which is visible on the run page.
SUM=${GITHUB_STEP_SUMMARY:-/dev/stderr}
die() {
  { echo "### Pivot iOS build failed at: $1"; echo; echo '```'
    grep -E "error:|fatal error|Command .* failed|xcodebuild: error|BUILD FAILED|No such module|Unable to find" "$LOG" | grep -v "warning:" | sort -u | head -40
    echo '```'; } | tee -a "$SUM" > "$ROOT/results/pivot-build-errors.txt"
  tail -40 "$LOG" >> "$ROOT/results/pivot-build-errors.txt"
  echo "::error::Pivot iOS build failed at: $1"
  exit 1
}
step() { echo "== $1" >>"$LOG"; }

step "tools"
xcodebuild -version >>"$LOG" 2>&1 || die "xcodebuild -version"
xcodebuild -version | head -1 >>"$SUM"
command -v xcodegen >/dev/null || brew install -q xcodegen >>"$LOG" 2>&1 || die "brew install xcodegen"
xcodegen --version >>"$LOG" 2>&1

step "secrets.xcconfig"
[ -f Config/Secrets.xcconfig ] || cp Config/Secrets.example.xcconfig Config/Secrets.xcconfig || die "Secrets.xcconfig"

step "xcodegen"
xcodegen generate >>"$LOG" 2>&1 || die "xcodegen generate"
[ -d Pivot.xcodeproj ] || die "Pivot.xcodeproj missing after xcodegen"

step "xcodebuild"
# shellcheck disable=SC2206
ARGS=(${BUILD_ARGS_SECRET:-} ${BUILD_ARGS:-})
xcodebuild -project Pivot.xcodeproj -scheme Pivot -configuration Debug -sdk iphonesimulator \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath "${RUNNER_TEMP:-/tmp}/dd" \
  -skipPackagePluginValidation -skipMacroValidation \
  EXCLUDED_ARCHS=x86_64 ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY="" DEVELOPMENT_TEAM="" \
  "${ARGS[@]}" build >>"$LOG" 2>&1 || die "xcodebuild"

step "collect"
OUT="${RUNNER_TEMP:-/tmp}/dd/Build/Products/Debug-iphonesimulator/Pivot.app"
[ -d "$OUT" ] || die "no $OUT"
[ -f "$OUT/Pivot" ] && [ -f "$OUT/Info.plist" ] || die "Pivot.app incomplete (binary or Info.plist missing)"
/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$OUT/Info.plist" >>"$LOG" 2>&1 || die "Pivot.app has no bundle id"
rm -rf build-out && mkdir -p build-out && cp -R "$OUT" build-out/Pivot.app || die "copy"
du -sh build-out/Pivot.app >>"$LOG"
{ echo "Pivot iOS build OK: $(du -sh build-out/Pivot.app | cut -f1) Pivot.app, $(xcodebuild -version | tr "\n" " ")"; } >>"$SUM"
echo "Pivot.app ready: build-out/Pivot.app"
