#!/usr/bin/env zsh
source "${PROMPT_BUILDER:-$HOME/Projects/GitHub/zpm-zsh/prompt-builder}/ci/harness.zsh"

load_plugin colors
load_plugin pr-jobs

run_hooks
assert_eq '' "$pr_jobs" 'empty without background jobs'

PR_JOBS_SYMBOL='J'
sleep 5 &
run_hooks
assert_eq ' J' "$(plain "$pr_jobs")" 'PR_JOBS_SYMBOL set after load is rendered while a job runs'

kill %1 2>/dev/null
wait 2>/dev/null
run_hooks
assert_eq '' "$pr_jobs" 'empty again once the job is gone'

harness_finish
