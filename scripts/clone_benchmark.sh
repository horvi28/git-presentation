#!/bin/bash

## Benchmark different `git clone` methods and print the result as a Markdown table
##
## Usage: ./clone_benchmark.sh [--url <repo-url>] [--branch <branch>]

REPO_URL="https://github.com/git/git"
BRANCH="master"

while [ $# -gt 0 ]; do
    case "$1" in
        --url)    REPO_URL="${2:?--url needs a value}"; shift 2 ;;
        --branch) BRANCH="${2:?--branch needs a value}"; shift 2 ;;
        *)        echo "Usage: $0 [--url <repo-url>] [--branch <branch>]"; exit 1 ;;
    esac
done

# label in the table|extra `git clone` flags
SCENARIOS=(
    "Full repo|"
    "\`--depth 1\`|--depth 1"
    "\`--shallow-submodules\`|--shallow-submodules"
    "\`--single-branch\`|--single-branch --branch $BRANCH"
    "\`--filter=blob:none\`|--filter=blob:none"
    "\`--filter=tree:0\`|--filter=tree:0"
    "\`--depth 1 --shallow-submodules\`|--depth 1 --shallow-submodules"
)

## Helpers

# 409975 -> 409'975, 0 -> -
num() { [ "$1" -eq 0 ] && echo "-" || echo "$1" | sed -e :a -e "s/\(.*[0-9]\)\([0-9]\{3\}\)/\1'\2/;ta"; }

# KiB -> 3.90 GiB / 59.1 MiB
size() { awk -v k="$1" 'BEGIN { if (k >= 1048576) printf "%.2f GiB", k / 1048576; else printf "%.1f MiB", k / 1024 }'; }

# Sum the "Receiving objects" / "Resolving deltas" counters of a clone log.
# The first "Cloning into" section is the main repo, the others are submodules.
# Prints: objects deltas sub_objects sub_deltas
parse_progress() {
    tr '\r' '\n' < "$1" | awk '
        function count(line) { match(line, /\([0-9]+\//); return substr(line, RSTART + 1, RLENGTH - 2) + 0 }
        /^Cloning into/            { section++ }
        /Receiving objects: +100%/ { if (section <= 1) o += count($0); else so += count($0) }
        /Resolving deltas: +100%/  { if (section <= 1) d += count($0); else sd += count($0) }
        END { print o + 0, d + 0, so + 0, sd + 0 }'
}

## Preparation

HEAD_SHA=$(git ls-remote "$REPO_URL" "refs/heads/$BRANCH" | cut -f1)
[ -n "$HEAD_SHA" ] || { echo "Cannot read branch '$BRANCH' of $REPO_URL"; exit 1; }

WORK_DIR=$(mktemp -d)
trap 'rm -rf "${WORK_DIR:?}"' EXIT
CLONE_DIR="$WORK_DIR/clone"
LOG="$WORK_DIR/clone.log"

export GIT_TERMINAL_PROMPT=0

echo "A full clone can need several GiB of free disk space and takes a while." >&2
echo >&2

## Run the scenarios and print the table

echo "<!-- $REPO_URL @ $BRANCH ($HEAD_SHA), $(date +%F), $(git --version) -->"
echo "| Clone method                     | Objects | Deltas  | Files | Sub objects | Sub deltas | Sub files |   Size    |  Time   |"
echo "| :------------------------------- | :-----: | :-----: | :---: | :---------: | :--------: | :-------: | :-------: | :-----: |"

for scenario in "${SCENARIOS[@]}"; do
    IFS='|' read -r label flags <<< "$scenario"
    rm -rf "${CLONE_DIR:?}"

    start=$SECONDS
    # $flags must be split into separate arguments on purpose
    # shellcheck disable=SC2086
    git -c core.longpaths=true clone --progress --recurse-submodules --jobs 1 $flags "$REPO_URL" "$CLONE_DIR" > /dev/null 2> "$LOG" \
        || { echo "Cloning failed for $label, skipping it" >&2; continue; }
    elapsed=$((SECONDS - start))

    read -r objects deltas sub_objects sub_deltas <<< "$(parse_progress "$LOG")"
    files=$(git -C "$CLONE_DIR" ls-files | wc -l)
    sub_files=$(git -C "$CLONE_DIR" submodule foreach --quiet --recursive 'git ls-files | wc -l' | awk '{ s += $1 } END { print s + 0 }')

    printf "| %-32s | %7s | %7s | %5s | %11s | %10s | %9s | %9s | %7s |\n" \
        "$label" "$(num "$objects")" "$(num "$deltas")" "$(num "$files")" \
        "$(num "$sub_objects")" "$(num "$sub_deltas")" "$(num "$sub_files")" \
        "$(size "$(du -sk "$CLONE_DIR" | cut -f1)")" "$((elapsed / 60))m $(printf "%02d" $((elapsed % 60)))s"
done

echo
echo "Every clone uses --recurse-submodules, so Time includes the submodules. Size is the whole clone directory."
echo "--depth implies --single-branch, so a separate row for the two combined would be identical."
