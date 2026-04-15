# ~/.bashrc

[[ "$-" != *i* ]] && return

# History options
export HISTCONTROL=ignoreboth
export HISTFILESIZE=1000
export HISTIGNORE=$'[fb]g:exit:ls'
export HISTSIZE=1000
export PROMPT_COMMAND="history -a"

# Set history of less command options
export LESSHISTFILE="${HOME}/.cache/less/.lesshst"
export LESSHISTSIZE=100

# Set bash shell options
set -o ignoreeof
set -o notify
shopt -s checkwinsize
shopt -s globstar
shopt -s histappend
shopt -s nocaseglob
shopt -s cdspell

# Set PS1 (1st prompt string)
if command -v git &> /dev/null; then
    PS1="\[\033[00;35m\]($MSYSTEM)"
    if test -z "$WINELOADERNOEXEC"; then
        GIT_EXEC_PATH="$(git --exec-path 2>/dev/null)"
        COMPLETION_PATH="${GIT_EXEC_PATH%/libexec/git-core}"
        COMPLETION_PATH="${COMPLETION_PATH%/lib/git-core}"
        COMPLETION_PATH="$COMPLETION_PATH/share/git/completion"
        if test -f "$COMPLETION_PATH/git-prompt.sh"; then
            source "$COMPLETION_PATH/git-completion.bash"
            source "$COMPLETION_PATH/git-prompt.sh"
            PS1="$PS1""\[\033[00;36m\]"
            PS1="$PS1""\$(__git_ps1) "
        fi
    fi
    PS1="$PS1""\[\033[00;33m\]\w "
    PS1="$PS1""\[\033[00m\]\$ "
    export PS1
else
    export PS1="\[\e[00;35m\]($MSYSTEM) \[\e[00;33m\]\w \[\e[00m\]\\$ "
fi

# Set the title of XTERM
case "$TERM" in
xterm*|rxvt*)
    export PS1="\[\e]0;Bash Shell: [\u@\h \w ]\a\]$PS1"
    ;;
*)
    ;;
esac

# Set LS_COLORS & Set color support of some commands
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls="ls --color=auto"
    alias dir="dir --color=auto"
    alias vdir="vdir --color=auto"
    alias grep="grep --color=auto"
    alias fgrep="fgrep --color=auto"
    alias egrep="egrep --color=auto"
fi

# Set GCC_COLORS
export GCC_COLORS="error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01"

# Set Bash Aliases
if [ -f ~/.bash_aliases ]; then
    source ~/.bash_aliases
fi

# Set bash completion options
export COMP_CVS_REMOTE=1
export COMP_CONFIGURE_HINTS=1
export COMP_TAR_INTERNAL_PATHS=1
[[ -f /etc/bash_completion ]] && . /etc/bash_completion
