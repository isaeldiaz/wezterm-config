local wezterm = require('wezterm')
local platform = require('utils.platform')

-- local font_family = 'Maple Mono NF'
-- local font_family = 'JetBrainsMono Nerd Font'
-- local font_family = 'iMWritingMono Nerd Font'
local font_family = 'AtkynsonMono Nerd Font'
-- local font_family = 'CartographCF Nerd Font'

local font_size = platform.is_mac and 12 or 10

local font = platform.is_mac
      and wezterm.font_with_fallback({
         { family = font_family, weight = 'Light' },
         { family = 'Menlo' },
      })
   or wezterm.font({ family = font_family, weight = 'Light' })

return {
   font = font,
   font_size = font_size,

   --ref: https://wezfurlong.org/wezterm/config/lua/config/freetype_pcf_long_family_names.html#why-doesnt-wezterm-use-the-distro-freetype-or-match-its-configuration
   freetype_load_target = 'Normal', ---@type 'Normal'|'Light'|'Mono'|'HorizontalLcd'
   freetype_render_target = 'Normal', ---@type 'Normal'|'Light'|'Mono'|'HorizontalLcd'
}
