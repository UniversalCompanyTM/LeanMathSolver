import LeanMathSolver.Calculation
import LeanMathSolver.Problem
import LeanMathSolver.Tactics

namespace LeanMathSolver.Examples

/-! ## Concrete arithmetic -/

example : (17 : ℚ) + 25 = 42 := by
  solve_math

example : (3 : ℚ) / 4 + 5 / 8 = 11 / 8 := by
  norm_num

example : (3 : ℚ) / 4 + 5 / 8 = 11 / 8 := by
  solve_math

example : (2 : ℝ)^10 = 1024 := by
  norm_num

/-! ## Symbolic algebra -/

example (a b : ℝ) : (a + b)^2 = a^2 + 2*a*b + b^2 := by
  solve_math

example (a b : ℝ) : (a - b)^2 = a^2 - 2*a*b + b^2 := by
  solve_math

example (a b : ℝ) : (a + b)*(a - b) = a^2 - b^2 := by
  solve_math

example (x y : ℝ) : (x + y)^3 = x^3 + 3*x^2*y + 3*x*y^2 + y^3 := by
  ring

example (x y z : ℝ) : (x + y + z)^2 = x^2 + y^2 + z^2 + 2*x*y + 2*x*z + 2*y*z := by
  ring

example (x : ℝ) : (x + 1)^2 = x^2 + 2*x + 1 := by
  calc
    (x + 1)^2 = x^2 + 2*x + 1^2 := by ring
    _ = x^2 + 2*x + 1 := by norm_num

/-! ## Conditional field calculations -/

example (x : ℝ) (hx : x ≠ 0) : x * (1 / x) = 1 := by
  field_simp

example (x : ℝ) (hx : x ≠ 0) : x / x = 1 := by
  field_simp

example (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    x / y + y / x = (x^2 + y^2) / (x*y) := by
  field_simp
  ring

example (x : ℝ) (hx : x ≠ 0) : (x + 1) / x = 1 + 1 / x := by
  field_simp
  ring

/-! ## Inequalities -/

example (x y : ℝ) : x^2 + y^2 ≥ 2*x*y := by
  nlinarith [sq_nonneg (x - y)]

example (x y : ℝ) : x^2 + y^2 ≥ -2*x*y := by
  nlinarith [sq_nonneg (x + y)]

example (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) : 2*x*y ≤ x^2 + y^2 := by
  nlinarith [sq_nonneg (x - y)]

example (a b c : ℝ) :
    a^2 + b^2 + c^2 ≥ a*b + b*c + c*a := by
  nlinarith [sq_nonneg (a - b), sq_nonneg (b - c), sq_nonneg (c - a)]

example (x : ℝ) (hx : 0 < x) : x + 1 / x ≥ 2 := by
  have hxne : x ≠ 0 := ne_of_gt hx
  have key : x + 1 / x - 2 = (x - 1)^2 / x := by
    field_simp [hxne]
    ring
  have hnonneg : 0 ≤ (x - 1)^2 / x := div_nonneg (sq_nonneg _) hx.le
  linarith

example (x : ℝ) (hx : 0 < x) : x^2 + 1 / x^2 ≥ 2 := by
  have hxne : x ≠ 0 := ne_of_gt hx
  have key : x^2 + 1 / x^2 - 2 = (x^2 - 1)^2 / x^2 := by
    field_simp [hxne]
    ring
  have hnonneg : 0 ≤ (x^2 - 1)^2 / x^2 := div_nonneg (sq_nonneg _) (sq_nonneg _)
  linarith

example (x : ℝ) (hx : 0 ≤ x) : x + 1 ≥ 1 := by
  linarith

/-! ## Number theory and finite sums -/

example (n : ℕ) : n + 0 = n + 0 := by
  solve_math

example (n : ℕ) (h : n + 3 = 7) : n = 4 := by
  omega

example (a b : ℤ) : (a + b)^2 = a^2 + 2*a*b + b^2 := by
  ring

example (n m : ℕ) : n + m = m + n := by
  omega

example (n : ℕ) : ∑ i in Finset.range n, (1 : ℕ) = n := by
  simp

example (n : ℕ) : ∑ i in Finset.range n, (i + i) = ∑ i in Finset.range n, 2*i := by
  apply Finset.sum_congr rfl
  intro i hi
  omega

example (n : ℕ) : ∏ i in Finset.range n, (1 : ℕ) = 1 := by
  simp

/-! ## Logic and rewriting -/

example (P Q : Prop) (hp : P) (hpq : P → Q) : Q := by
  solve_math

example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  solve_math

example (P Q : Prop) (h : P ∨ Q) (hp : P → Q) (hq : Q) : Q := by
  solve_math

example (a b c : ℝ) (h₁ : a = b) (h₂ : b = c) : a = c := by
  calc
    a = b := h₁
    _ = c := h₂

example (a b : ℝ) (h : a = b) : a + a = b + b := by
  solve_math

/-! ## Calculus -/

example (x : ℝ) : Continuous (fun x : ℝ => x^2 + 3*x + 1) := by
  fun_prop

example (x : ℝ) : Differentiable ℝ (fun x : ℝ => x^2 + 3*x + 1) := by
  fun_prop

example (f g : ℝ → ℝ) (x : ℝ)
    (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g x) :
    DifferentiableAt ℝ (fun x => f x + g x) x := by
  fun_prop

/-! ## Linear algebra -/

example (A : Matrix (Fin 2) (Fin 2) ℝ) : A * 1 = A := by
  simp

example (A : Matrix (Fin 2) (Fin 2) ℝ) : A + A = 2 • A := by
  ext i j
  simp [two_smul]

example (A B : Matrix (Fin 2) (Fin 2) ℝ) : (A + B) + A = A + (B + A) := by
  abel

/-! ## Verified result packaging -/

def squareExpansion : SolvedProblem (∀ a b : ℝ, (a + b)^2 = a^2 + 2*a*b + b^2) :=
  solved (by intro a b; solve_math)
    "Expand `(a + b)^2`; `solve_math` uses ring normalization."

example : squareExpansion.statement = (∀ a b : ℝ, (a + b)^2 = a^2 + 2*a*b + b^2) := rfl

end LeanMathSolver.Examples
