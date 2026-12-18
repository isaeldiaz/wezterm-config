# WezTerm configuration

A Windows-first setup with a tab drawer, SSH and WSL launchers, and keyboard-driven pane management. Tabs show the domain and a process or directory name.

## Install

Back up any existing WezTerm configuration first. With [WezTerm](https://wezterm.org/) and Git installed, run this in PowerShell or a Unix shell.

```sh
git clone https://github.com/isaeldiaz/wezterm-config.git ~/.config/wezterm
```

Install **AtkynsonMono Nerd Font** (Light) or change [config/fonts.lua](config/fonts.lua). A Nerd Font supplies the tab and status icons.

| System | Default shell | Other launcher entries |
| --- | --- | --- |
| Windows | Windows PowerShell | PowerShell Core (`pwsh`), Command Prompt, Nushell, MSYS2, Git Bash, configured WSL and SSH domains |
| macOS | Zsh, falling back to Bash | Bash, Fish and Nushell (Fish and Nushell use `/opt/homebrew/bin`) |
| Linux | Fish | Bash and Zsh |

Install the shells you use or edit [config/launch.lua](config/launch.lua) before starting WezTerm. On Windows, a hidden [PowerShell watcher](scripts/keyboard-layout-watcher.ps1) writes the active keyboard layout to `%TEMP%\wezterm-keyboard-layout.txt` for the status bar.

## Shortcuts

Default keyboard bindings are disabled. **Mod** means Alt on Windows and Linux, Command on macOS. For **Leader**, press **Mod+S**, release, then press the listed key. For example, Alt+S followed by N opens a tab on Windows.

| Direct keys | Action |
| --- | --- |
| F1 / F2 / F3 | Copy mode / command palette / launcher |
| F4 / F5 | Find a tab / workspace |
| F11 / F12 | Toggle fullscreen / open debug overlay |
| Mod+F / Mod+U | Search text / pick a URL to open |
| Mod+Left / Right | Send Home / End |
| Mod+Backspace | Send Ctrl+U to the shell |
| Ctrl+Shift+C / V | Copy / paste |
| Mod+H / J / K / L | Focus left / down / up / right |
| Ctrl+Mod+H / J / K / L | Resize two cells in that direction |
| Mod+B | Toggle solid background |

Release the left mouse button to copy a selection. Ctrl+click opens a link. Hold Shift to bypass application mouse reporting.

| After Leader | Action |
| --- | --- |
| N / C | New tab in the current domain / new window |
| W / X | Close tab / pane **without confirmation** |
| 1–9 / 0 | Select tab by position / last tab |
| Space / Shift+Space | Next / previous unparked tab |
| Shift+, / Shift+. | Move tab left / right |
| P / Shift+P | Park current tab / pick a tab to restore |
| Shift+X | Pick a parked tab to **close without confirmation** |
| `\` / `-` | Split right / below in the current domain |
| Z | Toggle pane zoom |
| Shift+1 / Shift+2 | Move a selected pane to a new window / tab |
| O / Shift+O | Rotate panes clockwise / counterclockwise |
| S | Swap a selected pane with the active pane |
| H / J / K / L | Enter resize mode, then use H/J/K/L for one-cell steps (1 s timeout) |
| F | Enter font mode, then K increases, J decreases, R resets (8 s timeout) |
| Shift+W / Shift+R | Create or switch workspace / rename current workspace |
| A | Attach or detach a non-local domain |
| `,` / `.` | Previous / next backdrop |
| `/` / Shift+`/` | Random backdrop / choose from a list |
| R | Reload configuration |

Escape or Q exits either resize mode. Rotate and swap work best on local panes. A remote mux server can undo the layout change.

### Tab drawer

Park a running tab to move it to the end of its window. The drawer stores a timestamp in the tab title. Number keys still reach parked tabs. The restore and discard pickers cover all windows in the current workspace, oldest first.

Each workspace holds up to 10 parked tabs. Ages turn red after three days. Nothing expires automatically. Change both limits in [utils/drawer.lua](utils/drawer.lua).

## Local domains

On Windows, create `config/domains_local.lua` with the entries you need. Replace the examples with your installed distribution and SSH host.

```lua
return {
   wsl_domains = {
      { name = 'WSL:Ubuntu', distribution = 'Ubuntu' },
   },
   ssh_domains = {
      {
         name = 'dev',
         remote_address = 'dev.example.com',
         username = 'alice',
         multiplexing = 'None',
      },
   },
}
```

F3 lists WSL first, then SSH, then local shells. Use `multiplexing = 'WezTerm'` for a WezTerm mux server. Optional `unix_domains` entries are registered separately. To override tab icons, create `events/tab-title-domains.lua` returning a table keyed by domain name, such as `return { dev = require('wezterm').nerdfonts.fa_microchip }`. Git ignores both local files.

## Customize and check

[wezterm.lua](wezterm.lua) initializes the backdrop and event handlers, then merges the settings in [config/](config/). The first definition of a duplicate option wins.

- Edit [bindings.lua](config/bindings.lua) for shortcuts and [general.lua](config/general.lua) for scrollback, links and bells.
- Edit [appearance.lua](config/appearance.lua) for WebGPU, padding and the cursor, and [custom.lua](colors/custom.lua) for colors.
- Add images to `backdrops/` and reload to refresh the list. An empty folder gives a solid background. Git ignores new images.
- Edit [events/](events/) for status segments, tab titles and startup behavior.

Changes reload automatically. Run `wezterm show-keys --lua` to inspect the loaded bindings. Check F12 for configuration errors.

Originally forked from [Kevin Silvester’s WezTerm configuration](https://github.com/KevinSilvester/wezterm-config). [MIT license](LICENSE).
