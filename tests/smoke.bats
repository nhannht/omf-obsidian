#!/usr/bin/env bats
# Smoke test: verify completions load without errors

load test_helper

@test "completions file sources without error" {
    run fish -c "source '$COMPLETIONS_FILE'"
    [ "$status" -eq 0 ]
}

@test "at least 50 top-level completions are registered" {
    local count
    count="$(fish_complete_names 'obsidian ' | wc -l)"
    [ "$count" -ge 50 ]
}
