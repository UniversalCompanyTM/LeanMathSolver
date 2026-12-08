# LeanMathSolver

A [Mathlib](https://github.com/leanprover-community/mathlib4)-powered Lean 4 project for machine-checked mathematics that makes everyday calculation easier for humans and AI proof authors.

The project packages:

- `solve_math`, a practical tactic battery for simplification, arithmetic, algebra, inequalities, logic, and search.
- Curated `mathSimp` rewrite lemmas for expanding and normalizing common algebraic expressions.
- Verified calculation examples across arithmetic, algebra, inequalities, number theory, finite sums, calculus, and linear algebra.
- `SolvedProblem`, a small structure for carrying a machine-checked result with a human-readable explanation.
- Human and AI guides, agent instructions, tests, and CI.

## Quick start

Install [elan](https://github.com/leanprover/elan). Then:

```sh
git clone https://github.com/UniversalCompanyTM/LeanMathSolver.git
cd LeanMathSolver
lake update
lake exe cache get
lake build
```

Run the tests:

```sh
lake env lean Tests/Basic.lean
```

## First proof

```lean
import LeanMathSolver

example (a b : ℝ) : (a + b)^2 = a^2 + 2*a*b + b^2 := by
  solve_math

example (n : ℕ) (h : n + 3 = 7) : n = 4 := by
  solve_math

example (x : ℝ) (hx : 0 < x) : x + 1 / x ≥ 2 := by
  have hxne : x ≠ 0 := ne_of_gt hx
  field_simp
  nlinarith [sq_nonneg (x - 1)]
```

`solve_math` is intentionally conservative: it tries cheap closing tactics first, then stronger arithmetic, algebra, rewriting, and proof-search tactics. When it fails, inspect the remaining goal and add hypotheses, intermediate `calc` steps, or lemmas.

## Verified results

```lean
def myResult : SolvedProblem (∀ a b : ℝ, (a + b)^2 = a^2 + 2*a*b + b^2) :=
  solved (by intro a b; solve_math)
    "Expand `(a + b)^2`; `solve_math` discharges it with ring normalization."

#print myResult.proof
#check myResult.explanation
```

`SolvedProblem P` cannot be constructed without a Lean proof of `P`. The explanation is documentation; the kernel-checked `proof` field is the source of truth.

## Tactic guide

See [docs/Tactics.md](docs/Tactics.md), [docs/Humans.md](docs/Humans.md), and [docs/AI.md](docs/AI.md).

## Repository map

- `LeanMathSolver/Tactics.lean` — `solve_math` tactic battery.
- `LeanMathSolver/Calculation.lean` — curated `mathSimp` lemmas and calculation helpers.
- `LeanMathSolver/Problem.lean` — verified problem/result scaffolding.
- `LeanMathSolver/Examples.lean` — worked verified examples.
- `LeanMathSolver.lean` — root import.
- `Tests/Basic.lean` — smoke tests.
- `AGENTS.md` — instructions for AI coding agents.

## Honesty and soundness

No `sorry`, `admit`, extra `axiom`, or unchecked `native_decide` is used. Lean/Mathlib checks proofs; natural-language explanations are not proofs. The `solve_math` tactic only succeeds when it closes the current Lean goal (or when an inner tactic leaves no remaining goals for that branch); it does not create mathematical evidence by itself.
