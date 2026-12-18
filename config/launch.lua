local wezterm = require('wezterm')
local platform = require('utils.platform')

local nf = wezterm.nerdfonts

---Return the first path in `candidates` that exists, or nil.
local function find_executable(candidates)
   for _, path in ipairs(candidates) do
      local f = io.open(path, 'r')
      if f then
         f:close()
         return path
      end
   end
end

local options = {
   default_prog = {},
   launch_menu = {},
}

if platform.is_win then
   options.default_prog = { 'powershell', '-NoLogo' }
   -- Pin Windows shells to the local domain; otherwise they spawn in the
   -- current pane's domain (e.g. a Linux mux server) and drop the connection.
   local LOCAL = { DomainName = 'local' }
   local domains = require('config.domains')
   for _, d in ipairs(domains.wsl_domains) do
      local name = d.name:gsub('^[Ww][Ss][Ll]:', '')
      table.insert(options.launch_menu, {
         label = nf.md_ubuntu .. '  ' .. name .. ' (WSL)',
         domain = { DomainName = d.name },
      })
   end
   for _, d in ipairs(domains.ssh_domains) do
      local icon = (d.multiplexing == 'WezTerm') and nf.dev_arduino or nf.fa_microchip
      table.insert(options.launch_menu, {
         label = icon .. '  ' .. d.name .. ' (' .. d.remote_address .. ')',
         domain = { DomainName = d.name },
      })
   end

   local shells = {
      { label = 'PowerShell Core', args = { 'pwsh', '-NoLogo' }, domain = LOCAL },
      { label = 'PowerShell Desktop', args = { 'powershell' }, domain = LOCAL },
      { label = 'Command Prompt', args = { 'cmd' }, domain = LOCAL },
      { label = 'Nushell', args = { 'nu' }, domain = LOCAL },
      { label = 'Msys2', args = { 'ucrt64.cmd' }, domain = LOCAL },
      {
         label = 'Git Bash',
         args = {
            find_executable({
               (os.getenv('USERPROFILE') or '') .. '\\scoop\\apps\\git\\current\\bin\\bash.exe',
               'C:\\Program Files\\Git\\bin\\bash.exe',
               'C:\\Program Files (x86)\\Git\\bin\\bash.exe',
            }) or 'bash.exe',
         },
         domain = LOCAL,
      },
   }

   for _, shell in ipairs(shells) do
      table.insert(options.launch_menu, shell)
   end
elseif platform.is_mac then
   local zsh =
      find_executable({ '/bin/zsh', '/usr/bin/zsh', '/usr/local/bin/zsh', '/opt/homebrew/bin/zsh' })
   options.default_prog = zsh and { zsh, '-l' } or { 'bash', '-l' }
   options.launch_menu = {
      { label = 'Bash', args = { 'bash', '-l' } },
      { label = 'Fish', args = { '/opt/homebrew/bin/fish', '-l' } },
      { label = 'Nushell', args = { '/opt/homebrew/bin/nu', '-l' } },
      { label = 'Zsh', args = { 'zsh', '-l' } },
   }
elseif platform.is_linux then
   options.default_prog = { 'fish', '-l' }
   options.launch_menu = {
      { label = 'Bash', args = { 'bash', '-l' } },
      { label = 'Fish', args = { 'fish', '-l' } },
      { label = 'Zsh', args = { 'zsh', '-l' } },
   }
end

return options
