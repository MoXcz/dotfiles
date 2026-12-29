#!/usr/bin/env bash
# usage: ssh-pick.sh                  pick a host, then connect in a new window
#        ssh-pick.sh connect <host>   connect here, with passwords from ssh-askpass.sh
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

list_hosts() {
  local file key rest word included
  for file in "$@"; do
    [[ -r $file ]] || continue
    while read -r key rest; do
      case "${key,,}" in
      host)
        read -ra words <<<"$rest"
        for word in "${words[@]}"; do
          [[ $word == \#* ]] && break
          [[ $word == *[*?!]* ]] || echo "${word//\"/}"
        done
        ;;
      include)
        for word in $rest; do
          word="${word/#\~/$HOME}"
          [[ $word == /* ]] || word="$HOME/.ssh/$word"
          # unquoted so globs expand
          for included in $word; do list_hosts "$included"; done
        done
        ;;
      esac
    done < <(sed -E 's/^[[:space:]]*([A-Za-z]+)[[:space:]]*=[[:space:]]*/\1 /; s/\r$//' "$file"; echo)
  done
}

if [[ $1 == connect ]]; then
  SSH_ASKPASS_SENT=$(mktemp) || exit 1
  trap 'rm -f "$SSH_ASKPASS_SENT"' EXIT
  export SSH_ASKPASS_SENT SSH_ASKPASS="$here/ssh-askpass.sh" SSH_ASKPASS_REQUIRE=force
  # most servers have no terminfo entry for tmux-256color
  TERM=xterm-256color ssh -- "$2"
  status=$?
  if [[ $status -eq 255 ]]; then
    echo "ssh failed; press any key to close"
    read -rn 1 -s
  fi
  exit "$status"
fi

host=$(list_hosts "$HOME/.ssh/config" | awk '!seen[$0]++' |
  fzf --prompt="ssh > " --print-query --bind=alt-enter:print-query \
    --header="or type user@host (alt-enter: use the text as typed)" | tail -n 1)
[[ -z $host ]] && exit 0
tmux new-window -n "$host" "$here/ssh-pick.sh" connect "$host"
