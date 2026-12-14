# Berger–Mani Conjecture 1.2: computer-assisted proof candidate

**Status, 14 Dec 2026, 02:00 UTC:** complete written proof candidate, with every case computer-checked using exact arithmetic. **The internal adversarial audit passed on every item (01:46 UTC), including an independent replay of all 525 degree 6–9 profiles.** Not refereed, not formalised in Lean. This is an AI draft that a mathematician has not yet checked.

## The statement

From A. Berger and N. Mani, [*On sum-intersecting families of positive integers*](https://arxiv.org/abs/2304.14167), Conjecture 1.2:

Let F be a family of subsets of [n] = {1, …, n} such that for all A, B in F there exist x, y, z in A ∩ B with x + y = z (A = B and x = y are allowed). Then 4|F| ≤ 2ⁿ.

The bound is attained for n ≥ 2 by all supersets of {1, 2}.

## How the proof works

The proof uses Berger and Mani's signed Fourier method, with a new weighting ("multiplier") certificate.

- **Exact check for n ≤ 50:** integer arithmetic.
- **All larger n:** bounds that hold for every n in each "degree", meaning the number of frequencies involved:
  - degrees 1–5, and 10 and up: proved and independently audited (see `proof/audit.md`);
  - degrees 6–9: 71/71, 105/105, 148/148 and 201/201 profiles certified as of 13 Dec 2026, 23:54 UTC; audit PASS.

## Repository layout

- `proof/proof-draft.md`: the full written proof candidate.
- `proof/audit.md`: the adversarial audit, item by item (PASS / FAIL / UNCHECKED).
- `replay/`: reproduction instructions. Start with `REPLAY.md`, then the `HOW*.md` files in numeric order.
- `process/`: helper write-ups and the coordination log from the final push on degrees 6–9.
- `SHA256SUMS-archives.txt`: SHA-256 hashes of every certificate archive.
- **Release assets:** the main certificate archives (run10u, run11t, run12m), which are too large for git.

## Resolved audit point

Profile 612, list 119 passes under the "first-loss" convention for inconsistent deduction cycles. A deliberately weaker variant exceeds 1 only on selections that imply contradictory ratios for the same pair, which no real configuration can do. The audit justifies the rule (see `proof/audit.md`).

## Credit and disclosure

- **The method:** Berger and Mani's signed Fourier method and circle model.
- **The weighting idea:** the pair-ratio weighting idea comes from desk notes by @brennanmceachran on Left to Solve (12 Dec 2026).
- **AI involvement:** the proof was found and checked by AI agents (OpenAI Codex models) run by the repository owner. The owner takes responsibility for it.
- **Priority:** no claim is made yet; this is an internal audit, not a refereed check.
