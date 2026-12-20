# Obsidian Vault: one vault for me and my agents

The vault is `~/Vaults/MikePapaSierra` (Obsidian Sync, no git). It is my single personal knowledge
base and the long-term memory of my AI agents (OpenCode, Claude Code, GitHub Copilot). The full
overview lives in the vault's `README.md` (`<leader>oR`).

## 📁 Folder Structure

```text
~/Vaults/MikePapaSierra/
├── START.md            # Start page: "Now" tasks per area, GitHub issues, active projects, recent
├── README.md           # Structure, configuration, AI usage
├── AGENTS.md           # Agent instructions (CLAUDE.md only imports it)
├── KNOWLEDGE_POLICY.md # Classification, autonomy, authorship
├── 00-inbox/           # Quick capture (new notes from obsidian.nvim land here)
├── 10-private/         # home, car, kids, family, finance, health, admin, hobby, daily/, archive/
├── 20-professional/    # non-employer knowledge: knowledge/, reference/, learning/, certifications/
├── 30-projects/        # home-diy/, electronics/, 3d-printing/, it-cloud-ai/, ideas/
├── ai/                 # Agent memory: README.md (current state), journal/, decisions/
├── templates/          # TPL_* note templates
└── attachments/        # Images and files
```

Each area has an index note (`Private`, `Professional`, `Projects`) and a tasks note whose
`## Now` section is embedded on START.

## 🧠 How agents use it

- Agents work **autonomously**: they create, edit, move, and merge notes without asking.
- Every session is logged in `ai/journal/YYYY-MM-DD.md` (Done / Why / Open), durable decisions go
  to `ai/decisions/`, and `ai/README.md` keeps the current state and open threads.
- `classification` only controls what may **leave** the vault (web searches, commits, PRs):
  `internal` and `personal-private` never do. No employer content in this vault.

## ⚡ Obsidian.nvim commands (`<leader>o...`)

Core (from `obsidian.nvim`):
- `<leader>on` New note · `<leader>oo` Open note · `<leader>oq` Quick switch
- `<leader>os` Search notes · `<leader>of` Follow link · `<leader>ob` Backlinks
- `<leader>ot` / `oy` / `oT` Today / Yesterday / Tomorrow's daily note (`10-private/daily/`)
- `<leader>od` Daily notes list · `<leader>oO` Tags · `<leader>ow` Switch workspace
- `<leader>or` Rename · `<leader>ol` Links · `<leader>oe` Extract note
- `<leader>oc` Toggle checkbox

Vault hubs:
- `<leader>oS` START · `<leader>oR` README · `<leader>oi` Inbox
- `<leader>o1` Private · `<leader>o2` Professional · `<leader>o3` Projects

Agent memory:
- `<leader>oa` Current state (`ai/README.md`)
- `<leader>oj` Today's agent journal
- `<leader>oH` Decision log (`ai/decisions/INDEX.md`)
- `<leader>oP` `KNOWLEDGE_POLICY.md` · `<leader>oC` `AGENTS.md`

## 🤖 OpenCode agent (`<leader>A...`)

- `<leader>Aa` Ask OpenCode about the current buffer/selection
- `<leader>As` Select an OpenCode action

Useful in the vault: `/vault-update` (refresh START, GitHub issues, tasks, agent memory) and
`/review-knowledge`. These are separate from the `<leader>o` Obsidian group to avoid collisions.

## 📝 Daily workflow

1. Open START (`<leader>oS`): today's "Now" tasks, GitHub issues, active projects.
2. Capture in `00-inbox/` or today's daily note — organize later, or let `vault-keeper` sort it.
3. Check what agents did with `<leader>oa` / `<leader>oj`; their reasons are in `<leader>oH`.
