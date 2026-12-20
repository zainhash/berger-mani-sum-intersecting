# A computer-assisted proof of the Berger–Mani conjecture on sum-intersecting families

**Zain Hashmi** (with AI assistance; see §8)

*Draft, 20 December 2026. Not refereed and not formalised in Lean. The written argument and exact certificates were produced and audited by AI agents run by the author.*

---

## Abstract

Call a family 𝓕 of subsets of [n] = {1, …, n} *sum-intersecting* if for all A, B ∈ 𝓕 (allowing A = B) there exist x, y, z ∈ A ∩ B with x + y = z (allowing x = y). Berger and Mani conjectured that every such family satisfies |𝓕| ≤ 2ⁿ⁻², which is attained by all supersets of {1, 2}. We give a computer-assisted proof of this conjecture for every n. The proof uses Berger and Mani's signed Fourier method with the random sum-free set S(t) = {x : {xt} ∈ [1/3, 2/3)}. We construct one explicit signed weight function h on sets of at most three frequencies, with 37 tabulated values, and show that a resulting one-sided integral inequality holds for every nonempty finite set of positive integers. Degrees 1–5 and ≥ 10 are handled by written arguments supported by small exact computations. Degrees 6–9 are reduced to 525 normalised "profiles", each closed by an exact integer or rational certificate. An independent check through n = 50 is also included. All certificates, verifiers and replay instructions are public in this repository.

## 1. The problem

Berger and Mani, *On sum-intersecting families of positive integers* (arXiv:2304.14167), Conjecture 1.2:

> **Theorem (formerly Conjecture 1.2).** For every n ≥ 0, every sum-intersecting family 𝓕 ⊆ 2^[n] satisfies 4|𝓕| ≤ 2ⁿ.

For n ≥ 2 the family of all supersets of {1, 2} is sum-intersecting, since 1 + 1 = 2, and has exactly 2ⁿ⁻² members. So the bound is sharp. Berger and Mani introduced the signed Fourier approach used here and proved weaker constants. This note closes the gap to the conjectured constant 1/4.

## 2. The Fourier reduction

For t uniform in [0, 1) let

  S(t) = { x ∈ [n] : {xt} ∈ [1/3, 2/3) }.

S(t) is sum-free, since two fractional parts in [1/3, 2/3) add to something outside that interval mod 1.

Let h be a real function on finite sets of positive integers, invariant under dilation. For a nonempty finite set T of positive integers with |T| = k, define

  L(T) = 1 + (−1)ᵏ · 𝔼ₜ h(T ∩ S(t)),

so that L(∅) = 1 + h(∅) = 4 for the multiplier below (h in units, not thousandths).

**Lemma 1 (Fourier step).** If L(T) ≥ 0 for every nonempty T ⊆ [n], then every sum-intersecting 𝓕 ⊆ 2^[n] satisfies 4|𝓕| ≤ 2ⁿ.

*Proof.* Put N = 2ⁿ and w_T = Σ_{A∈𝓕} (−1)^{|A∩T|}. Pairing terms shows Σ_T w_T² = N|𝓕|. Fix t and A, B ∈ 𝓕. Since A ∩ B contains a solution of x + y = z and S(t) is sum-free, some u ∈ (A ∩ B) \ S(t) exists. Toggling u in T leaves T ∩ S(t) unchanged, preserves the product of the two Walsh signs, and flips (−1)^{|T|}. Hence Σ_T (−1)^{|T|} h(T ∩ S(t)) w_T² = 0. Averaging over t gives Σ_T L(T) w_T² = N|𝓕|. Since w_∅ = |𝓕| and the other terms are nonnegative, 4|𝓕|² ≤ N|𝓕|. ∎

This step needs no positivity of h. The average over t can be replaced by an exact finite average over the grid of mesh 1/(3·lcm(1, …, n)).

## 3. The multiplier

h is given in thousandths:

- h(∅) = 3000 and h({x}) = −3000.
- For a pair or triple, divide by the gcd and sort. If every reduced entry is at most 10, look the tuple up in the table below, keyed in base 100 (e.g. 10305 for (1, 3, 5)).
- Otherwise, a pair gets 1582 and a triple gets 0.
- Sets of size ≥ 4 get 0.

| key | h | key | h | key | h | key | h |
|---|---|---|---|---|---|---|---|
| 103 | 687 | 209 | 1500 | 409 | 1500 | 809 | 1500 |
| 104 | 1073 | 304 | 2150 | 506 | 285 | 910 | 1383 |
| 105 | 1500 | 305 | 2110 | 507 | 1500 | 10305 | 1000 |
| 106 | 1359 | 307 | 1500 | 508 | 1162 | 10310 | 1000 |
| 107 | 1566 | 308 | 1898 | 509 | 1500 | 10407 | 1000 |
| 108 | 1500 | 310 | 2150 | 607 | 1500 | 20308 | 1000 |
| 109 | 2013 | 405 | 1500 | 708 | 1500 | 20508 | 384 |
| 110 | 2150 | 407 | 1500 | 709 | 1500 | 30410 | 785 |
| 203 | 1500 | 205 | 918 | 710 | 376 | 40506 | 1000 |
| 207 | 1582 | | | | | | |

The values were found by linear programming on finite test sets, with pair weights capped at 2.15. The optimiser only proposes values. Every claim below is checked by integer or rational arithmetic that doesn't depend on it.

The idea of weighting a pair by its reduced ratio came from public notes by @brennanmceachran on Left to Solve (12 Dec 2026). The nonzero weights on seven primitive triples are new here.

By Lemma 1 the theorem follows from:

**Main Proposition.** L(T) ≥ 0 for every nonempty finite set T of positive integers.

Write k = |T| for the *degree*. The estimates never use an upper bound on n.

## 4. Degrees 1–5 and ≥ 10 (written arguments)

- **k = 1, 2.**
  - A singleton hits with probability 1/3, so L = 0.
  - For a reduced pair (a, b), the probability that both hit is P = (1 + 2χ(ab)/(ab))/9, where χ is the nonprincipal character mod 3. This gives L = (9 + h)P ≥ 0.
- **k = 3.** Expand over the eight hit patterns: L = 4 − Σ W_pair + (12 + Σh_pair − h_triple)·R.
  - Only five pair types have W > 4/3.
  - For those, a lifting argument handles g ≥ 20 or c ≥ 1000.
  - The remaining 60,335 cases are checked exactly (`tr215.cpp`), with minimum slack ≥ 0.00594.
- **k = 4, 5.**
  - Case analysis by the number of units mod 3, parity, doubling pairs and additive triples.
  - Each branch is closed by an explicit inequality and finite plane enumerations.
  - The proof draft (§§ "Four-frequency cases" to "Results for the last degree-five case") gives every branch.
- **k = 10, 11.**
  - Parity and 3-divisibility profiles: 265 and 341 of them respectively.
  - Each is closed by a signed-energy profile test.
- **k = 12, 13.**
  - Averaging over the three translates t, t + 1/3, t + 2/3, with second-moment bounds.
  - The dual certificate `dual215` is verified exactly by `verify215.py`.
  - The single exceptional row k = m = 12 is closed by an energy argument and an exhaustive sweep of 72 sets (`units12.py`, `twelve215.py`), with minimum L = 1075931/1120000.
- **k ≥ 14.**
  - A second-moment tail estimate with Var X ≤ (2k + 4D)/9.
  - D is bounded by an energy table A[0..15], computed exactly by `configs.py`.
  - The quadratic majorants of ±h then have expectation below 1.

## 5. Degrees 6–9 (certificates)

Divide by the gcd. Let a and b count the odd and even entries prime to 3, and c and d the odd and even multiples of 3. The integral depends only on the configuration, and the case analysis depends on the *profile* (k, m, c, a), where m = a + b. Requiring a + b > 0 and a + c > 0 leaves

  71, 105, 148, 201 profiles in degrees 6, 7, 8, 9: **525 in total**.

The coverage is checked as a set, not just a count, by `r12/census.py --complete`.

Each profile is closed by a *price certificate*. Let G be a pointwise upper bound for the signed score, and let each auxiliary statistic Xᵢ have a proved set Cᵢ of possible means. Then for any constant vectors pᵢ,

  𝔼G ≤ max_{admissible states}(G − Σ pᵢ·Xᵢ) + Σ sup_{u∈Cᵢ} pᵢ·u.

The statistics are dilation- and translation-invariant mean identities, so no independence is needed. An optimiser proposes the prices. The maximum over admissible states is then computed exhaustively in integer arithmetic, and the right side is checked to be < 1. Admissible states come from residue lists and phase cells. A state is deleted only by a necessity argument, such as two forced ratios that give one frequency two different values.

All 525 profiles pass. The per-profile slacks are recorded, for example 341247501289/341250000000 for profile 804.

## 6. Independent finite check through n = 50

As a separate check, the full weight table is verified on [42] by branch and bound (`c42.cpp`): 97,772,356 nodes, 614 atoms, exact 64/128-bit arithmetic with an explicit rounding allowance. It is then extended one element at a time to n = 50 (`inc.cpp`, `tight.cpp`). This check isn't needed for the general proof, but it confirms the multiplier directly on every ground set up to 50.

## 7. Verification and audit

- **Replay.** `replay/REPLAY.md` lists 11 certificate archives in order (run4d … run12m) with SHA-256 digests, build steps (Python 3.10, NumPy, SciPy, clang++ with `__int128`) and expected outputs. The archives are attached to the GitHub release.
- **Adversarial audit.** `proof/audit.md` holds an independent AI audit with sixteen review rounds, using different code where possible. Results:
  - **PASS:** the conditional reduction; the bound through 50; degrees 1–5, 10–11 and ≥ 12; case coverage; and fresh external checks of all 525 degree 6–9 profiles.
  - **The "first-loss" rule** (degree 9, profile 612, list 119) is justified. The only selections that exceed 1 under a weaker convention force contradictory ratios for the same pair. Two explicit integer vectors attain the bound.
  - **One implementation defect was found.** A signed 16-bit remainder in the degree-6 orbit labelling makes two distinct orbits share a label (e.g. on list (1, 1, 19, 34, 0, 0)). This only ties two prices. Recomputing at full width independently recovered all 415 affected inequalities, so the bounds stand.
- **Lean.** The reduction `BergerMani.remaining` is checked in Lean 4, but only conditionally: it assumes the grid score inequalities in degrees 3–13 and the degree-14 energy bound. The theorem has **no** complete formal proof yet.

**Caveat.** The conclusion depends on the case analysis being correct and on the external C++/Python verifiers. Neither has been refereed by a human mathematician. We'd welcome scrutiny, especially of the degree-6–9 admissible-state deletions.

## 8. Credit and AI disclosure

- **Method:** Berger and Mani's signed Fourier method and circle model (arXiv:2304.14167).
- **Pair-ratio weighting idea:** @brennanmceachran (Left to Solve notes, 12 Dec 2026).
- **AI involvement:** the multiplier, the case analysis, the certificates, this write-up and the audit were produced by AI agents (OpenAI Codex models) directed by the author, between 12 and 15 December 2026. The author takes responsibility for the claims.
- **Timestamps:** the last degree-9 profile closed on 13 Dec 2026, 23:54 UTC. The archives were committed and released at 23:59 UTC the same day (release `v0.1-candidate`).

## References

1. A. Berger and N. Mani, *On sum-intersecting families of positive integers*, arXiv:2304.14167.
2. Left to Solve problem page: https://lefttosolve.com/p/arxiv-2304.14167
