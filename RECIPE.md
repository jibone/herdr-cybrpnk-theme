# Cybrpnk

A carbon-and-bone Herdr layout: a 268 px sidebar of spaces and agents on the left, a tabbed terminal in the middle over a thin status strip, and, when opened, a 300 px Files/Changes panel and a 420 px Jot board to its right. The sidebar is the show: in card mode each space is a stamped plate with one braille oscilloscope trace per agent session, and each agent is a portrait card. Everything is flat, squared to 2 px, and colored from a Base24 palette of verdigris, amber and rust.

![Cybrpnk](preview.png)

## What you see

Left to right.

**Sidebar**, 268 px, `chrome` `#0e0b05`, no title bar, not resizable (44 px minimum, 480 maximum).

- **Brand strip**, 46 px, the shipped `workspace-chrome` mod; the window drags by it. On macOS the traffic lights sit in it at 12,16.
- **SPACES**, header 31 px: "SPACES" in 11.5 px `dim` `#656b5b` at 16 px from the left, a 26 px `+` at the right that makes a new space.
- **AGENTS**, header 41 px: "AGENTS" in 11.5 px `dim`, a 14 px sort icon at the right that opens the sort popup.
- The two lists share the height equally, each at least 90 px.
- **Footer**, 69 px, `workspace-chrome` with its `footer` prop.
- A 1 px divider in `border` `#2c2317` separates the sidebar from the work area.

**SPACES** rows are 30 px (28 px when the space sits under a repo), 8 px side padding, name at 13 px in `foreground` `#e7d5b9`, active row on `selected` `#2c2317`, hover on `hover` `#251d12`, 2 px corners. Before the name, an 18 px rounded avatar holding the name's first letter (or whole leading emoji) on one of six colors: ansi6 `#22a99a`, ansi3 `#e3814f`, ansi4 `#5b8def`, ansi5 `#8b7cf6`, ansi2 `#3fae6a`, ansi1 `#d9649a`. After the name, only when unusual, the repo and branch in 11.5 px `dim` (`herdr · spike`), with `↑2` in ansi2 and `↓1` in ansi1. `master`, `main` and branches the space is named after are dropped. A worktree space nests under its checkout as a branch glyph and a `├─`/`└─` line, indented 22 px. Under the name, one 13 px icon per agent harness in the space, indented 27 px (44 px for a worktree), wrapping; an icon fades to 0.4 while all of that harness's agents are idle. When there is more than one machine, a 26 px header per machine (`This computer` or its name, a 13 px monitor or server glyph, a 6 px connected dot, a `+` to make a space there, a fold chevron) and spaces follow under theirs.

**Card mode** (on by default) replaces the plain rows. A space becomes a plate: `surface` `#1e170d`, 1 px border in `accent` `#4fc292` when active, else `blocked` `#f37565` if something in it is blocked, else `done` `#e0a05f` if something finished, else `border`; a 2 px accent bar down the left edge of the active one; name in 11.5 px semibold uppercase stencil, dimmed unless active; the same git tail; then one row per agent session: its 13 px harness icon and a three-line braille trace in JetBrains Mono 9 px on an 11 px line, colored `working` `#4fc292`, `blocked` `#f37565`, `done` `#e0a05f` or `idle` `#656b5b`.

**Agent cards**, 4 px padding around a 64 px portrait tile, `surface` background, 1 px `border` (accent while focused), 10 px gap, 6 px below each. Title row: `Claude · herdr` (harness · space) in 13 px, the machine's name if the agent runs elsewhere, elapsed time in 11 px `dim` (or a pin on hover), then the status. Under it, a 12 px `dim` line with the agent's live title and a fold chevron when it has sub-agents. Sub-agents are 26 px tree rows at 39 px left padding with `├`/`└` elbows in `input` `#656b5b`. Without a portrait the tile is 32 px with the program's icon or initial, and the card is 10/9 px padding.

**Work area**, `canvas` `#090703`, 8 px padding and 8 px gap.

- **Tabs**, 42 px, the `tabs-jot` mod; window drags by it.
- **Main pane**, the rest: `background` `#130e07` with a 1 px `input` border, 2 px `accent` focus line, 2 px corners, 6 px gap between panes, and a 30 px `herdr-nvim-header` header that replaces the shipped pane header. Terminal padding is `[14, 12]`.
- **Files/Changes panel**, 300 px (280–900), hidden at first: `herdr-nvim` standing in for Files and `gitview` for Changes, in one stack showing Files.
- **Jot**, 420 px (260–900), hidden at first: the `jot` mod.
- **Status strip**, 28 px: `workspace-status` across it, and `usage-limits` at weight 2.2, at least 130 px.

**Theme** `cybrpnk`: background `#130e07`, foreground `#e7d5b9`, canvas `#090703`, chrome `#0e0b05`, surface and popover `#1e170d`, raised and selected `#2c2317`, hover `#251d12`, border `#2c2317`, muted `#a89a84`, dim and idle `#656b5b`, accent and working `#4fc292`, solid `#329975`, amber `done` `#e0a05f`, rust `blocked` `#f37565`, cursor `#ffe0a2`, and 16 ANSI colors: `#130e07 #c25247 #648863 #e0a05f #329975 #958394 #3a7f84 #e7d5b9 #656b5b #f37565 #7fad75 #f2c27e #4fc292 #b7a4b7 #5aa5aa #ffe0a2`. Plates, rows and cards have 2 px corners; small controls such as the fold chevrons go up to 4 px. No glow, no neon.

## How it behaves

Every agent status, in both lists:

| Status | Trace in a space plate | Agent card |
| --- | --- | --- |
| `working` | steady sine wave, 20 frames at 60 ms, verdigris | 12 px spinner turning once per 900 ms |
| `blocked` | erratic wave, 24 frames at 45 ms, rust | `Needs you` pill, rust text on rust at 15% alpha |
| `done` | erratic wave, 24 frames at 45 ms, amber | 7 px amber dot |
| `idle` | one flat line, dim | 7 px dim ring |

A space's plate border and its trace color follow the most urgent thing in it: blocked beats done, done beats working. Several sessions in one space get one trace each, however many share a harness. Traces are animated text (`.frames()`), not a timer: the renderer never runs for them.

**What moves.** The working and attention traces; the working spinner; nothing else.

**Clicks and hovers.**

- A space row: click selects it, right-click opens the shipped `menu` popup for that space, drag moves it in the order with a 2 px accent line at the drop point (rows dim while dragged; a drop never crosses machines). In card mode the whole plate is the target; in the rail it is a number and status dot.
- A space's `+`: new space. A machine header: fold or unfold it. Its `+`: new space on that machine.
- An agent card or row: click focuses its pane. Hovering a card reveals a pin that pins it to the top. A fold chevron collapses its sub-agents; clicking the portrait tile does the same. A group header (`Needs you`, `Done`, `Working`, `Idle` in priority order, or a space's name in grouped order) folds that group; folded, it shows the count and the most urgent status.
- Clicking the agents list's sort icon opens a 200 × 140 popup to choose Priority or Grouped by space.
- An agent sub-row without its own pane peeks the terminal instead of focusing it.

**Keys.** `cmd-ctrl-g` runs `cybrpnk-agents.toggle-fun`, which switches card mode off and on. The choice is kept in localStorage `fun-mode`; without it, card mode is on.

**Wide and narrow.** The sidebar is a rail whenever it is narrower than 160 px: the lists drop to 32 px cells, a space shows its number and a status dot, an agent shows its number and status mark (`!` when blocked), and machine headers become centered icons. The `»` at the foot of the agents rail folds it (44 px, 76 px on macOS, room for the traffic lights); `ctrl-shift-b` folds it from the keyboard. Folding restores the last width.

**Space order.** Worktree spaces are moved under their main checkout, and the list keeps that order by writing `space.move`; newly made spaces are held back briefly so they appear in place instead of jumping. The active space scrolls into view when it changes.

## Built from

```
root (row, title "Cybrpnk", theme "cybrpnk", background canvas, divider 1/border,
      titlebar none, traffic_lights 12,16, terminal_padding 14,12)
├── sidebar (column, 268 px, min 44, max 480, background chrome, resizable false)
│   ├── brand (block workspace-chrome, 46 px, window_drag)
│   ├── sidebar-lists (column)
│   │   ├── spaces (block cybrpnk-spaces, weight 1, min 90)
│   │   └── agents (block cybrpnk-agents, weight 1, min 90)
│   └── sidebar-footer (block workspace-chrome props footer, 69 px)
└── work (column, resizable false)
    ├── tabs (block tabs-jot, 42 px, window_drag)
    ├── work-body (row, padding 8, gap 8)
    │   ├── main (block tab active; pane header herdr-nvim-header replaces pane,
    │   │          reveal always, 30 px top; background background, border 1/input,
    │   │          focus 2/accent, radius 2, gap 6, lone true)
    │   ├── panel (column, 300 px, min 280, max 900, hidden)
    │   │   └── panel-body (stack, active files)
    │   │       ├── files (block herdr-nvim, props replaces files and
    │   │       │          panel_width_was 368, panel_width 300)
    │   │       └── changes (block gitview, props replaces changes)
    │   └── jot (block jot, 420 px, min 260, max 900, hidden)
    └── status-row (row, 28 px, resizable false)
        ├── status (block workspace-status, weight 1)
        └── usage-limits (block usage-limits, weight 2.2, min 130)
floating: herdr-nvim-sync (herdr-nvim props role sync, edge bottom, align end)
```

- `layouts/cybrpnk.json` is the window tree; `themes/cybrpnk.json` the colors. The layout has no `preview` field.
- `mods/cybrpnk-spaces/main.js`: the spaces list. Read from `herdr`: `spaces`, `machines`, `panes`, `agents`, `run`, `openOverlay`, `exec`, `hc`, `theme`, `shared`, `setShared`, `watchFolder`, `window`, `layout`. Commands: `space.select`, `space.move`, `space.new`, `app.settings {section: "machines"}`, `layout.resize {id: "sidebar", px}`; popup `menu` at 200 × 260 with `props {tab: "space", target: {id}}`. Programs: `git rev-parse --path-format=absolute --show-toplevel`, `git rev-parse --path-format=absolute --git-common-dir`, `git symbolic-ref -q HEAD`, `git rev-list --left-right --count HEAD...@{upstream}` (two at a time per place, `AT_ONCE` 6 places at once), `hc machine ls --json`, and `hc machine rm` / `hc machine add [--via <target> | <target>] --name <n> [--session] [--temp]` for repairing a rebuilt machine. Local repos are watched with `watchFolder`; changes made elsewhere are re-read every 60 s while the window is in front. Shared keys: `space.colors`, `agents.fun`; localStorage `machines.folded`, `machines.reconnecting`.
- `mods/cybrpnk-agents/main.js`: the agents list. Read from `herdr`: `agents`, `terminals`, `panes`, `focused`, `spaces`, `run`, `theme`, `shared`, `setShared`, `setAgentOrder`, `openOverlay`, `closeOverlay`, `props`, `window`, `layout`, `nextCommand`. Commands: `pane.focus {pane}`, `terminal.peek {terminal}`, `terminal.pin {terminal, pinned}`, `layout.resize`; popup of its own at 200 × 140 with `props {sortMenu: true}`, and `closeOverlay` to close it. Subscribes to the command `toggle-fun`. Shared keys: `agents.fun`, `agents.sort`, `sidebar.width`, `sidebar.collapsed`; localStorage `fun-mode`, `changed`, `pins`.
- Portraits: `mods/cybrpnk-agents/portraits/<key>.png` at 256 px for `claude`, `codex`, `opencode`, `copilot`, `gemini`, `pi`, `omp`, drawn in a 64 px tile. Full-size originals in `art/portraits/`, which is not synced into the app.
- `preview.png`: 2560 × 1344, the screenshot the listing shows.
- `keys.json`: `{"layout:cybrpnk": {"cmd-ctrl-g": "cybrpnk-agents.toggle-fun"}}`. Merged by hand; sync does not copy it.
- Mods this layout uses that are not in this repo: shipped `workspace-chrome` (brand strip, machine glyphs, chevrons, plus, spinner, pin, check, clock, layers), `workspace-status`, `menu`, `pane`, `files`, `changes`, `machine-add`; and `jot`, `tabs-jot` (herdr-jot), `usage-limits` (herdr-limits), `herdr-nvim`, `herdr-nvim-header`, `gitview`.

## Watch out

- The traces depend on `JetBrains Mono` at 9 px on an 11 px line: a braille cell is 2 dots wide and 4 tall, and the whole plot is laid out on that pitch. A fallback font shifts it and the wave breaks up. The plot is 3 rows of 90 columns, wider than any card, and the card clips it.
- A space's row is a card only in card mode. Card mode is on unless localStorage `fun-mode` is `"false"`, so a fresh build must default it on and keep `cmd-ctrl-g` wired, or the layout looks like a plain list.
- Worktree nesting costs a `space.move` per row that is out of order. Writes that lose a sync conflict are retried, but only once the machines involved report their layout ready.
- The first render of a fresh space waits up to 1.5 s for its git before it shows, so it does not jump in the list. A machine that is away (`hc`) keeps its last git reading rather than showing an error.
- Panel and Jot are `hidden: true`: Files and Changes exist but are not on screen until opened. Only the shipped sidebar toggle and the mod's `»` fold the sidebar; the boundary is not draggable (`resizable: false`).
- Without the outside mods (`jot`, `tabs-jot`, `usage-limits`, `herdr-nvim`, `herdr-nvim-header`, `gitview`) the corresponding blocks draw nothing and `layout.error` reports them. `usage-limits` and `herdr-nvim` are what make the status strip and the pane header read as designed.
- A harness without a portrait (anything new) falls back to a 32 px icon tile, so its card is shorter than its neighbours'.
- The layout has no `preview` key, so Settings shows a plain frame for Cybrpnk.
- The theme is named `cybrpnk` so Settings offers it only with this layout.

## Done when

- `herdr-app check` is clean for `mods/cybrpnk-spaces` and `mods/cybrpnk-agents`, and switching to the layout writes no `layout.error`, `keys.error` or `programs.error`.
- `herdr-app do layout.switch '{"name":"cybrpnk"}'` fills the window: 268 px sidebar with SPACES and AGENTS, a 42 px tab strip, a terminal with a 30 px header, and a 28 px status strip.
- With two agents in one space, card mode shows one plate with two traces; an idle agent's trace is a flat dim line, a working agent's is a moving verdigris wave, and a blocked or newly done one is an erratic rust or amber wave.
- `cmd-ctrl-g` turns card mode off (rows with harness icons under the name) and on again (plates and portraits), and survives a restart.
- Folding the sidebar to under 160 px turns both lists into the 32 px rail — numbers and status dots for spaces, numbers and `!` for agents — and `»` or `ctrl-shift-b` restores the last width.
- In a git repo, the space shows its branch and `↑`/`↓` counts; a worktree space appears under its checkout with an elbow.
- Clicking an agent card focuses its pane; hovering it reveals a pin; a blocked agent shows the `Needs you` pill; each of the seven portrait harnesses shows its portrait, not an initial.
- Right-clicking a space opens the space menu, and dragging a space reorders it with an accent drop line.
