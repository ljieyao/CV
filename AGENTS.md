# CV

**Default branch:** `main` — keep the main checkout here; fetch before branching. Follow global **Worktree & Branch Discipline**: isolated managed worktrees for new write tasks, approval before cleanup, no push without approval.

## Render

`rendercv` (v2.x) via `uv tool install 'rendercv[full]>=2.7,<3'` → `~/.local/bin/rendercv`. The Makefile resolves it from PATH or that fallback.

```bash
make cv                                  # JY_Liu_CV.yaml -> JY_Liu_CV.pdf (committed)
make new-variant VARIANT=acme-backend    # clone base -> variants/acme-backend.yaml
make cv VARIANT=acme-backend             # -> out/acme-backend.pdf
make clean
```

## Content conventions

**Ordering:** `sections.experience` is sorted by **end date descending**, with `present` ranking above every date (tiebreak: start date descending). Not by start date — three roles are concurrent (Vailley, Shift Markets, InnoLab) and start-date sorting puts an ended role above an active one and scatters the `present` roles across the list.

**Concurrency:** the three current roles are deliberate; `Shift Markets` carries `(Consulting)` in its position title so the overlap reads as intent, not a stale CV.

## Per-JD tailoring

Base `JY_Liu_CV.yaml` is the single source of truth. Do **not** use branches per JD — `sections.experience` is a YAML list, so every variant reorders it and every base edit conflicts across all of them.

Instead: copy to `variants/<target>.yaml` (gitignored), edit there, render to `out/` (gitignored). Record what was sent by tagging the base commit (`git tag cv-<target>-YYYY-MM`), not by keeping a branch.

**`variants/` and `out/` must never be committed.** This repo is public and their filenames name the companies being applied to. If the base changes materially, re-copy the base into each live variant.
