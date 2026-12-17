<!-- coalesce:agent-pointer:start (written once by Coalesce Desktop; edit freely, or replace this block with a coalesce:agent-guide:off comment to opt out) -->
# Coalesce Transform workspace

Before running `coa` or authoring nodes, read `~/.coalesce/desktop/AGENTS.md` (Coalesce Desktop
keeps it current). If it is absent, ask the user to open Coalesce Desktop once.
<!-- coalesce:agent-pointer:end -->

## Coalesce Platform Skills

The Coalesce Platform Skills are installed in this repo at `.claude/skills/coalesce-*`.
Load **`coalesce-pipelines` first** — it covers the repo layout, the format and node-type
rules, the validate → dry-run → create → run loop, and routes to the rest. Its
`reference/` subdirectory (coa CLI, V2 SQL format, V1 YAML nodes, workspace YAML,
per-platform notes) is read on demand.

Workflow skills:

- `coalesce-sql-transformation` — edit the SQL inside existing V2 `.sql` nodes
  (expressions, joins, filters, CTEs, column annotations, `ref()`).
- `coalesce-pipeline-structure` — create, delete, rename, or rewire nodes, subgraphs,
  and jobs (DAG topology, not SQL bodies).
- `coalesce-cloud-api` — `coa init`, `coa doctor`, `coa install`, profiles/credentials
  in `~/.coa/config`.
- `coalesce-git-publication` — branch, commit, and push validated work so it can reach
  the Coalesce cloud.
- `coalesce-deploy` — Environments, `coa plan` / `coa deploy` / `coa refresh`, reading
  run results. Every mutating step is ask-first.
- `coalesce-review-risk` — read-only review of a change for correctness, impact, and
  downstream blast radius.
- `coalesce-transform-mcp-install` — register the hosted Transform MCP server in an MCP
  client.

Task recipes:

- `coalesce-create-stage-node` — scaffold a Stage that maps a Source 1:1.
- `coalesce-add-column` — add a column to an existing V2 `.sql` or V1 `.yml` node.
- `coalesce-rename-node-cascade` — rename a node and cascade it through every `ref()`,
  job selector, and subgraph selector.
- `coalesce-create-job` — write a job with the correct selector-string schema.
- `coalesce-install-package` — add a Marketplace package (`packages/<alias>.yml`,
  `coa install`).
- `coalesce-create-app` — build a workspace app under `apps/<id>/`.
- `coalesce-quality-test-authoring` — decide which data tests an asset needs and write
  them in the project's existing test format.

Two rules that always apply:

1. `coa create` / `coa run` execute SQL directly against the warehouse — that is local
   development, NOT deploy. Work reaches the cloud only via git push, then plan/deploy.
2. Ask before editing shared config (`data.yml`, `locations.yml`, `workspace.yml`,
   `environments/`, `jobs/`, `macros/`, `packages/`, `nodeTypes/`) — an edit there can
   silently break unrelated nodes.

The skills are a copy of `/Users/Jacob.Rankin/helpful-toolsets/coalesce-platform-skills`;
re-run that repo's `./install.sh "$(pwd)/.claude/skills"` from this directory to refresh
them.
