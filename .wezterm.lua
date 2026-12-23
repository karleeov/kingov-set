local wezterm = require 'wezterm'
local act = wezterm.action

local is_windows = wezterm.target_triple:find('windows') ~= nil
local wsl_domains = wezterm.default_wsl_domains and wezterm.default_wsl_domains() or {}

local has_ubuntu = false
for _, domain in ipairs(wsl_domains) do
  domain.default_cwd = '~'
  if domain.name == 'WSL:Ubuntu' or domain.distribution == 'Ubuntu' then
    has_ubuntu = true
  end
end

local default_prog
if has_ubuntu then
  default_prog = { 'wsl.exe', '--distribution', 'Ubuntu' }
elseif is_windows then
  default_prog = { 'pwsh.exe', '-NoLogo' }
else
  default_prog = { 'zsh', '-l' }
end

return {
  default_prog = default_prog,
  font = wezterm.font_with_fallback({
    { family = 'JetBrainsMono Nerd Font', weight = 'Regular' },
    { family = 'FiraCode Nerd Font Mono', weight = 'Regular' },
    { family = 'Cascadia Mono', weight = 'Regular' },
  }),
  font_size = 12,
  color_schemes = {
    ['Custom Cyberpunk'] = {
      foreground = '#00ff9f',
      background = '#000000',
      cursor_bg = '#00ff9f',
      cursor_border = '#00ff9f',
      cursor_fg = '#000000',
      selection_bg = '#00b8ff',
      selection_fg = '#000000',
      ansi = { '#000000', '#bd00ff', '#00ff9f', '#d600ff', '#00b8ff', '#001eff', '#00ff9f', '#ffffff' },
      brights = { '#000000', '#bd00ff', '#00ff9f', '#d600ff', '#00b8ff', '#001eff', '#00ff9f', '#ffffff' },
    },
  },
  color_scheme = 'Custom Cyberpunk',
  adjust_window_size_when_changing_font_size = false,
  audible_bell = 'Disabled',
  disable_default_key_bindings = true,
  exit_behavior = 'Close',
  force_reverse_video_cursor = true,
  hide_mouse_cursor_when_typing = true,
  hide_tab_bar_if_only_one_tab = true,
  scrollback_lines = 10000,
  show_update_window = true,
  use_dead_keys = false,
  unicode_version = 15,
  window_close_confirmation = 'NeverPrompt',
  window_padding = { left = 0, right = 0, top = '0.6cell', bottom = 0 },
  wsl_domains = wsl_domains,
  keys = {
    { key = 'P', mods = 'CTRL|SHIFT', action = act.ActivateCommandPalette },
    { key = 'C', mods = 'CTRL|SHIFT', action = act.CopyTo 'ClipboardAndPrimarySelection' },
    { key = 'V', mods = 'CTRL|SHIFT', action = act.PasteFrom 'Clipboard' },
    { key = 'F', mods = 'CTRL|SHIFT', action = act.Search { CaseSensitiveString = '' } },
    { key = 'T', mods = 'CTRL|SHIFT', action = act.SpawnTab 'CurrentPaneDomain' },
    { key = 'N', mods = 'CTRL|SHIFT', action = act.SpawnWindow },
    { key = 'W', mods = 'CTRL|SHIFT', action = act.CloseCurrentTab { confirm = false } },
    { key = 'D', mods = 'CTRL|SHIFT', action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
    { key = '-', mods = 'CTRL', action = act.DecreaseFontSize },
    { key = '=', mods = 'CTRL', action = act.IncreaseFontSize },
    { key = '0', mods = 'CTRL', action = act.ResetFontSize },
    { key = 'F11', action = act.ToggleFullScreen },
    { key = 'Enter', mods = 'ALT', action = act.Nop },
    { key = 'U', mods = 'CTRL|SHIFT', action = act.SpawnCommandInNewTab { args = { 'wsl.exe', '--distribution', 'Ubuntu' } } },
    { key = 'A', mods = 'CTRL|SHIFT', action = act.SpawnCommandInNewTab { args = { 'wsl.exe', '--distribution', 'Arch' } } },
  },
}
