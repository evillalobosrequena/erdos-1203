module

public import Mathlib

/-!
# Erdős problem 1203: advertised statements

Erdős problem 1203 (erdosproblems.com/1203, [Er80, p.107]) asks whether
`F(n) = max_k ω(n+k) · log log k / log k` tends to infinity. It is open. This file states:

* `Erdos1203.bddAbove`: the supremum defining `F n` is finite for every `n`;
* `Erdos1203.one_le_F`: `F n ≥ 1` for every `n` (Erdős: "it is easy to prove `F(n) ≥ 1 - o(1)`");
* `Erdos1203.lower_bound`: the `lower_bound` variant of formal-conjectures, verbatim;
* `Erdos1203.density_F_le_zero`: `F n → ∞` outside a set of natural density zero;
* `Erdos1203.erdos_1203_of_shortInterval`: a short-interval hypothesis implies the full problem.

`Erdos1203.F` is copied verbatim from `FormalConjectures/ErdosProblems/1203.lean`.
-/

@[expose] public section

open Real Filter Topology
open scoped ArithmeticFunction.omega

namespace Erdos1203

/-- `F(n) = max_k ω(n+k) · log log k / log k`. -/
noncomputable def F (n : ℕ) : ℝ :=
  ⨆ k : ℕ, (ω (n + k) : ℝ) * (log (log (k : ℝ)) / log (k : ℝ))

end Erdos1203

/-- For every `n`, the family `k ↦ ω(n+k) · log log k / log k` is bounded above, so the
supremum defining `F n` is a genuine supremum (an unbounded `⨆` in `ℝ` would be `0`). -/
theorem Erdos1203.bddAbove (n : ℕ) :
    BddAbove (Set.range fun k : ℕ => (ω (n + k) : ℝ) * (log (log (k : ℝ)) / log (k : ℝ))) := by
  sorry

/-- `F n ≥ 1` for every `n`. -/
theorem Erdos1203.one_le_F (n : ℕ) : 1 ≤ Erdos1203.F n := by
  sorry

/-- The variant `erdos_1203.variants.lower_bound` of formal-conjectures, verbatim:
`F n ≥ 1 - ε` for all large `n`. -/
theorem Erdos1203.lower_bound : ∀ ε > 0, ∀ᶠ n in atTop, Erdos1203.F n ≥ 1 - ε := by
  sorry

/-- For every `M`, the set `{n | F n ≤ M}` has natural density `0`: `F → ∞` on a set of
density one. -/
theorem Erdos1203.density_F_le_zero (M : ℝ) :
    Tendsto (fun N : ℕ => ((Finset.range N).filter (fun n => Erdos1203.F n ≤ M)).card / (N : ℝ))
      atTop (𝓝 0) := by
  sorry

/-- Conditional reduction: if for some `A, ε > 0` every interval `[n + 16, n + (log n)^A]`
(`n` large) contains an integer with at least `ε · log log n` distinct prime factors, then
`F n → ∞`, which is the full Erdős problem 1203. -/
theorem Erdos1203.erdos_1203_of_shortInterval {A ε : ℝ} (hA : 0 < A) (hε : 0 < ε)
    (H : ∀ᶠ n : ℕ in atTop, ∃ k : ℕ, 16 ≤ k ∧ (k : ℝ) ≤ (log n) ^ A ∧
      ε * log (log n) ≤ ω (n + k)) :
    Tendsto Erdos1203.F atTop atTop := by
  sorry
