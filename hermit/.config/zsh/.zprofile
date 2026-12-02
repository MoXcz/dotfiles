if [[ -z "$WAYLAND_DISPLAY" && -z "$SSH_CONNECTION" && "$(tty)" == "/dev/tty1" ]]; then
  if pgrep -u "$UID" -x Hyprland >/dev/null; then
    print -P '%F{yellow}Hyprland is already running on another TTY; not starting a second compositor.%f'
  else
    exec start-hyprland
  fi
fi
