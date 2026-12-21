module

public import Mathlib

/-!
# Erdős problem 1203: the function `F`

`F n = sup_k ω(n+k) · log log k / log k`, exactly as in `FormalConjectures/ErdosProblems/1203.lean`
of google-deepmind/formal-conjectures.
-/

@[expose] public section

open Real
open scoped ArithmeticFunction.omega

namespace Erdos1203

/-- `F(n) = max_k ω(n+k) · log log k / log k`. -/
noncomputable def F (n : ℕ) : ℝ :=
  ⨆ k : ℕ, (ω (n + k) : ℝ) * (log (log (k : ℝ)) / log (k : ℝ))

end Erdos1203
