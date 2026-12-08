# Tactic guide

## `solve_math`

`solve_math` tries a sequence of common Mathlib tactics and returns as soon as one branch closes the current goal.

```lean
example (a b c : ℝ) (h : a = b) : a + c = b + c := by
  solve_math

example : 17 + 25 = 42 := by
  solve_math

example (n : ℕ) : n + 0 = n + 0 := by
  solve_math

example (a b : ℝ) : (a + b) * (a - b) = a^2 - b^2 := by
  solve_math
```

The generated search includes:

1. `done`, `rfl`, `trivial`, `assumption`, `contradiction`.
2. `simp_all`, with and without `mathSimp`.
3. `norm_num`, `norm_cast`, `omega`.
4. `linarith`, `nlinarith`, `positivity`.
5. `ring`, `ring_nf`, `field_simp` followed by closing attempts.
6. `aesop`, `solve_by_elim`.
7. `exact?`, `apply?`.

`solve_math` is a convenience front end, not a replacement for mathematical insight. Complex proofs usually need lemmas, case splits, induction, `calc`, or carefully chosen inequalities.

## Choosing a sharper tactic

| Goal shape | Try |
| --- | --- |
| Concrete arithmetic | `norm_num` |
| Natural-number / integer arithmetic | `omega` |
| Ring identity | `ring` or `ring_nf` |
| Field identity | `field_simp` then `ring`; add nonzero side conditions |
| Linear inequality | `linarith [h1, h2]` |
| Nonlinear inequality | `nlinarith [sq_nonneg x, h]` |
| Nonnegativity | `positivity` |
| Simplification | `simp`, `simp_all`, `simp?`, `simp_all?` |
| Logic / local hypotheses | `aesop`, `tauto`, `exact?`, `apply?` |
| Type casts | `norm_cast`, `push_cast`, `exact_mod_cast` |
| Function properties | `fun_prop`, `continuity`, `measurability`, `differentiability` if available |
| Finite sums / products | `simp`, `rw`, `Finset.sum_*`, `norm_num`, `ring` |

## `mathSimp`

`mathSimp` is a curated simp attribute. The initial lemmas expand common square/cube/product patterns and normalize harmless arithmetic shapes. Use:

```lean
simp [mathSimp]
simp_all [mathSimp]
solve_math
```

Keep additions safe: rewrites must terminate, be generally useful, and not require hidden side conditions. For conditional rewrites, prefer an explicit `rw [lemma h]`, `simp [lemma h]`, or `field_simp [h]`.

## Calculation scaffolding

- `SolvedProblem P` stores a kernel-checked `proof : P` and an optional explanation.
- `solved proof explanation` builds a `SolvedProblem`.
- `SolvedProblem.statement` recovers the proposition `P`.
- `SolvedProblem.explain` returns the non-formal explanation.
- `ProblemSketch` records an informal plan; it is **not** evidence.
- `ProofStep` records a human-readable description plus a Lean tactic/script snippet; it is **not** evidence unless replayed successfully.

## `calc`

```lean
example (a b c : ℝ) (h₁ : a = b) (h₂ : b = c) : a = c := by
  calc
    a = b := h₁
    _ = c := h₂

example (x : ℝ) : (x + 1)^2 = x^2 + 2*x + 1 := by
  calc
    (x + 1)^2 = x^2 + 2*x + 1^2 := by ring
    _ = x^2 + 2*x + 1 := by norm_num
```
