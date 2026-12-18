#!/bin/sh
# commit-as-josef.sh "message" — commit everything staged-or-not as Josef,
# author AND committer, no trailers. Set JOSEF_EMAIL to his GitHub email.
[ -n "$JOSEF_EMAIL" ] || { echo "set JOSEF_EMAIL"; exit 1; }
git add -A
GIT_COMMITTER_NAME="Josef Kulovany" GIT_COMMITTER_EMAIL="$JOSEF_EMAIL" \
  git commit --author="Josef Kulovany <$JOSEF_EMAIL>" -m "$1" &&
! git log -1 --format=%B | grep -qi 'co-authored-by\|claude' ||
  { echo "attribution trailer found: amend it out"; exit 1; }
