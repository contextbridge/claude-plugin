# Contributing

This repo is the **catalog**, not the source of any plugin. Each plugin lives in its own product repo and is referenced here via a cross-repo `github` source. Updates to plugin manifests (`.claude-plugin/plugin.json`) and hook configs (`hooks/hooks.json`) happen in the product repo, not here.

## What lives here

- `.claude-plugin/marketplace.json` — the catalog. One entry per published plugin. Each `source` points at the product repo and subdirectory where the plugin's manifest and hooks actually live.
- `.github/workflows/validate.yml` — runs `claude plugin validate .` on every change to keep the catalog itself well-formed.

## Adding or updating a plugin

1. Implement (or update) the plugin in its product repo. For PlanBridge, that's [`contextbridge/planbridge`](https://github.com/contextbridge/planbridge) under `harnessIntegrations/claude/`.
2. Open a PR in the product repo for the manifest / hook changes.
3. If this catalog needs a new entry — or an existing `source` needs to change — open a PR here pointing at the product repo via the nested cross-repo `github` source:

   ```json
   {
     "name": "<plugin-name>",
     "source": {
       "source": "github",
       "repo": "<owner>/<product-repo>",
       "path": "<subdir>"
     },
     "description": "..."
   }
   ```

   Confirm the shape locally with `claude plugin validate .` before committing — the validator is the authoritative spec.

## What does *not* live here

- Plugin source files (`plugin.json`, `hooks/hooks.json`). Those live in the product repo.
- Plugin release tags. Releases happen in the product repo (e.g., `contextbridge/planbridge` via release-please).
