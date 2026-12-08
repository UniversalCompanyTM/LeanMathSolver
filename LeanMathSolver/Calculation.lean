import Mathlib

namespace LeanMathSolver

/-!
# Curated calculation rewrites

`mathSimp` is a separate simp attribute. Keep additions safe, terminating,
general, and free of hidden side conditions. The initial lemmas package common
expansions that are useful in human and machine-generated calculations.
-/

/-- Curated rewrites for `simp [mathSimp]`, `simp_all [mathSimp]`, and `solve_math`. -/
register_simp_attr mathSimp

@[mathSimp] theorem math_sq_add {R : Type*} [CommRing R] (a b : R) :
    (a + b)^2 = a^2 + 2*a*b + b^2 := by
  ring

@[mathSimp] theorem math_sq_sub {R : Type*} [CommRing R] (a b : R) :
    (a - b)^2 = a^2 - 2*a*b + b^2 := by
  ring

@[mathSimp] theorem math_diff_sq {R : Type*} [CommRing R] (a b : R) :
    (a + b)*(a - b) = a^2 - b^2 := by
  ring

@[mathSimp] theorem math_diff_sq' {R : Type*} [CommRing R] (a b : R) :
    (a - b)*(a + b) = a^2 - b^2 := by
  ring

@[mathSimp] theorem math_cube_add {R : Type*} [CommRing R] (a b : R) :
    (a + b)^3 = a^3 + 3*a^2*b + 3*a*b^2 + b^3 := by
  ring

@[mathSimp] theorem math_cube_sub {R : Type*} [CommRing R] (a b : R) :
    (a - b)^3 = a^3 - 3*a^2*b + 3*a*b^2 - b^3 := by
  ring

@[mathSimp] theorem math_add_mul_self {R : Type*} [CommRing R] (a : R) :
    a + a = 2*a := by
  ring

@[mathSimp] theorem math_mul_add_one {R : Type*} [CommRing R] (a : R) :
    a*(a + 1) = a^2 + a := by
  ring

/-- If `a = b`, adding the same quantity `c` on both sides preserves equality. -/
theorem add_right_congr {G : Type*} [Add G] {a b : G} (c : G) (h : a = b) :
    a + c = b + c := by
  rw [h]

/-- If `a = b`, adding the same quantity `c` on the left preserves equality. -/
theorem add_left_congr {G : Type*} [Add G] {a b : G} (c : G) (h : a = b) :
    c + a = c + b := by
  rw [h]

/-- If `a = b`, multiplying on the right by `c` preserves equality. -/
theorem mul_right_congr {G : Type*} [Mul G] {a b : G} (c : G) (h : a = b) :
    a * c = b * c := by
  rw [h]

/-- If `a = b`, multiplying on the left by `c` preserves equality. -/
theorem mul_left_congr {G : Type*} [Mul G] {a b : G} (c : G) (h : a = b) :
    c * a = c * b := by
  rw [h]

/-- Transitivity of equality in calculation chains. -/
theorem eq_trans_calc {α : Type*} {a b c : α} (h₁ : a = b) (h₂ : b = c) : a = c :=
  h₁.trans h₂

end LeanMathSolver
