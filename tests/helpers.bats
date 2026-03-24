#!/usr/bin/env bats
# Tests for helper functions: __obsidian_no_subcommand and __obsidian_using_subcommand

load test_helper

# ── __obsidian_no_subcommand ──

@test "bare 'obsidian ' shows top-level commands" {
    assert_completion "obsidian " "search"
    assert_completion "obsidian " "create"
    assert_completion "obsidian " "plugin:enable"
}

@test "'obsidian vault=test ' still shows top-level commands (vault= skipped)" {
    assert_completion "obsidian vault=test " "search"
    assert_completion "obsidian vault=test " "create"
}

@test "'obsidian --copy ' still shows top-level commands (--copy skipped)" {
    assert_completion "obsidian --copy " "search"
    assert_completion "obsidian --copy " "create"
}

@test "'obsidian vault=test --copy ' combines global options, still top-level" {
    assert_completion "obsidian vault=test --copy " "search"
}

# ── __obsidian_using_subcommand ──

@test "'obsidian search ' shows search args, not top-level commands" {
    assert_completion "obsidian search " "query="
    assert_no_completion "obsidian search " "create"
    assert_no_completion "obsidian search " "delete"
}

@test "'obsidian vault=test search ' shows search args (vault= skipped before subcommand)" {
    assert_completion "obsidian vault=test search " "query="
    assert_no_completion "obsidian vault=test search " "create"
}

@test "'obsidian --copy search ' shows search args (--copy skipped before subcommand)" {
    assert_completion "obsidian --copy search " "query="
    assert_no_completion "obsidian --copy search " "create"
}

@test "subcommand args don't leak across commands" {
    # 'query=' belongs to search, not create
    assert_no_completion "obsidian create " "query="
    # 'content=' belongs to create/append, not search
    assert_no_completion "obsidian search " "content="
}
