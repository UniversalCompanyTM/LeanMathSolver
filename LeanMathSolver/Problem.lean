import Mathlib

namespace LeanMathSolver

/-!
# Problem scaffolding

The only structure here that certifies mathematics is `SolvedProblem`. Its
`proof` field has type `P`, so Lean checks it. All strings and informal plans are
documentation, not proof evidence.
-/

/-- A kernel-checked result `P`, together with an optional readable explanation. -/
structure SolvedProblem (P : Prop) where
  /-- The actual Lean proof of `P`. -/
  proof : P
  /-- Human/AI readable explanation; not checked as mathematics. -/
  explanation : String := ""

/-- Build a verified result with an optional readable explanation. -/
def solved {P : Prop} (proof : P) (explanation : String := "") : SolvedProblem P :=
  { proof := proof, explanation := explanation }

/-- Recover the proposition certified by a solved problem. -/
def SolvedProblem.statement {P : Prop} (_s : SolvedProblem P) : Prop := P

/-- Recover the non-formal explanation attached to a solved problem. -/
def SolvedProblem.explain {P : Prop} (s : SolvedProblem P) : String := s.explanation

/-- Recover the checked proof. -/
theorem SolvedProblem.checked {P : Prop} (s : SolvedProblem P) : P := s.proof

/-- An informal problem sketch for planning. This is not evidence. -/
structure ProblemSketch where
  /-- Short name. -/
  name : String
  /-- Natural-language problem statement. -/
  naturalLanguage : String
  /-- Suggested Lean statement, not yet checked. -/
  formalStatement : String
  /-- Ordered proof ideas, not yet checked. -/
  proofSketch : List String := []

/-- A single informal proof step. Replay it in Lean before relying on it. -/
structure ProofStep where
  /-- What this step is meant to accomplish. -/
  description : String
  /-- Candidate Lean tactic or script. -/
  leanCode : String

end LeanMathSolver
