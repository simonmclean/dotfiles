#!/bin/bash

SPACE_COMMANDS=()

# Record what this config is being built for, so monitor_watch.sh can tell
# whether the bar still matches the monitors that are actually connected.
MONITOR_COUNT=$(monitor_count)
echo "$MONITOR_COUNT" > "$MONITOR_COUNT_FILE"

# Assumes aerospace's monitor ids line up with sketchybar's display ids.
for monitor in $(seq 1 "$MONITOR_COUNT"); do
  for sid in $(aerospace list-workspaces --monitor "$monitor"); do
    SPACE_COMMANDS+=(
      --add item space.$sid left
      --set space.$sid
        display=$monitor
        icon=$sid
        icon.padding_left=6
        label.font="sketchybar-app-font:Regular:14.0"
        label.padding_right=10
        label.padding_left=0
        label.y_offset=-1
        click_script="aerospace workspace $sid"
    )
  done
done

space_style=(
  drawing=off
  script="$PLUGIN_DIR/space.sh"
)

space_separator=(
  icon="􀆊"
  icon.color=$ACCENT_COLOR
  icon.padding_left=4
  label.drawing=off
  background.drawing=off
  script="$PLUGIN_DIR/space_icons.sh"
)

# Invisible item whose only job is to reload the bar when the set of connected
# monitors changes, since the workspace items above cannot be rebuilt in place.
monitor_watch=(
  drawing=off
  updates=on
  script="$PLUGIN_DIR/monitor_watch.sh"
)

sketchybar "${SPACE_COMMANDS[@]}" \
           --add item space_style left \
           --subscribe space_style aerospace_workspace_change \
           --set space_style "${space_style[@]}" \
           --add item space_separator left \
           --subscribe space_separator aerospace_workspace_change aerospace_windows_change front_app_switched space_windows_change display_change \
           --set space_separator "${space_separator[@]}" \
           --add item monitor_watch left \
           --subscribe monitor_watch display_change system_woke \
           --set monitor_watch "${monitor_watch[@]}"

$PLUGIN_DIR/space_icons.sh
