#!/bin/sh
set -eu

ref=${1:-HEAD}
printf '# Список змін\n\n'
git log --first-parent --format='- %s (%h)' --end-of-options "$ref" --
