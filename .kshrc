# ksh environment file

###############################################################################
# ENVIRONMENT VARIABLES                                                       #
###############################################################################

# SEARCH PATHS
PATH=$HOME/bin\
:/bin\
:/sbin\
:/usr/bin\
:/usr/sbin\
:/usr/X11R6/bin\
:/usr/local/bin:\
/usr/local/sbin
export PATH

# LANGUAGE
LC_ALL=en_US.UTF-8
LANG=en_US.UTF-8
LC_MESSAGES=c
LC_NUMERIC=c
LC_TIME=lt_LT.UTF-8
export LC_ALL LANG LC_MESSAGES LC_NUMERIC LC_TIME

# SOFTWARE PREFERENCES
EDITOR="vim"
VISUAL="vim"
BROWSER="firefox"
PAGER="less"
TERM="xterm-256color"
export EDITOR VISUAL BROWSER PAGER TERM


###############################################################################
# INTERACTIVE ENVIRONMENT                                                     #
###############################################################################

# LOAD LOCAL STUFF
[ -f ~/.kshrc.local ] && ~/.kshrc.local

# STOP HERE IF SHELL IS NON-INTERACTIVE
[[ $- != *i* ]] && return

# HISTORY
HISTCONTROL=ignoredups:ignorespace:erasedups
HISTFILE=$HOME/.ksh_history
HISTSIZE=2000
export HISTCONTROL HISTFILE HISTSIZE

# LESS
LESS="-giJmR--tilde"
LESSHISTFILE="$HOME/.less_history"
export LESS LESSHISTFILE


###############################################################################
# SHELL SETTINGS                                                              #
###############################################################################

ulimit -c 0
stty -ixon -ixoff
set -o emacs
set bell-style none

# LOAD COMPLETION FILE
[ -f ~/.kshrc.autocomplete ] && . ~/.kshrc.autocomplete

# PROMPT
RED="\[$(tput setaf 196)\]"
GREY="\[$(tput setaf 248)\]"
RESET="\[$(tput op)\]"

gitstatus() {
	_path="$PWD"
	while [ -n "$_path" ]
	do [ -d "$_path/.git" ] \
		&& echo "($(git --no-pager branch --no-color --show-current))" \
		&& break
		_path="${_path%/*}"
	done
}

if [ $(id -u) -eq 0 ]
then
	PS1="${x}${RED}\${?}|\w\\$ ${RESET}${x}"
else
	if command -v git > /dev/null
	then
		PS1="${x}${GREY}\${?}|\w\$(gitstatus)\\$ ${RESET}${x}"
	else
		PS1="${x}${GREY}\${?}|\w\\$ ${RESET}${x}"
	fi
fi

# funny
/usr/games/fortune
