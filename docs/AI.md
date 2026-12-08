# For AI agents

## Operating contract

You are helping produce Lean 4 + Mathlib proofs. The deliverable is a repository change whose Lean checks, not plausible-looking mathematics. Never claim `lake build`, `lake env lean`, `lake test`, or a proof checker passed unless you ran it and inspected the result.

## Safe editing

- Read `AGENTS.md`, `LeanMathSolver.lean`, `LeanMathSolver/Tactics.lean`, `LeanMathSolver/Calculation.lean`, and nearby examples before editing.
- Keep changes scoped. Do not rewrite unrelated proofs, tests, docs, caches, logs, or generated files.
- Do not use `sorry`, `admit`, new `axiom`s, `native_decide`, or `unsafe` shortcuts.
- Do not invent Lean or Mathlib names. Confirm with `#check`, `#print`, `exact?`, `apply?`, `simp?`, `aesop?`, or source search.
- Preserve hypotheses. Do not strengthen a theorem by silently adding false assumptions; do not weaken it just to make a proof easier unless requested.
- Preserve tests. If a test looks wrong, explain and verify why; do not simply delete it or change its expected value.
- No secrets in source, commits, issues, or logs.

## Proof construction

Start with:

```lean
example ... := by
  solve_math
```

If `solve_math` fails, capture the current goal:

```lean
example ... := by
  trace_state
  -- Lean prints the remaining goal; replace this comment with checked tactics.
```

(For final output, replace the comment with a real proof.) Try:

```lean
simp_all [mathSimp]
norm_num
norm_cast
omega
linarith
nlinarith [sq_nonneg (x - y)]
ring
ring_nf
field_simp [hx]
positivity
aesop
exact?
apply?
simp?
simp_all?
```

### Searching Mathlib

```lean
#check Nat.add_comm
#check add_comm
#check Finset.sum_range_id
#print Finset.sum_range_id

example : True := by
  have h : 1 + 1 = 2 := by exact?
  trivial
```

### Breaking a goal down

```lean
have h₁ : ... := ...
have h₂ : ... := ...
calc
  lhs = middle := h₁
  _   = rhs    := h₂
```

Use `rcases`, `obtain`, `by_cases`, `by_contra`, `induction`, `ext`, `funext`, `fin_cases`, and `interval_cases` when the proof shape calls for them.

### Field and inequality hygiene

- `field_simp` needs nonzero side conditions. Provide `hx : x ≠ 0`, `hx : x ≠ 0 ∧ y ≠ 0`, `ne_of_gt hx`, or a local `have`.
- `nlinarith` needs useful nonnegative witnesses, e.g. `sq_nonneg (x - y)`, `sq_nonneg (x + y)`, or bounds from hypotheses.
- `omega` is for linear natural-number / integer arithmetic, not real nonlinear algebra.
- `norm_num` checks concrete arithmetic; `ring` checks symbolic ring identities; `linarith` / `nlinarith` check ordered-ring consequences.
- `simp` can close goals, rewrite hypotheses with `simp at h`, or simplify everywhere with `simp_all`.

## Verification checklist

```sh
lake exe cache get
lake build
lake env lean Tests/Basic.lean
```

Before finalizing:

- [ ] No `sorry`, `admit`, `axiom`, `native_decide`, or fake test data.
- [ ] No unrelated files changed.
- [ ] New lemmas have docstrings and stable names.
- [ ] `@[mathSimp]` lemmas are safe, terminating rewrites with no hidden side conditions.
- [ ] Build output was inspected; failures are reported honestly.
- [ ] Natural-language explanations do not claim more than Lean checked.
- [ ] Git diff contains only intended changes.
- [ ] Secrets are not committed.
