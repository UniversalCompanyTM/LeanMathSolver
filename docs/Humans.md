# For humans

LeanMathSolver is a small layer over Mathlib. It does not try to hide Lean; it gives you shortcuts for the repetitive parts while keeping every accepted result checked by Lean.

## Install

```sh
elan --version
git clone https://github.com/UniversalCompanyTM/LeanMathSolver.git
cd LeanMathSolver
lake update
lake exe cache get
lake build
```

If `lake exe cache get` cannot find a matching cache, `lake build` can still build from source, but it will take longer. Make sure your `lean-toolchain`, Mathlib revision, and cache are aligned.

## Workflow

1. Write a precise formal statement.
2. Start with `by solve_math`.
3. If it fails, read the remaining goal printed by Lean.
4. Add what is actually missing:
   - a hypothesis, such as `hx : x ≠ 0` or `hx : 0 < x`;
   - a lemma name after `simp`, `rw`, `nlinarith`, or `aesop`;
   - an intermediate `have` or `calc` step;
   - a case split (`rcases`, `by_cases`, `interval_cases`, `fin_cases`) or induction.
5. Replace a successful broad `solve_math` with a shorter, clearer tactic when possible.
6. Keep proofs free of `sorry`; a `sorry` warning means the result is not verified.

## Examples

Concrete arithmetic:

```lean
example : (3 : ℚ) / 4 + 5 / 8 = 11 / 8 := by
  norm_num

example : (3 : ℚ) / 4 + 5 / 8 = 11 / 8 := by
  solve_math
```

Algebra:

```lean
example (x y : ℝ) : (x + y)^3 = x^3 + 3*x^2*y + 3*x*y^2 + y^3 := by
  ring
```

Conditional algebra:

```lean
example (x : ℝ) (hx : x ≠ 0) : x * (1 / x) = 1 := by
  field_simp

example (x : ℝ) (hx : x ≠ 0) : x / x = 1 := by
  field_simp
```

Inequalities:

```lean
example (x y : ℝ) : x^2 + y^2 ≥ 2*x*y := by
  nlinarith [sq_nonneg (x - y)]

example (x : ℝ) (hx : 0 < x) : x + 1 / x ≥ 2 := by
  have hxne : x ≠ 0 := ne_of_gt hx
  field_simp
  nlinarith [sq_nonneg (x - 1)]
```

Structured calculation:

```lean
example (a b c d : ℝ) (h₁ : a = b) (h₂ : c = d) : a + c = b + d := by
  calc
    a + c = b + c := by rw [h₁]
    _     = b + d := by rw [h₂]
```

## Natural-language explanations

`SolvedProblem P` keeps an explanation next to a checked proof. The explanation helps readers, but it is not checked mathematics. Keep formulas in Lean syntax or Markdown math, but make sure the Lean `proof` field checks.
