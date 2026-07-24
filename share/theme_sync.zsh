sync_terminal_theme() {
  # Run ONLY inside native macOS Terminal app
  if [[ "$TERM_PROGRAM" != "Apple_Terminal" ]]; then
    return 0
  fi

  local CONFIG_DIR
  if [[ -d "/opt/homebrew/etc" ]]; then
    CONFIG_DIR="/opt/homebrew/etc" # Apple Silicon
  else
    CONFIG_DIR="/usr/local/etc"    # Intel
  fi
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

  # Single AppleScript call to check state and apply only if needed
  osascript -e "
    tell application \"Terminal\"
      set currentDefault to name of default settings
      
      if currentDefault is not \"$TARGET_PROFILE\" then
        set default settings to settings set \"$TARGET_PROFILE\"
        
        repeat with w in windows
          repeat with t in tabs of w
            set current settings of t to settings set \"$TARGET_PROFILE\"
          end repeat
        end repeat
      end if
    end tell
  " > /dev/null 2>&1
}

# Run automatically when a new session starts
sync_terminal_theme
