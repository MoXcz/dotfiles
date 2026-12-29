#!/usr/bin/env bash
# usage: ssh-askpass.sh <prompt>       called by ssh, prints the answer
#        ssh-askpass.sh --save <who> [<notice>]   runs in the popup, saves to the keyring

if [[ $1 == --save && $# -gt 1 ]]; then
  [[ -n $3 ]] && echo "$3"
  printf 'Password for %s\nSaved in the keyring. Ctrl-C to type it without saving.\n\n' "$2"
  read -rs -p "> " password
  [[ -n $password ]] && printf %s "$password" | secret-tool store --label="ssh $2" service tmux-ssh account "$2"
  exit
fi

prompt="$1"

ask_in_pane() {
  local answer hide=-s
  [[ $prompt == *"(yes/no"* || $SSH_ASKPASS_PROMPT == confirm ]] && hide=
  {
    read -r $hide -p "$prompt" answer
    [[ -n $hide ]] && echo >&2
  } </dev/tty 2>/dev/tty
  # ssh takes an empty answer to a confirmation as yes
  [[ $SSH_ASKPASS_PROMPT == confirm && $answer != yes ]] && exit 1
  printf '%s\n' "$answer"
  exit 0
}

# "none" is a notice, such as "touch your security key"
if [[ $SSH_ASKPASS_PROMPT == none ]]; then
  echo "$prompt" >/dev/tty
  exit 0
fi

# A server controls the text after "(user@host) ", so that form is matched first and
# only a bare password question counts; anything else could be a one-time code.
if [[ $prompt =~ ^\(([^\)]+@[^\)]+)\)\ (.*)$ ]]; then
  who="${BASH_REMATCH[1]}"
  [[ ${BASH_REMATCH[2]} =~ ^[Pp]assword(\ for\ [^ ]+)?:\ *$ ]] || ask_in_pane
elif [[ $prompt =~ ^([^\ ]+@[^\ ]+)\'s\ password:\ *$ ]]; then
  who="${BASH_REMATCH[1]}"
else
  ask_in_pane
fi

# ssh asking twice in one connection means the saved password was refused
if grep -qxF -- "$who" "$SSH_ASKPASS_SENT" 2>/dev/null; then
  secret-tool clear service tmux-ssh account "$who"
  notice="Password refused, try again."
fi

password=$(secret-tool lookup service tmux-ssh account "$who")
if [[ -z $password ]]; then
  tmux display-popup -t "$TMUX_PANE" -w 60 -h 9 -T " ssh " -E "${BASH_SOURCE[0]}" --save "$who" "$notice" >/dev/null 2>&1
  password=$(secret-tool lookup service tmux-ssh account "$who")
fi
[[ -z $password ]] && ask_in_pane

[[ -n $SSH_ASKPASS_SENT ]] && echo "$who" >>"$SSH_ASKPASS_SENT"
printf '%s\n' "$password"
