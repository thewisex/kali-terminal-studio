#!/usr/bin/env bash
set -euo pipefail

# Installs a separate GNOME Terminal profile and leaves shell startup files alone.
if ! command -v gsettings >/dev/null 2>&1 || ! gsettings list-schemas | grep -qx 'org.gnome.Terminal.ProfilesList'; then
  echo 'GNOME Terminal settings are unavailable. Run this from a GNOME desktop with GNOME Terminal installed.' >&2
  exit 1
fi

uuid='7d5a3f2b-9c41-4e80-b671-202612220001'
profile_path="/org/gnome/terminal/legacy/profiles:/:${uuid}/"
profile_schema="org.gnome.Terminal.Legacy.Profile:${profile_path}"

# Add our profile without removing other profiles.
profiles=$(gsettings get org.gnome.Terminal.ProfilesList list)
if [[ "$profiles" != *"$uuid"* ]]; then
  profiles=${profiles%]}
  if [[ "$profiles" != '[' ]]; then profiles+=", "; fi
  profiles+="'$uuid']"
  gsettings set org.gnome.Terminal.ProfilesList list "$profiles"
fi

gsettings set org.gnome.Terminal.ProfilesList default "$uuid"
set_profile() {
  local key=$1 value=$2
  printf 'Setting %s ... ' "$key"
  gsettings set "$profile_schema" "$key" "$value"
  echo 'done'
}

set_profile visible-name "'Kali Work'"
set_profile use-theme-colors false
set_profile foreground-color "'#C8D5E2'"
set_profile background-color "'#101722'"
set_profile palette "['#101722', '#e06c75', '#36D6C5', '#e5bd72', '#72a9df', '#bd93d8', '#36D6C5', '#C8D5E2', '#667386', '#ff8790', '#66e3d5', '#f2d08b', '#8cbeef', '#d1a9ea', '#65e8db', '#FFFFFF']"
set_profile bold-color-same-as-fg false
set_profile bold-color "'#FFFFFF'"
set_profile bold-is-bright false
set_profile cursor-colors-set true
set_profile cursor-background-color "'#36D6C5'"
set_profile cursor-foreground-color "'#101722'"
set_profile font "'JetBrains Mono 12'"
set_profile use-system-font false
set_profile cursor-shape "'ibeam'"
set_profile cursor-blink-mode "'on'"
set_profile scrollbar-policy "'never'"
set_profile scrollback-unlimited true
set_profile use-transparent-background true
set_profile background-transparency-percent 18
gsettings set org.gnome.Terminal.Legacy.Settings default-show-menubar false
echo 'Hidden the GNOME Terminal menu bar.'
gsettings set org.gnome.Terminal.Legacy.Settings headerbar false
echo 'Disabled GNOME Terminal headerbar mode.'

echo 'Kali Work profile installed and set as the default GNOME Terminal profile.'
echo 'Close every GNOME Terminal window, then open Terminal again so its server reloads the header style and profile.'
echo 'Press F11 to remove all window chrome for a borderless fullscreen terminal.'
