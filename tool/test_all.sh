#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
failed=()

for pkg in music_score audio_dsp pitch_detection audio_capture score_following; do
  echo "==> packages/$pkg"
  (
    cd "$root/packages/$pkg"
    dart pub get
    dart analyze --fatal-infos
    dart test
  ) || failed+=("packages/$pkg")
done

echo "==> app"
(
  cd "$root/app"
  flutter pub get
  flutter analyze --fatal-infos
  flutter test
) || failed+=("app")

if [ ${#failed[@]} -gt 0 ]; then
  echo "FAILED: ${failed[*]}"
  exit 1
fi
echo "All packages passed."
