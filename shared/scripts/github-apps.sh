#!/usr/bin/env bash
# Install or update apps from their own GitHub releases, into ~/.local, without sudo.
# usage: github-apps.sh [maple] [localsend] [zen]   (default: all)
#
# Each download is checked against the SHA-256 that GitHub lists for it. Zen
# updates itself, so it is only downloaded once.

set -euo pipefail

DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
OPT="$HOME/.local/opt"
BIN="$HOME/.local/bin"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# usage: latest <owner/repo> <asset name regex>; sets VERSION, URL and SHA
latest() {
  local json
  json=$(curl -fsSL "https://api.github.com/repos/$1/releases/latest")
  read -r VERSION URL SHA < <(jq -r --arg name "$2" '
    .tag_name as $v | first(.assets[] | select(.name | test($name)))
    | "\($v) \(.browser_download_url) \(.digest // "" | ltrimstr("sha256:"))"' <<<"$json") || true
  [[ -n ${SHA:-} ]] || { echo "$1: no release file with a checksum matches $2" >&2; return 1; }
}

# usage: download <file>
download() {
  curl -fL --progress-bar -o "$1" "$URL"
  sha256sum --check --quiet <<<"$SHA  $1"
}

# usage: replace <new dir> <target>; the old version stays until the new one is complete
replace() {
  mkdir -p "$(dirname "$2")"
  rm -rf "$2.new"
  mv "$1" "$2.new"
  rm -rf "$2"
  mv "$2.new" "$2"
}

# Zen ties its profile to the install path, and two copies would be confusing anyway.
from_pacman() {
  pacman -Qq "$1" >/dev/null 2>&1 || return 1
  echo "$1 is installed with pacman, skipped. Remove it first: sudo pacman -R $1"
}

is_current() {
  [[ -f $1/.version && $(<"$1/.version") == "$VERSION" ]]
}

# usage: icon <name> <size> <png>
icon() {
  install -Dm644 "$3" "$DATA/icons/hicolor/${2}x$2/apps/$1.png"
}

install_maple() {
  local dir="$DATA/fonts/MapleMono-NF"
  from_pacman maplemono-nf && return
  latest subframe7536/maple-font '^MapleMono-NF\.zip$'
  if ! is_current "$dir"; then
    download "$tmp/maple.zip"
    unzip -q "$tmp/maple.zip" -d "$tmp/maple"
    echo "$VERSION" >"$tmp/maple/.version"
    replace "$tmp/maple" "$dir"
    fc-cache "$dir"
  fi
  echo "Maple Mono NF $VERSION"
}

install_localsend() {
  local dir="$OPT/localsend" size
  from_pacman localsend-bin && return
  latest localsend/localsend '^LocalSend-[0-9.]+-linux-x86-64\.tar\.gz$'
  if ! is_current "$dir"; then
    download "$tmp/localsend.tar.gz"
    mkdir "$tmp/localsend"
    tar -xzf "$tmp/localsend.tar.gz" -C "$tmp/localsend"
    echo "$VERSION" >"$tmp/localsend/.version"
    replace "$tmp/localsend" "$dir"
  fi
  mkdir -p "$BIN" "$DATA/applications"
  ln -sfn "$dir/localsend_app" "$BIN/localsend"
  for size in 128 256; do
    icon localsend "$size" "$dir/data/flutter_assets/assets/img/logo-$size.png"
  done
  cat >"$DATA/applications/localsend.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=LocalSend
GenericName=File sharing
Icon=localsend
Exec=$dir/localsend_app %U
Categories=GTK;FileTransfer;Utility;
StartupNotify=true
StartupWMClass=org.localsend.localsend_app
EOF
  echo "LocalSend $VERSION"
}

install_zen() {
  local dir="$OPT/zen" size
  from_pacman zen-browser-bin && return
  if [[ ! -x $dir/zen ]]; then
    latest zen-browser/desktop '^zen\.linux-x86_64\.tar\.xz$'
    download "$tmp/zen.tar.xz"
    tar -xJf "$tmp/zen.tar.xz" -C "$tmp"
    replace "$tmp/zen" "$dir"
  fi
  mkdir -p "$BIN" "$DATA/applications"
  ln -sfn "$dir/zen" "$BIN/zen-browser"
  for size in 16 32 48 64 128; do
    icon zen-browser "$size" "$dir/browser/chrome/icons/default/default$size.png"
  done
  cat >"$DATA/applications/zen.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Zen Browser
GenericName=Web Browser
Icon=zen-browser
Exec=$dir/zen %u
Categories=Network;WebBrowser;
MimeType=text/html;text/xml;application/xhtml+xml;application/pdf;x-scheme-handler/http;x-scheme-handler/https;x-scheme-handler/mailto;
StartupNotify=true
StartupWMClass=zen
Actions=new-window;new-private-window;

[Desktop Action new-window]
Name=New Window
Exec=$dir/zen --new-window

[Desktop Action new-private-window]
Name=New Private Window
Exec=$dir/zen --private-window
EOF
  echo "Zen $(sed -n 's/^Version=//p' "$dir/application.ini")"
}

(($#)) || set -- maple localsend zen
for app in "$@"; do
  case $app in
  maple | localsend | zen) ;;
  *) sed -n '3p' "$0" | cut -c3- >&2; exit 2 ;;
  esac
done
for app in "$@"; do "install_$app"; done

if [[ -d $DATA/applications ]] && command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$DATA/applications"
fi
