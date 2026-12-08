import Mathlib

/-! # `mathSimp` attribute

This file contains only the custom simp attribute declaration. Lean cannot use an
attribute in the same file where it is declared; lemmas tagged `@[mathSimp]`
live in `LeanMathSolver.Calculation`.
-/

/-- Curated rewrites for `simp [mathSimp]`, `simp_all [mathSimp]`, and `solve_math`. -/
register_simp_attr mathSimp
