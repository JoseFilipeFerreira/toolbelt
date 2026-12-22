#!/bin/bash
BOLD_RED="\033[1;31m"
GREEN="\033[32m"
YELLOW="\033[33m"
BLUE="\033[34m"

__c(){
    local NO_COLOUR="\e[00m"
    local PRINTING_OFF="\["
    local PRINTING_ON="\]"
    printf "%s%s%s%s%s%s%s" \
        "$PRINTING_OFF" "$1" "$PRINTING_ON" "$2" "$PRINTING_OFF" "$NO_COLOUR" "$PRINTING_ON"
}

__stopped_jobs_status(){
    case "$(jobs | grep -c 'Stopped')" in
        0)
            ;;
        1)
            printf .
            ;;
        *)
            printf !
            ;;
    esac
}

PS1_ELEMENTS=()

[[ "$SSH_CLIENT" ]] && PS1_ELEMENTS+=("$(__c "$YELLOW" "\u@\h")")

PS1_ELEMENTS+=("$(__c "$GREEN" "\w")")

PS1_ELEMENTS+=("$(__c "$BOLD_RED" "\$(__stopped_jobs_status)")")

if [[ -f /usr/share/git/completion/git-prompt.sh ]]; then
    source /usr/share/git/completion/git-prompt.sh
elif [[ -f /usr/share/git/git-prompt.sh ]]; then
    source /usr/share/git/git-prompt.sh
fi

if hash __git_ps1 &>/dev/null; then
    PS1_ELEMENTS+=("$(__c "$BLUE" " \$(__git_ps1 %s)")")
fi

PS1=$(
    IFS=
    echo "${PS1_ELEMENTS[*]} "
)
export PS1

PS2="$(__c "$BLUE" "| ")"
export PS2

PS4="$(__c "$BLUE" "\$(basename \$0):\$LINENO: ")"
export PS4

PROMPT_COMMAND='printf "\033]0;%s@%s:%s\007" "${USER}" "${HOSTNAME%%.*}" "${PWD/#$HOME/\~}"'
