sync_terminal_theme() {
  # Run ONLY inside native macOS Terminal app
  if [[ "$TERM_PROGRAM" != "Apple_Terminal" ]]; then
    return 0
  fi

  local BREW_PREFIX=$(brew --prefix)
  local CONFIG_DIR="$BREW_PREFIX/etc"
  local CONFIG_FILE="$CONFIG_DIR/ttsyncrc"
  local LIGHT_THEME="Clear Light"
  local DARK_THEME="Clear Dark"

  # Load user configuration if present
  if [[ -f "$CONFIG_FILE" ]]; then
    source "$CONFIG_FILE"
  fi

  # Check system dark mode state
  local IS_DARK=$(defaults read -g AppleInterfaceStyle 2>/dev/null)

  if [ "$IS_DARK" = "Dark" ]; then
    local TARGET_PROFILE=$DARK_THEME
  else
    local TARGET_PROFILE=$LIGHT_THEME
  fi

  # Apply profile to both default settings and active window/tab
  osascript -e "
    tell application \"Terminal\"
      set current settings of selected tab of front window to first settings set whose name is \"$TARGET_PROFILE\"
    end tell
  " > /dev/null 2>&1
}

# Run automatically when a new session starts
sync_terminal_theme
