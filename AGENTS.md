# AGENTS.md — LeanMathSolver

## Goal

Build a sound, useful Mathlib library that makes verified calculation easier for humans and AI agents. Prefer small composable lemmas and robust tactic macros over ad hoc proofs.

## Build and verify

```sh
lake update                 # only when dependencies/toolchain need refreshing
lake exe cache get          # download Mathlib precompiled caches
lake build                  # verify the library
lake env lean Tests/Basic.lean
```

On Windows, run the same commands from the repository root. Do not report success unless the relevant `lake build` or `lake env lean ...` command has actually completed successfully.

## Lean rules

- No `sorry`, `admit`, `axiom`, `unsafe`, or `native_decide` in library proofs.
- Do not weaken or rewrite an existing check just to make it pass. Fix the proof or expose exactly which requirement changed.
- Do not invent Mathlib lemma names. Check with `#check`, `#print`, `exact?`, `apply?`, `simp?`, or `aesop?`.
- Prefer `solve_math`, `norm_num`, `simp`, `simp_all`, `aesop`, `omega`, `linarith`, `nlinarith`, `ring`, `ring_nf`, `field_simp`, `norm_cast`, `positivity`, `fun_prop`, `continuity`, `measurability`, `exact?`, and `apply?` as appropriate.
- Use `calc` for readable multi-step calculations.
- Add `@[mathSimp]` only for safe, general rewrites; avoid loops and expensive rewrites.
- Keep `solve_math` branches closing-goal oriented. Do not add a branch that succeeds without solving unless it is followed by `done`, `simp_all`, or another closing tactic.
- Mark APIs with docstrings. Keep namespace `LeanMathSolver`.
- Match existing style and keep changes scoped.

## Failed proofs

1. Inspect the exact goal with `trace_state`.
2. `#check` candidate lemmas and `#print` definitions.
3. Try `exact?`, `apply?`, `simp?`, `simp_all`, `norm_num`, `ring`, `linarith`, `nlinarith`, `omega`, or `aesop`.
4. Break hard goals into intermediate `have` or `calc` steps.
5. If an approach has failed twice, change tactic, search strategy, or assumptions rather than retrying identically.
6. If blocked, report what was tried, the remaining goal, and what is needed.

## Hard lines

- Preserve Lean's soundness: never hide failures, fake tests, edit logs, or claim verification without running it.
- Do not delete or overwrite unrelated user work.
- Do not commit secrets, tokens, keys, or private data.
- Keep generated caches (`.lake`, `build`, `.cache`) out of git.
- Do not push unless the user asked for publication; when asked, create a public GitHub repo or push to the requested remote.
