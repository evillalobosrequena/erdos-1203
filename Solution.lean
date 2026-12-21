module

public import Erdos1203

/-!
# Proved solution

Each theorem below has exactly the statement of its counterpart in `Challenge.lean`.
-/

@[expose] public section

open Real Filter Topology
open scoped ArithmeticFunction.omega

/-- For every `n`, the family `k ↦ ω(n+k) · log log k / log k` is bounded above, so the
supremum defining `F n` is a genuine supremum (an unbounded `⨆` in `ℝ` would be `0`). -/
theorem Erdos1203.bddAbove (n : ℕ) :
    BddAbove (Set.range fun k : ℕ => (ω (n + k) : ℝ) * (log (log (k : ℝ)) / log (k : ℝ))) := by
  exact Erdos1203Work.bddAbove_term n

/-- `F n ≥ 1` for every `n`. -/
theorem Erdos1203.one_le_F (n : ℕ) : 1 ≤ Erdos1203.F n := by
  exact Erdos1203Work.one_le_F n

/-- The variant `erdos_1203.variants.lower_bound` of formal-conjectures, verbatim:
`F n ≥ 1 - ε` for all large `n`. -/
theorem Erdos1203.lower_bound : ∀ ε > 0, ∀ᶠ n in atTop, Erdos1203.F n ≥ 1 - ε := by
  exact Erdos1203Work.erdos_1203_lower_bound

/-- For every `M`, the set `{n | F n ≤ M}` has natural density `0`: `F → ∞` on a set of
density one. -/
theorem Erdos1203.density_F_le_zero (M : ℝ) :
    Tendsto (fun N : ℕ => ((Finset.range N).filter (fun n => Erdos1203.F n ≤ M)).card / (N : ℝ))
      atTop (𝓝 0) := by
  exact Erdos1203Work.density_F_le_zero M

/-- Conditional reduction: if for some `A, ε > 0` every interval `[n + 16, n + (log n)^A]`
(`n` large) contains an integer with at least `ε · log log n` distinct prime factors, then
`F n → ∞`, which is the full Erdős problem 1203. -/
theorem Erdos1203.erdos_1203_of_shortInterval {A ε : ℝ} (hA : 0 < A) (hε : 0 < ε)
    (H : ∀ᶠ n : ℕ in atTop, ∃ k : ℕ, 16 ≤ k ∧ (k : ℝ) ≤ (log n) ^ A ∧
      ε * log (log n) ≤ ω (n + k)) :
    Tendsto Erdos1203.F atTop atTop := by
  exact Erdos1203Work.erdos_1203_of_shortInterval hA hε H
