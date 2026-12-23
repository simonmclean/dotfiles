#!/bin/bash

source "$CONFIG_DIR/plugins/icon_map_fn.sh"

WINDOWS=$(aerospace list-windows --all --format '%{workspace}|%{app-name}')

SPACE_LABEL_COMMANDS=()

for workspace in $(aerospace list-workspaces --all); do
  icon_strip=""
  while IFS='|' read -r window_workspace app; do
    [ "$window_workspace" = "$workspace" ] || continue
    __icon_map "$app"
    icon_strip+=" $icon_result"
  done <<< "$WINDOWS"

  SPACE_LABEL_COMMANDS+=(--set space.$workspace label="${icon_strip:-—}")
done

sketchybar "${SPACE_LABEL_COMMANDS[@]}"
