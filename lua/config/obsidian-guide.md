# Obsidian Vault: Human/Agent Knowledge Split

The vault is `~/Vaults/MikePapaSierra` (Obsidian Sync, no git). It is both a
personal knowledge base and the persistent long-term memory for AI agents
(OpenCode), split cleanly into human-authored and agent-authored content.

## 📁 Folder Structure

```text
~/Vaults/MikePapaSierra/
├── CLAUDE.md               # Agent context — read this first
├── KNOWLEDGE_POLICY.md     # Confidentiality, authorship, review rules
├── 00-daily/               # Daily notes (YYYY-MM-DD.md)
├── 01-private/             # Family, finance, home — never read by knowledge agents
├── 02-professional/        # Career knowledge (kb/, reference/, projects/...)
├── 03-hobby/               # DIY, electronics, homelab, aviation-atc, lego...
├── inbox/                  # Default capture point
│   └── ai-drafts/          #   AGENT MEMORY — the only place agents write besides public/
│       └── decision-history/  # Durable decisions/preferences, pending human review
├── public/                 # Human-reviewed, vendor-neutral knowledge agents may cite broadly
├── archive/                # Retired / legacy notes
└── templates/              # TPL_* note templates
```

## 🧠 The human/agent split

- **Human side**: everything you write directly — `00-daily/`, `01-private/`,
  the reviewed parts of `02-professional/` and `03-hobby/`, and anything with
  `authorship: human`. Agents never write here directly.
- **Agent side**: `inbox/ai-drafts/**`, always `authorship: ai-draft`. This is
  where OpenCode's knowledge-curator drops durable facts, decisions, and
  preferences it picks up during work — unreviewed, clearly marked, and
  never presented as accepted.
- **Promotion**: only a human can move/edit a draft into `02-professional/`,
  `reference/`, or `public/` and change `authorship` to
  `human-reviewed-ai-assisted`. See `KNOWLEDGE_POLICY.md` for the full rules.
- **Retrieval scope**: only `public/**` with `classification: public` is used
  for broad agent retrieval. A note without `classification` is treated as
  `personal-private` (fail closed).

Frontmatter on every note: `title`, `type`, `tags`, `date`, `classification`,
`authorship`, `ai_assistance`.

## ⚡ Obsidian.nvim commands (`<leader>o...`)

Core (from `obsidian.nvim`):
- `<leader>on` New note · `<leader>oo` Open note · `<leader>oq` Quick switch
- `<leader>os` Search notes · `<leader>of` Follow link · `<leader>ob` Backlinks
- `<leader>ot` / `oy` / `oT` Today / Yesterday / Tomorrow's daily note
- `<leader>od` Daily notes list · `<leader>oO` Tags · `<leader>ow` Switch workspace
- `<leader>or` Rename · `<leader>ol` Links · `<leader>oe` Extract note
- `<leader>oc` Toggle checkbox

Vault navigation (hardcoded `:edit` shortcuts):
- `<leader>oi` Inbox · `<leader>oD` Main Dashboard
- `<leader>op` Professional Dashboard · `<leader>oh` Hobby Dashboard

Human/agent split (see above):
- `<leader>oa` Open the AI drafts inbox (`inbox/ai-drafts/`) — your review queue
- `<leader>oH` Open the AI decision-history index
- `<leader>oP` Open `KNOWLEDGE_POLICY.md`
- `<leader>oC` Open `CLAUDE.md` (agent context)
- `<leader>oV` Open `public/README.md`

## 🤖 OpenCode agent (`<leader>A...`)

- `<leader>Aa` Ask OpenCode about the current buffer/selection
- `<leader>As` Select an OpenCode action

These are separate from the `<leader>o` Obsidian group to avoid collisions.

## 📝 Daily workflow

1. Capture first in `inbox/` or a daily note — organize later.
2. When OpenCode does substantive work that produces durable knowledge, it
   drafts a note in `inbox/ai-drafts/` (and a decision record in
   `inbox/ai-drafts/decision-history/` for confirmed decisions/preferences).
3. During your review pass, open `<leader>oa` / `<leader>oH`, read the drafts,
   and either promote them (move + re-author as human-reviewed) or discard.
