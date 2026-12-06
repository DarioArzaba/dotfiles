-- ============================================================================
--  WezTerm config: Linux Mint (Cinnamon)
-- ============================================================================

local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

-- ============================================================================
--  Appearance
-- ============================================================================

config.color_scheme = 'Kanagawa Dragon (Gogh)'
config.font = wezterm.font 'Hack Nerd Font Mono'
config.font_size = 12
config.default_cursor_style = 'BlinkingBar'
config.enable_scroll_bar = true

-- Dim panes that aren't focused, so you can tell which one is active
config.inactive_pane_hsb = { saturation = 0.4, brightness = 0.4 }

-- Keep the window the same size when zooming the font
config.adjust_window_size_when_changing_font_size = false

-- ============================================================================
--  Tab bar
-- ============================================================================

config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false
config.tab_max_width = 32

-- ============================================================================
--  Behavior
-- ============================================================================

-- Lines of history kept per pane (default is 3500)
config.scrollback_lines = 10000

-- No beep sound
config.audible_bell = 'Disabled'

-- Don't ask "are you sure?" when closing the window.
config.window_close_confirmation = 'NeverPrompt'

-- Don't check GitHub for updates (you get updates from apt / the .deb anyway)
config.check_for_updates = false

-- ============================================================================
--  Keybinds (Ctrl+Shift+P (command palette) lists every action.)
-- ============================================================================

config.disable_default_key_bindings = true

config.keys = {
  -- COPY AND PASTE  -------------------------------------------------------------
  { key = 'c', mods = 'CTRL|SHIFT', action = act.CopyTo 'ClipboardAndPrimarySelection' },
  { key = 'v', mods = 'CTRL|SHIFT', action = act.PasteFrom 'Clipboard' },

  -- SPLIT PANES ----------------------------------------------------------
  { key = 'PageDown', mods = 'CTRL|SHIFT', action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = 'PageUp',   mods = 'CTRL|SHIFT', action = act.SplitVertical   { domain = 'CurrentPaneDomain' } },
  { key = 'Delete', mods = 'CTRL|SHIFT', action = act.CloseCurrentPane { confirm = false } },

  -- MOVE PANES  -----------------------------------------------------------
  { key = 'LeftArrow',  mods = 'CTRL|SHIFT', action = act.ActivatePaneDirection 'Left' },
  { key = 'RightArrow', mods = 'CTRL|SHIFT', action = act.ActivatePaneDirection 'Right' },
  { key = 'UpArrow',    mods = 'CTRL|SHIFT', action = act.ActivatePaneDirection 'Up' },
  { key = 'DownArrow',  mods = 'CTRL|SHIFT', action = act.ActivatePaneDirection 'Down' },

  -- RESIZE PANNES  --------------------------------------------------------------
  { key = 'LeftArrow',  mods = 'ALT|SHIFT', action = act.AdjustPaneSize { 'Left', 5 } },
  { key = 'RightArrow', mods = 'ALT|SHIFT', action = act.AdjustPaneSize { 'Right', 5 } },
  { key = 'UpArrow',    mods = 'ALT|SHIFT', action = act.AdjustPaneSize { 'Up', 3 } },
  { key = 'DownArrow',  mods = 'ALT|SHIFT', action = act.AdjustPaneSize { 'Down', 3 } },

  -- TABS AND WINDOWS  --------------------------------------------------------
  { key = 't',   mods = 'CTRL|SHIFT', action = act.SpawnTab 'CurrentPaneDomain' },
  { key = 'w',   mods = 'CTRL|SHIFT', action = act.CloseCurrentTab { confirm = true } },
  { key = 'n',   mods = 'CTRL|SHIFT', action = act.SpawnWindow },

  -- SCROLL ---------------------------------------------------------------
  { key = 'PageUp',   mods = 'SHIFT', action = act.ScrollByPage(-1) },
  { key = 'PageDown', mods = 'SHIFT', action = act.ScrollByPage(1) },
  { key = 'Home',     mods = 'SHIFT', action = act.ScrollToTop },
  { key = 'End',      mods = 'SHIFT', action = act.ScrollToBottom },

  -- SEARCH, COPY MODE, SELECT, CLEAR --------------------------------------------
  { key = 'f',     mods = 'CTRL|SHIFT', action = act.Search 'CurrentSelectionOrEmptyString' },
  { key = 'x',     mods = 'CTRL|SHIFT', action = act.ActivateCopyMode },
  { key = 'Space', mods = 'CTRL|SHIFT', action = act.QuickSelect },
  { key = 'k',     mods = 'CTRL|SHIFT', action = act.ClearScrollback 'ScrollbackAndViewport' },

  -- FULLSCREEN, PALETTE, RELOAD, UNICODE, DEBUG ------------------------------------------------
  { key = 'F11', mods = 'NONE',       action = act.ToggleFullScreen },
  { key = 'p',   mods = 'CTRL|SHIFT', action = act.ActivateCommandPalette },
  { key = 'r',   mods = 'CTRL|SHIFT', action = act.ReloadConfiguration },
  { key = 'u',   mods = 'CTRL|SHIFT', action = act.CharSelect },
  { key = 'l',   mods = 'CTRL|SHIFT', action = act.ShowDebugOverlay },
}

-- Alt+1 .. Alt+9 = jump to tab 1..9 (generated in a loop instead of 9 lines)
for i = 1, 9 do
  table.insert(config.keys, {
    key = tostring(i),
    mods = 'ALT',
    action = act.ActivateTab(i - 1), -- tabs are 0-indexed internally
  })
end

-- ============================================================================
--  Mouse
-- ============================================================================
-- These are ADDED to WezTerm's default mouse bindings (those are still on):
--   - Click and drag selects text (also fills the middle-click buffer)
--   - Double-click selects a word, triple-click selects a line
--   - Clicking a URL opens it in the browser
--   - Middle-click pastes the primary selection (standard Linux behavior)
-- ============================================================================

config.mouse_bindings = {
  -- Right-click: copy if text is selected, otherwise paste (Ctrl + Shift + C or V work too)
  {
    event = { Down = { streak = 1, button = 'Right' } },
    mods = 'NONE',
    action = wezterm.action_callback(function(window, pane)
      if window:get_selection_text_for_pane(pane) ~= '' then
        window:perform_action(act.CopyTo 'ClipboardAndPrimarySelection', pane)
        window:perform_action(act.ClearSelection, pane)
      else
        window:perform_action(act.PasteFrom 'Clipboard', pane)
      end
    end),
  },

  -- Ctrl + mouse wheel = font zoom (like a browser)
  {
    event = { Down = { streak = 1, button = { WheelUp = 1 } } },
    mods = 'CTRL',
    action = act.IncreaseFontSize,
  },
  {
    event = { Down = { streak = 1, button = { WheelDown = 1 } } },
    mods = 'CTRL',
    action = act.DecreaseFontSize,
  },
}

-- ============================================================================
--  REMOVED (from the old Windows/WSL config). Kept here so you remember why.
-- ============================================================================
-- config.default_domain = 'WSL:Ubuntu'
--   Made WezTerm on Windows open straight into WSL Ubuntu. The WSL domain
--   doesn't exist on Linux; WezTerm just uses your login shell here.
--
-- config.canonicalize_pasted_newlines = "LineFeed"
--   Fixed pastes from Windows apps into WSL: Windows text uses CRLF line
--   endings, and the extra \r broke multi-line pastes in bash/vim. Linux
--   uses LF already, so it's not needed.
-- ============================================================================

return config
