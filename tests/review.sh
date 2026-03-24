#!/usr/bin/env bash
# Project code review: fish linters + BATS tests + completion coverage
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

FISH_FILES=("$PROJECT_DIR"/completions/*.fish "$PROJECT_DIR"/init.fish)

pass_count=0
fail_count=0
warn_count=0

report_pass() { echo "  PASS: $1"; ((pass_count++)); }
report_fail() { echo "  FAIL: $1"; ((fail_count++)); }
report_warn() { echo "  WARN: $1"; ((warn_count++)); }

# ── Pass 1: Fish syntax check ──
echo "=== Pass 1: fish -n (syntax check) ==="
syntax_ok=true
for f in "${FISH_FILES[@]}"; do
    if fish -n "$f" 2>&1; then
        :
    else
        echo "  Syntax error in: $f"
        syntax_ok=false
    fi
done
if $syntax_ok; then
    report_pass "All fish files parse correctly"
else
    report_fail "Syntax errors found"
fi
echo ""

# ── Pass 2: Fish formatting ──
echo "=== Pass 2: fish_indent --check (formatting) ==="
format_ok=true
for f in "${FISH_FILES[@]}"; do
    if ! fish_indent --check "$f" >/dev/null 2>&1; then
        echo "  Formatting issue: $f"
        diff <(fish_indent "$f") "$f" | head -20
        format_ok=false
    fi
done
if $format_ok; then
    report_pass "All fish files are properly formatted"
else
    report_warn "Formatting issues found (run: fish_indent --write <file>)"
fi
echo ""

# ── Pass 3: BATS tests ──
echo "=== Pass 3: bats tests ==="
if bats "$SCRIPT_DIR/"*.bats; then
    report_pass "All BATS tests passed"
else
    report_fail "BATS tests failed"
fi
echo ""

# ── Pass 4: Completion coverage ──
echo "=== Pass 4: completion coverage ==="
if bash "$SCRIPT_DIR/coverage.sh"; then
    report_pass "Completion coverage meets threshold"
else
    report_fail "Completion coverage below threshold"
fi
echo ""

# ── Summary ──
echo "=== Summary ==="
echo "  $pass_count passed, $fail_count failed, $warn_count warnings"

if [ "$fail_count" -gt 0 ]; then
    echo "  REVIEW FAILED"
    exit 1
fi

if [ "$warn_count" -gt 0 ]; then
    echo "  REVIEW PASSED (with warnings)"
else
    echo "  REVIEW PASSED"
fi
