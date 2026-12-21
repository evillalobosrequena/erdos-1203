# Erdős problem 1203 in Lean

Erdős problem [#1203](https://www.erdosproblems.com/1203) asks whether

  F(n) = max_k ω(n+k) · log log k / log k

tends to infinity, where ω counts distinct prime factors. The problem is open. This repository
proves, in Lean 4 with Mathlib and using only the standard axioms:

| Statement | Lean name |
|---|---|
| The supremum defining `F n` is finite for every `n` | `Erdos1203.bddAbove` |
| `F n ≥ 1` for every `n` (Erdős: "it is easy to prove F(n) ≥ 1 − o(1)") | `Erdos1203.one_le_F` |
| The `lower_bound` variant of [formal-conjectures](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/1203.lean), verbatim | `Erdos1203.lower_bound` |
| For every `M`, `{n : F n ≤ M}` has natural density 0 | `Erdos1203.density_F_le_zero` |
| If for some `A, ε > 0` every interval `[n+16, n+(log n)^A]` contains an integer with at least `ε log log n` prime factors, then `F n → ∞` | `Erdos1203.erdos_1203_of_shortInterval` |

`Challenge.lean` states these results; `Solution.lean` proves them with the development in
`Erdos1203/`. `comparator.json` lists the declarations that `lake comparator` checks.

## Proof ideas

For `F n ≥ 1`: choose `k ∈ [y#, 2·y#)` with `y# ∣ n + k`. Then `ω(n+k) ≥ π(y) ≥ log(y#)/log y`,
and Chebyshev's bound `log(y#) ≥ y/2` makes the resulting lower bound tend to 1 as `y → ∞`.
Finiteness uses `ω(m) ≤ z + log m / log z`. For density one, `F n ≥ ω(n+16) · log log 16 / log 16`,
and Turán's variance inequality together with the divergence of `∑ 1/p` shows that integers with
at most `t` prime factors have density zero. The conditional reduction uses that
`log x / x` decreases for `x ≥ e`, which gives `F n ≥ (ε/A) · log(A log log n)`.

## Building

```
lake exe cache get
lake build
bash scripts/verify-comparator.sh
```

To submit a revision, use the [Palomar submission form](https://submit.palomar-registry.org/).
