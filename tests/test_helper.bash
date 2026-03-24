#!/usr/bin/env bash
# Shared helpers for BATS tests

COMPLETIONS_FILE="$(cd "$(dirname "$BATS_TEST_FILENAME")/.." && pwd)/completions/obsidian.fish"

# Run a fish completion query after sourcing our completions file.
# Returns the raw completion output (tab-separated: command\tdescription).
fish_complete() {
    FISH_COMPLETE_QUERY="$1" fish -c "source '$COMPLETIONS_FILE'; complete -C \$FISH_COMPLETE_QUERY"
}

# Extract just the completion names (first column, before tab).
fish_complete_names() {
    fish_complete "$1" | cut -f1
}

# Assert that a completion name exists in the output.
# Usage: assert_completion "obsidian " "search"
assert_completion() {
    local query="$1"
    local expected="$2"
    local names
    names="$(fish_complete_names "$query")"
    if ! echo "$names" | grep -qxF -- "$expected"; then
        echo "Expected completion '$expected' not found in: $names" >&2
        return 1
    fi
}

# Assert that a completion name does NOT exist in the output.
assert_no_completion() {
    local query="$1"
    local unexpected="$2"
    local names
    names="$(fish_complete_names "$query")"
    if echo "$names" | grep -qxF -- "$unexpected"; then
        echo "Unexpected completion '$unexpected' found in: $names" >&2
        return 1
    fi
}
