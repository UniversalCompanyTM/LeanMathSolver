import LeanMathSolver.Calculation
import LeanMathSolver.Examples
import LeanMathSolver.Problem
import LeanMathSolver.Tactics

/-!
# LeanMathSolver

Mathlib-powered verified calculation tools for humans and AI proof authors.

```lean
import LeanMathSolver

example (a b : ℝ) : (a + b)^2 = a^2 + 2*a*b + b^2 := by
  solve_math
```
-/
