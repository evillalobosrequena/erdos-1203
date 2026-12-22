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

## The short-interval hypothesis

**In words.** Fix constants A > 0 and ε > 0. The hypothesis says that, for every sufficiently large n, the short interval [n + 16, n + (log n)^A] contains at least one integer m with at least ε·log log n distinct prime factors. One pair (A, ε) suffices: A may be as large as we like and ε as small as we like. Under it, Lean proves F(n) ≥ (ε/A)·log(A·log log n), so F(n) → ∞.

**How plausible it is.** By Hardy–Ramanujan, a typical integer near n has about log log n distinct prime factors, so the hypothesis asks only that a polylogarithmic window is not entirely atypical.

Quantitatively, by Sathe–Selberg the proportion of m ≤ x with ω(m) ≤ ε·log log x is (log x)^{−Q(ε)+o(1)}, where Q(ε) = 1 − ε + ε·log ε > 0 for 0 < ε < 1. If these events were independent, the chance that all (log n)^A integers in the window fall below the threshold would be about (log n)^{−Q(ε)·(log n)^A}. For A > 1 this is smaller than any power of n, and for A = 1 it is n^{−Q(ε)·log log n}. Either way the sum over n converges. So the hypothesis is expected for every A ≥ 1 and every ε < 1.

It is also only a little stronger than what is known. The Chinese remainder theorem already puts a multiple of the primorial y# with y ≈ A·log log n in the window, which gives ω(m) ≥ (1 + o(1))·A·log log n / log log log n unconditionally. The hypothesis asks for more by a factor of order log log log n, which grows extremely slowly.

**Why it is not known.** Proving it for every interval, rather than for almost every one, requires controlling the large prime factors of integers in windows far shorter than any power of n. Sieve methods only control divisors smaller than the window length. Our unconditional density theorem `density_F_le_zero` is the "almost all n" counterpart.

## Building

```
lake exe cache get
lake build
bash scripts/verify-comparator.sh
```

To submit a revision, use the [Palomar submission form](https://submit.palomar-registry.org/).
