#!/usr/bin/env bash
#
# Rename the site across all HTML pages.
#
# Replaces the current site name (read from the brand link in index.html)
# and the original "Your Name" placeholder in each page's <title>, brand
# link and footer.
#
# Usage: scripts/set-site-name.sh "New Site Name"

set -euo pipefail

placeholder="Your Name"

if [ "$#" -ne 1 ] || [ -z "${1// /}" ]; then
  printf 'Usage: %s "New Site Name"\n' "$(basename "$0")" >&2
  exit 1
fi

name=$1
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"

# Escape the name for sed's replacement text and for HTML.
html_name=$(printf '%s' "$name" | sed 's/&/\&amp;/g')
replacement=$(printf '%s' "$html_name" | sed 's/[\\&|]/\\&/g')

# The current name lives in the brand link on the home page.
current=$(sed -n 's|.*<strong>\(.*\)</strong>.*|\1|p' index.html | head -n 1)

if sed --version >/dev/null 2>&1; then
  in_place=(-i)
else
  in_place=(-i '')
fi

updated=0
for file in *.html; do
  changed=0
  for old in "$current" "$placeholder"; do
    [ -z "$old" ] && continue
    if grep -qF -- "$old" "$file"; then
      pattern=$(printf '%s' "$old" | sed 's/[][\\.^$*]/\\&/g')
      sed "${in_place[@]}" "s|$pattern|$replacement|g" "$file"
      changed=1
    fi
  done
  [ "$changed" -eq 1 ] && updated=$((updated + 1))
done

if [ "$updated" -eq 0 ]; then
  printf 'Nothing to change: "%s" not found in %s/*.html.\n' "$current" "$root" >&2
  exit 1
fi

printf 'Updated %d file(s) to "%s".\n' "$updated" "$name"
