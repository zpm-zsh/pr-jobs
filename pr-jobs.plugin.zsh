# Standarized ZSH polyfills, following:
# https://github.com/zdharma/Zsh-100-Commits-Club/blob/master/Zsh-Plugin-Standard.adoc
0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_JOBS_SYMBOL:=''}

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

zmodload zsh/parameter

typeset -g pr_jobs=''

function _pr_jobs() {
  if (( $#jobstates )); then
    pr_jobs=" %{$c[blue]$c[bold]$c[dim]%}$PR_JOBS_SYMBOL%{$c[reset]%}"
  else
    pr_jobs=''
  fi
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_jobs
_pr_jobs
