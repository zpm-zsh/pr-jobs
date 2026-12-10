#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-jobs
local default_symbol="$PR_JOBS_SYMBOL"

run_hooks
assert_eq '' "$pr_jobs" 'empty without background jobs'
assert_eq $'\xef\x83\xb3' "$default_symbol" 'default symbol is the Nerd Font bell U+F0F3'

PR_JOBS_SYMBOL='J'
sleep 5 &
run_hooks
assert_eq ' J' "$(plain "$pr_jobs")" 'PR_JOBS_SYMBOL set after load is rendered while a job runs'

kill %1 2>/dev/null
wait 2>/dev/null
run_hooks
assert_eq '' "$pr_jobs" 'empty again once the job is gone'

PR_JOBS_SYMBOL='%'
sleep 5 &
run_hooks
assert_match '%' "$(plain "$pr_jobs")" 'a literal % in the symbol is shown'
assert_eq 0 "$(plain "$pr_jobs" | grep -c '%{')" 'a literal % does not open a prompt escape'
kill %1 2>/dev/null; wait 2>/dev/null

harness_finish
