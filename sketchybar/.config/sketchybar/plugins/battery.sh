#!/bin/bash

source $HOME/.config/bash/theme.sh

BATT=$(pmset -g batt)
PERCENTAGE=$(grep -Eo '[0-9]+%' <<< "$BATT" | cut -d% -f1)

if [ -z "$PERCENTAGE" ]; then
  exit 0
fi

case ${PERCENTAGE} in
  9[0-9]|100)
    ICON="􀛨"
    ICON_COLOR=$SYSTEM_HEALTH_STATUS_4
  ;;
  [6-8][0-9])
    ICON="􀺸"
    ICON_COLOR=$SYSTEM_HEALTH_STATUS_4
  ;;
  [3-5][0-9])
    ICON="􀺶"
    ICON_COLOR=$SYSTEM_HEALTH_STATUS_3
  ;;
  [1-2][0-9])
    ICON="􀛩"
    ICON_COLOR=$SYSTEM_HEALTH_STATUS_2
  ;;
  *)
    ICON="􀛪"
    ICON_COLOR=$SYSTEM_HEALTH_STATUS_1
esac

if grep -q 'AC Power' <<< "$BATT"; then
  ICON="􀢋"
fi

battery=(
  icon="$ICON"
  icon.color="$ICON_COLOR"
  label="${PERCENTAGE}%"
)

sketchybar --set $NAME "${battery[@]}"
