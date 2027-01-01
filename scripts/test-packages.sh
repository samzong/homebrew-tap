#!/usr/bin/env bash
set -euo pipefail

if [[ ${GITHUB_ACTIONS:-} != true ]]; then
  echo "Run this script on a disposable GitHub Actions runner." >&2
  exit 1
fi

base=$(git merge-base "$BASE_SHA" "$HEAD_SHA")
if [[ $RUNNER_OS == macOS ]]; then
  brew readall --os=all --arch=all samzong/tap 2>&1 | tee "$RUNNER_TEMP/readall.log"
  if grep -E 'Calling .postflight. is deprecated' "$RUNNER_TEMP/readall.log"; then
    exit 1
  fi
fi

git diff --name-only --diff-filter=ACMR "$base" "$HEAD_SHA" -- 'Formula/*.rb' 'Casks/*.rb' > "$RUNNER_TEMP/packages"
while IFS= read -r file <&3; do
  package="samzong/tap/$(basename "$file" .rb)"
  if [[ $file == Casks/* ]]; then
    if [[ $RUNNER_OS != macOS ]]; then
      continue
    fi
    kind=--cask
  else
    kind=--formula
    required=$(brew info --json=v2 "$package" | jq -r '.formulae[0].requirements[] | select(.name == "arch").version')
    if [[ -n $required && $required != "$(uname -m | sed s/aarch64/arm64/)" ]]; then
      echo "Skipping $package on $(uname -m). It requires $required."
      continue
    fi
  fi

  echo "Testing $package"
  if git cat-file -e "$base:$file" && git diff "$base" "$HEAD_SHA" -- "$file" | grep '^+  version '; then
    git restore --source="$base" -- "$file"
    brew install "$kind" "$package"
    git restore --source="$HEAD_SHA" -- "$file"
    brew upgrade "$kind" "$package"
    version=$(awk -F'"' '/^  version / {print $2}' "$file")
    test -n "$version"
    brew list --versions "$kind" "$package" | awk -v expected="$version" '
      { sub(/_[0-9]+$/, "", $NF) }
      $NF == expected { found = 1 }
      END { exit !found }
    '
    brew uninstall "$kind" "$package"
  fi
  brew install "$kind" "$package"
  if [[ $kind == --formula ]]; then
    brew test "$package"
  fi
  brew uninstall "$kind" "$package"
done 3< "$RUNNER_TEMP/packages"
