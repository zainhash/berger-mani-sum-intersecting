# Berger–Mani Conjecture 1.2: a computer-assisted proof

**Claim.** Every sum-intersecting family 𝓕 of subsets of [n] satisfies |𝓕| ≤ 2ⁿ⁻², for every n. This is Conjecture 1.2 of A. Berger and N. Mani, [*On sum-intersecting families of positive integers*](https://arxiv.org/abs/2304.14167). The bound is attained by all supersets of {1, 2}.

**Status (20 Dec 2026).**
- **Complete:** the written proof is complete and every case is computer-checked in exact arithmetic.
- **Audited:** an independent AI audit (sixteen rounds) passed on every item.
- **Not refereed and not fully formalised in Lean.** Human scrutiny is welcome: please open an issue.

**Start here:** [`paper/berger-mani.pdf`](paper/berger-mani.pdf) is the full paper (41 pages; LaTeX source in `paper/`). For a quick overview, read the 4-page summary [`paper/summary/berger-mani-summary.pdf`](paper/summary/berger-mani-summary.pdf) or [`paper.md`](paper.md).

## How the proof works, in one paragraph

Berger and Mani's signed Fourier method reduces the conjecture to one inequality, L(T) ≥ 0, for every finite set T of positive integers. It uses the random sum-free set {x : {xt} ∈ [1/3, 2/3)}. We give an explicit signed multiplier on sets of size ≤ 3 (37 table values) and prove the inequality:
- **by written arguments** in degrees 1–5 and ≥ 10, with small exact computations;
- **by 525 exact certificates** in degrees 6–9, one per normalised profile (71 + 105 + 148 + 201).

A separate exhaustive check confirms the multiplier on every ground set up to n = 50.

## Repository layout

| Path | What it is |
|---|---|
| `paper.md` | Readable write-up: statement, method, structure of the proof, audit, credits |
| `proof/proof-draft.md` | Full proof (long: every case and table) |
| `proof/audit.md` | Independent adversarial audit, newest review first |
| `replay/REPLAY.md` | How to replay every certificate. Start here, then `HOW*.md` |
| `replay/SHA256SUMS-replay-archives.txt` | Digests of the 11 replay archives and the research archive |
| `lean/BergerMani-conditional.lean` | Lean 4 check of the reduction (conditional on the numerical bounds) |
| `process/` | Worker notes, degree 8/9 helper write-ups and the coordination log of the final push |
| `SHA256SUMS-archives.txt` | Digests of all 292 intermediate certificate archives produced during the work |

**Release assets** (too large for git):
- the **11 replay archives**, in order run4d → run12m;
- **`berger-mani-research-notes.tar.xz`**: every script, log and note from the work (about 55,000 text files).

Relative links inside the proof and audit (`../../notes/...`) refer to the original working layout. Those files are in the replay archives and the research archive.

## Reproducing

You need macOS or Linux with Python 3.10, NumPy, SciPy and a C++17 compiler that supports `__int128`. Download the 11 archives from the release, check them against `replay/SHA256SUMS-replay-archives.txt`, and follow `replay/REPLAY.md` stage by stage.

## Known issue found by the audit

The degree-6 orbit labelling used a signed 16-bit remainder, so two distinct orbits could share a label. This only ties two prices. A full-width recomputation recovered all 415 affected inequalities, and the bounds hold. Details are in `proof/audit.md`.

## Credit and AI disclosure

- **The method:** Berger and Mani's signed Fourier method and circle model.
- **The weighting idea:** the pair-ratio weighting idea comes from notes by @brennanmceachran on [Left to Solve](https://lefttosolve.com/p/arxiv-2304.14167) (12 Dec 2026).
- **AI involvement:** the multiplier, case analysis, certificates, write-ups and audit were produced by AI agents (OpenAI Codex models) run by @zainhash, between 12 and 15 December 2026. @zainhash takes responsibility for the claims.
- **Timestamps:** the final case closed on 13 Dec 2026 at 23:54 UTC. The original archives were released as `v0.1-candidate` at 23:59 UTC the same day.
