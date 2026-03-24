#!/usr/bin/env bash
# Completion coverage: reports which top-level commands have test assertions
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
COMPLETIONS="$SCRIPT_DIR/../completions/obsidian.fish"
TESTS_DIR="$SCRIPT_DIR"

MIN_COVERAGE=20  # percent — we test representative samples, not exhaustively

# Extract all top-level command names from the completions file
defined=$(grep '__obsidian_no_subcommand' "$COMPLETIONS" \
    | grep -oP "\-a\s+'?([^'\s]+)'?" | sed "s/-a //;s/'//g" | sort -u)

# Extract all command names asserted in test files (from assert_completion "obsidian " "CMD")
tested=$(grep -oh 'assert_completion "obsidian " "[^"]*"' "$TESTS_DIR"/*.bats \
    | sed 's/.*"obsidian " "//;s/"$//' | sort -u)

total=$(echo "$defined" | wc -l)
covered=$(comm -12 <(echo "$defined") <(echo "$tested") | wc -l)
uncovered=$(comm -23 <(echo "$defined") <(echo "$tested"))
uncovered_count=$(echo "$uncovered" | grep -c . || true)
pct=$((covered * 100 / total))

echo "=== Completion Coverage ==="
echo "Defined commands:  $total"
echo "Tested commands:   $covered"
echo "Untested commands: $uncovered_count"
echo "Coverage:          ${pct}%"
echo ""

if [ "$uncovered_count" -gt 0 ]; then
    echo "Untested:"
    echo "$uncovered" | sed 's/^/  - /'
    echo ""
fi

if [ "$pct" -lt "$MIN_COVERAGE" ]; then
    echo "FAIL: Coverage ${pct}% is below minimum ${MIN_COVERAGE}%"
    exit 1
fi

echo "OK: Coverage ${pct}% meets minimum ${MIN_COVERAGE}%"
