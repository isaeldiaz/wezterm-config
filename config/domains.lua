local platform = require('utils.platform')

local options = {
   -- ref: https://wezfurlong.org/wezterm/config/lua/SshDomain.html
   ssh_domains = {},

   -- ref: https://wezfurlong.org/wezterm/multiplexing.html#unix-domains
   unix_domains = {},

   -- ref: https://wezfurlong.org/wezterm/config/lua/WslDomain.html
   wsl_domains = {},
}

if platform.is_win then
   local path = require('wezterm').config_dir .. '/config/domains_local.lua'
   local file = io.open(path, 'r')
   if file then
      file:close()
      local overrides = require('config.domains_local')
      for key in pairs(options) do
         options[key] = overrides[key] or {}
      end
   end
end

return options
