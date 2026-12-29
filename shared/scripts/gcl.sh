#!/usr/bin/env bash
# usage: gcl.sh [<url> | <owner>/<repo>]
#        gcl.sh --check <url> | <owner>/<repo>   only look: prints the path if it is cloned
# Clones into ~/workspace/<host>/<repo>, lowercased, and opens it with tmux-sessionizer.sh.
# Without an argument it prompts, prefilled from the clipboard.
# exit codes: 0 cloned, 1 not cloned (or the clone failed), 2 not a repository,
#             3 the folder exists with another origin

# usage: fail <exit code> <message>
fail() {
  echo "$2" >&2
  [[ -n $prompted ]] && read -rn 1 -s
  exit "$1"
}

# Sets $url, $host and $path from any form git or a browser gives.
parse_repo() {
  url="${1%%[?#]*}"
  url="${url%/}"
  [[ $url =~ ^[A-Za-z0-9_-][A-Za-z0-9._-]*/[A-Za-z0-9._-]+$ ]] && url="git@github.com:${url%.git}.git"

  if [[ $url =~ ^(https?|ssh|git)://([^/@]*@)?([^/:]+)(:[0-9]+)?/(.+)$ ]]; then
    host="${BASH_REMATCH[3],,}"
    path="${BASH_REMATCH[5]}"
    # browser links can point inside a repo: /owner/repo/tree/main
    if [[ $host == github.com && $path =~ ^([^/]+/[^/]+)/ ]]; then
      path="${BASH_REMATCH[1]}"
      url="https://github.com/$path"
    fi
  elif [[ $url =~ ^([^/@:]+@)?([^/:]+):([^/].*|/.+)$ ]]; then
    host="${BASH_REMATCH[2],,}"
    path="${BASH_REMATCH[3]#/}"
  else
    return 1
  fi

  path="${path%.git}"
  path="${path,,}"
  [[ $path == */* && $host =~ ^[a-z0-9_-][a-z0-9._-]*$ && ${path##*/} =~ ^[a-z0-9._-]+$ && ${path##*/} != .?(.) ]]
}

if [[ $1 == --check ]]; then
  check=1
  shift
fi

input="$1"
if [[ -z $input && -z $check ]]; then
  prompted=1
  clip=$(timeout 1 wl-paste --no-newline --type text 2>/dev/null | head -n 1 | tr -d '\0')
  parse_repo "$clip" || clip=""
  read -re -i "$clip" -p "clone > " input
  [[ -z $input ]] && exit 0
fi

parse_repo "$input" || fail 2 "Not a repository: $input"
clone_url="$url"
wanted="$host/$path"
dest="$HOME/workspace/$host/${path##*/}"

if [[ -e $dest ]]; then
  origin=$(git config --file "$dest/.git/config" remote.origin.url)
  parse_repo "$origin" && [[ $host/$path == "$wanted" ]] ||
    fail 3 "$dest already exists with another origin: ${origin:-none}"
elif [[ -n $check ]]; then
  fail 1 "Not cloned: $dest"
else
  mkdir -p "${dest%/*}"
  git clone -- "$clone_url" "$dest" || fail 1 "Clone failed"
fi

if [[ -n $TMUX && -z $check ]]; then
  exec "$(dirname "${BASH_SOURCE[0]}")/tmux-sessionizer.sh" "$dest"
fi
echo "$dest"
