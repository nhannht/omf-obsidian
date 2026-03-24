#!/usr/bin/env bats
# Tests for top-level completion registration

load test_helper

# ── Simple commands ──

@test "simple commands are registered" {
    for cmd in search create delete open read move rename append prepend; do
        assert_completion "obsidian " "$cmd"
    done
}

# ── Colon-namespaced commands (one from each family) ──

@test "plugin: namespace commands" {
    assert_completion "obsidian " "plugin:enable"
    assert_completion "obsidian " "plugin:disable"
    assert_completion "obsidian " "plugin:install"
    assert_completion "obsidian " "plugin:uninstall"
    assert_completion "obsidian " "plugin:reload"
}

@test "dev: namespace commands" {
    assert_completion "obsidian " "dev:screenshot"
    assert_completion "obsidian " "dev:console"
    assert_completion "obsidian " "dev:dom"
}

@test "daily: namespace commands" {
    assert_completion "obsidian " "daily:read"
    assert_completion "obsidian " "daily:append"
    assert_completion "obsidian " "daily:prepend"
    assert_completion "obsidian " "daily:path"
}

@test "sync: namespace commands" {
    assert_completion "obsidian " "sync:status"
    assert_completion "obsidian " "sync:history"
    assert_completion "obsidian " "sync:restore"
}

@test "property: namespace commands" {
    assert_completion "obsidian " "property:set"
    assert_completion "obsidian " "property:read"
    assert_completion "obsidian " "property:remove"
}

@test "publish: namespace commands" {
    assert_completion "obsidian " "publish:add"
    assert_completion "obsidian " "publish:list"
    assert_completion "obsidian " "publish:status"
}

@test "other namespaced commands" {
    assert_completion "obsidian " "base:create"
    assert_completion "obsidian " "history:list"
    assert_completion "obsidian " "search:context"
    assert_completion "obsidian " "template:read"
    assert_completion "obsidian " "theme:set"
    assert_completion "obsidian " "workspace:save"
    assert_completion "obsidian " "tab:open"
    assert_completion "obsidian " "snippet:enable"
}

# ── Global option ──

@test "--copy global option is registered" {
    assert_completion "obsidian --" "--copy"
}

# ── Total count ──

@test "at least 80 top-level completions registered" {
    local count
    count="$(fish_complete_names 'obsidian ' | wc -l)"
    [ "$count" -ge 80 ]
}
