#!/usr/bin/env bash

for device in /sys/class/drm/card[0-9]*/device; do
  [[ $(basename "$(readlink -f "$device/driver")") == amdgpu ]] || continue
  [[ -r "$device/gpu_busy_percent" ]] || continue
  read -r usage < "$device/gpu_busy_percent"
  [[ $usage =~ ^[0-9]+$ ]] || continue

  for sensor in "$device"/hwmon/hwmon*/temp1_input; do
    [[ -r "$sensor" ]] || continue
    read -r temperature < "$sensor"
    [[ $temperature =~ ^[0-9]+$ ]] || continue
    printf '| GPU: %s%% at %s °C\n' "$usage" "$((temperature / 1000))"
    exit 0
  done

  printf '| GPU: %s%%\n' "$usage"
  exit 0
done

if command -v nvidia-smi >/dev/null 2>&1; then
  if metrics=$(nvidia-smi --query-gpu=utilization.gpu,temperature.gpu --format=csv,noheader,nounits 2>/dev/null); then
    IFS=',' read -r usage temperature <<< "$metrics"
    usage=${usage//[[:space:]]/}
    temperature=${temperature//[[:space:]]/}
    if [[ $usage =~ ^[0-9]+$ && $temperature =~ ^[0-9]+$ ]]; then
      printf '| GPU: %s%% at %s °C\n' "$usage" "$temperature"
      exit 0
    fi
  fi
fi

printf '\n'
