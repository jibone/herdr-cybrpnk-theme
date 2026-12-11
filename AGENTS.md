# herdr-cybrpnk-theme

A Herdr app layout, `cybrpnk`, laid out like the Herdr app home (`~/.config/herdr-app`) so it can be shared at herdr.dev/layouts.

Read `~/.config/herdr-app/AGENTS.md` before changing anything: it is the reference for layouts, themes, mods and commands, and is rewritten to match the installed version. `gpui-kit.d.ts` and `herdr.d.ts` beside it are the truth for mod code.

## Files

- `layouts/cybrpnk.json`: the window tree and its look.
- `themes/cybrpnk.json`: terminal and panel colors; named like the layout, so Settings offers it only there.
- `mods/cybrpnk-spaces/`: the spaces list. In card mode each space is a plate with one braille oscilloscope trace per agent session: flat when idle, a steady wave when working, erratic when blocked or done. The traces are text animated with `.frames()`, so no timer redraws them.
- `mods/cybrpnk-agents/`: the agents list, with a portrait per harness in `portraits/<key>.png` (256 px; keys `claude`, `codex`, `opencode`, `copilot`, `gemini`, `pi`, `omp`).
- `art/portraits/`: full-size portrait originals. Not synced to the app.
- `keys.json`: keys the layout expects (`cmd-ctrl-g` toggles card mode). Merge by hand; sync does not copy it.
- The layout also uses mods that are not in this repo: `jot` and `tabs-jot` (herdr-jot), `usage-limits` (herdr-limits), `herdr-nvim`, `herdr-nvim-header`, `gitview`, and Herdr's own `workspace-chrome` and `workspace-status`.
- `RECIPE.md`: the brief another agent builds the layout from. Keep it in step with the real files.
- `preview.png`: screenshot for the listing (`herdr-app shot preview.png` while the layout shows).

## Working on it

Edit here, then run `scripts/sync.sh`: it copies `layouts/`, `themes/` and `mods/` into the app home, runs `herdr-app check` on each mod and prints any `*.error` file. The app redraws within a second.

- Show it: `herdr-app do layout.switch '{"name":"cybrpnk"}'` (`ctrl-shift-l` cycles back).
- Never edit Herdr's shipped layouts or mods; `mod.clone` one into this repo's `mods/` under a new name instead.
- Edit the repo copy, not the one in the app home: sync overwrites it. Settings clicks on a personal layout can write into the home copy, so diff before syncing if the look was changed from the app.

## Look

Colors follow OldJobobo's C B R P N K D Omarchy theme (MIT): https://github.com/OldJobobo/omarchy-c-b-r-p-n-k-d-theme. Stay on its Base24 palette: carbon `#130e07`, bone `#e7d5b9`, verdigris `#329975` / `#4fc292`, amber `#e0a05f`, rust `#c25247` / `#f37565`, olive `#648863`. Brutalist, analog-industrial, 2 px corners; no neon, no anime.

## Generating images

Images come from a Codex agent in a pane to the right of the one you are in. Write a brief file, then start it with `herdr-app do pane.split --direction right --pane <your pane> --argv '["codex","-C","<repo>","--approve-for-me","Read <brief> and do exactly what it says."]'` and `hc wait <terminal>`. Do not `hc send` a command to a shell pane: it wraps the text in `<hc>` tags, which the shell cannot parse.
