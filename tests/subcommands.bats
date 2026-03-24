#!/usr/bin/env bats
# Tests for subcommand argument completions (representative sample)

load test_helper

# ── search (common command, format variants, boolean flags) ──

@test "search: has all expected args" {
    assert_completion "obsidian search " "query="
    assert_completion "obsidian search " "path="
    assert_completion "obsidian search " "limit="
    assert_completion "obsidian search " "case"
    assert_completion "obsidian search " "total"
    assert_completion "obsidian search " "format=json"
    assert_completion "obsidian search " "format=text"
}

# ── tasks (richest arg set — 12 args) ──

@test "tasks: has filtering and format args" {
    assert_completion "obsidian tasks " "file="
    assert_completion "obsidian tasks " "path="
    assert_completion "obsidian tasks " "done"
    assert_completion "obsidian tasks " "todo"
    assert_completion "obsidian tasks " "total"
    assert_completion "obsidian tasks " "verbose"
    assert_completion "obsidian tasks " "format=json"
}

@test "tasks: has scope args" {
    assert_completion "obsidian tasks " "active"
    assert_completion "obsidian tasks " "daily"
}

# ── plugin:enable (colon-namespaced, minimal args) ──

@test "plugin:enable: has expected args" {
    assert_completion "obsidian plugin:enable " "id="
    assert_completion "obsidian plugin:enable " "filter=community"
    assert_completion "obsidian plugin:enable " "filter=core"
}

@test "plugin:enable: no args from other commands" {
    assert_no_completion "obsidian plugin:enable " "query="
    assert_no_completion "obsidian plugin:enable " "content="
    assert_no_completion "obsidian plugin:enable " "file="
}

# ── create (file ops with paneType pattern) ──

@test "create: has file creation args" {
    assert_completion "obsidian create " "name="
    assert_completion "obsidian create " "content="
    assert_completion "obsidian create " "path="
    assert_completion "obsidian create " "template="
    assert_completion "obsidian create " "open"
    assert_completion "obsidian create " "overwrite"
    assert_completion "obsidian create " "newtab"
}

@test "create: no args from unrelated commands" {
    assert_no_completion "obsidian create " "query="
    assert_no_completion "obsidian create " "done"
    assert_no_completion "obsidian create " "plugin="
}
