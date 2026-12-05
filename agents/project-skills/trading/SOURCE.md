# Source

These skills are copied from
[tradermonty/claude-trading-skills](https://github.com/tradermonty/claude-trading-skills)
(MIT, see `LICENSE`).

- Commit: `163ceb48968c71a701dd9cc77d827258d9b5b348` (2026-11-08)
- Copied: 2026-11-10
- Files are unmodified.
- `tests/` directories are left out, the same as the upstream `.skill` packages.

## Not installed, with reason

- `canslim-screener`: scrapes finviz.com with a browser User-Agent.
- `data-quality-checker`: checks blog articles, not trades.
- `exposure-coach`: needs output from breadth skills that are not in this bundle.

## Runtime notes

- Nine skills read `FMP_API_KEY` and send it only to financialmodelingprep.com.
- Four skills need `pandas-market-calendars==5.2.2`.
- `SKILL.md` files call scripts as `skills/<name>/scripts/...`.
  In a project the path is `.claude/skills/<name>/scripts/...`.
