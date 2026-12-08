import LeanMathSolver

namespace LeanMathSolver.Tests

example : (17 : ℚ) + 25 = 42 := by
  solve_math

example : (3 : ℚ) / 4 + 5 / 8 = 11 / 8 := by
  norm_num

example (a b : ℝ) : (a + b)^2 = a^2 + 2*a*b + b^2 := by
  solve_math

example (a b : ℝ) : (a - b)*(a + b) = a^2 - b^2 := by
  solve_math

example (n : ℕ) (h : n + 3 = 7) : n = 4 := by
  solve_math

example (x y : ℝ) : x^2 + y^2 ≥ 2*x*y := by
  nlinarith [sq_nonneg (x - y)]

example (P Q : Prop) (hp : P) (hpq : P → Q) : Q := by
  solve_math

def testSolved : SolvedProblem (1 + 1 = 2) :=
  solved (by norm_num) "Concrete arithmetic checked by `norm_num`."

#check SolvedProblem
#check solved
#check ProblemSketch
#check ProofStep

end LeanMathSolver.Tests
