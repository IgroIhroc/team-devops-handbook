#!/bin/sh
set -eu

if [ "$#" -ne 1 ]; then
    printf '%s\n' 'Usage: check-commit-subject.sh SUBJECT' >&2
    exit 2
fi

subject=$1
pattern='^(feat|fix|docs|test|chore|ci|refactor|build|style|perf|revert)(\([a-z0-9]+(-[a-z0-9]+)*\))?: [^[:space:]].*$'

case $subject in
    *'
'*)
        printf '%s\n' 'Commit subject must contain exactly one line.' >&2
        exit 1
        ;;
esac

if ! printf '%s\n' "$subject" | LC_ALL=C grep -Eq "$pattern"; then
    printf 'Invalid commit subject: %s\n' "$subject" >&2
    printf '%s\n' 'Expected type(scope): description, for example docs(tar): explain archive paths' >&2
    exit 1
fi
