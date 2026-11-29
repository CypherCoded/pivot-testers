#!/usr/bin/env bash
# Pivot (native SwiftUI, XcodeGen project): generates Pivot.xcodeproj, builds the Debug
# Simulator app (arm64, unsigned) and copies it to build-out/Pivot.app.
# Runs with cwd = the app dir (src/). Supabase host + anon key come from the BUILD_ARGS secret
# as xcodebuild arguments:  PIVOT_SUPABASE_HOST=xxx.supabase.co PIVOT_SUPABASE_ANON_KEY=eyJ...
# Debug (not Release) on purpose: the -PivotScreen / -PivotQuiet launch flags exist only in Debug.
set -euo pipefail
ROOT=${GITHUB_WORKSPACE:-$PWD}; LOG="$ROOT/results/build-ios.log"; mkdir -p "$ROOT/results"
{
  command -v xcodegen >/dev/null || brew install -q xcodegen
  xcodebuild -version
  [ -f Config/Secrets.xcconfig ] || cp Config/Secrets.example.xcconfig Config/Secrets.xcconfig
  xcodegen generate
  # shellcheck disable=SC2206
  ARGS=(${BUILD_ARGS_SECRET:-} ${BUILD_ARGS:-})
  xcodebuild -project Pivot.xcodeproj -scheme Pivot -configuration Debug -sdk iphonesimulator \
    -destination 'generic/platform=iOS Simulator' -derivedDataPath "${RUNNER_TEMP:-/tmp}/dd" \
    -skipPackagePluginValidation -skipMacroValidation \
    EXCLUDED_ARCHS=x86_64 ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO \
    "${ARGS[@]}" build
  OUT=$(find "${RUNNER_TEMP:-/tmp}/dd/Build/Products" -maxdepth 2 -path '*iphonesimulator/Pivot.app' | head -1)
  [ -d "$OUT" ]
  rm -rf build-out && mkdir -p build-out && cp -R "$OUT" build-out/Pivot.app
  echo "Pivot.app ready: build-out/Pivot.app"
} >>"$LOG" 2>&1 || { echo "::error::Pivot iOS build failed: see the encrypted build log"; tail -60 "$LOG" | grep -i "error" | head -20; exit 1; }
