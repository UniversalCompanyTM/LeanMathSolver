import LeanMathSolver.Calculation

namespace LeanMathSolver

/-!
# `solve_math`

`solve_math` is a conservative convenience tactic. Every branch is oriented toward
closing the current goal. It tries inexpensive closing tactics first, then
arithmetic, algebraic normalization, rewriting, and proof search. Failure simply
means none of the packaged branches closed the goal; it does not produce any
evidence or alter the accepted proof.
-/

/-- A broad but conservative calculation tactic for humans and AI proof authors. -/
macro "solve_math" : tactic =>
  `(tactic|
    first
    | done
    | rfl
    | trivial
    | assumption
    | contradiction
    | (simp; done)
    | (simp [mathSimp]; done)
    | (simp_all; done)
    | (simp_all [mathSimp]; done)
    | (norm_num; done)
    | (norm_num [mathSimp]; done)
    | (norm_num; simp_all; done)
    | (norm_num; simp_all [mathSimp]; done)
    | (norm_num; aesop; done)
    | (norm_num; linarith; done)
    | (norm_num; nlinarith; done)
    | (norm_cast; done)
    | (norm_cast; simp_all; done)
    | (norm_cast; norm_num; done)
    | (omega; done)
    | (linarith; done)
    | (nlinarith; done)
    | (positivity; done)
    | (ring; done)
    | (ring_nf; done)
    | (ring_nf; norm_num; done)
    | (ring_nf; simp_all; done)
    | (field_simp; done)
    | (field_simp; ring; done)
    | (field_simp; norm_num; ring; done)
    | (field_simp; simp_all; done)
    | (field_simp; nlinarith; done)
    | (field_simp; linarith; done)
    | (aesop; done)
    | (solve_by_elim; done)
    | (exact?; done)
    | (apply?; done))

end LeanMathSolver
