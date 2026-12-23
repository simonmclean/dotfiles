#!/bin/bash

# Restyles every workspace item in one sketchybar call.

source "$CONFIG_DIR/colors.sh"

FOCUSED=${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}
FOCUSED_MONITOR_WORKSPACES=$'\n'"$(aerospace list-workspaces --monitor focused)"$'\n'

SPACE_COMMANDS=()

for sid in $(aerospace list-workspaces --all); do
  if [ "$sid" = "$FOCUSED" ]; then
    BG=$ACCENT_COLOR
    FG=$ON_ACCENT_COLOR
  elif [[ $FOCUSED_MONITOR_WORKSPACES == *$'\n'"$sid"$'\n'* ]]; then
    BG=$BAR_COLOR
    FG=$ACCENT_COLOR
  else
    BG=$BAR_COLOR
    FG=$ACCENT_COLOR_TRANSPARENT
  fi

  SPACE_COMMANDS+=(
    --set space.$sid
      background.drawing=on
      background.color=$BG
      label.color=$FG
      icon.color=$FG
  )
done

sketchybar "${SPACE_COMMANDS[@]}"
