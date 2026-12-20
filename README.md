# Berger–Mani Conjecture 1.2: a computer-assisted proof

**Claim.** Every sum-intersecting family 𝓕 of subsets of [n] satisfies |𝓕| ≤ 2ⁿ⁻², for every n. This is Conjecture 1.2 of A. Berger and N. Mani, [*On sum-intersecting families of positive integers*](https://arxiv.org/abs/2304.14167). The bound is attained by all supersets of {1, 2}.

**Status (20 Dec 2026): claimed proof, awaiting independent verification.**
- **Complete:** every degree has either a written proof or a certificate that passes in exact arithmetic. Degrees 1–3 and ≥ 14 are proved in full in the paper, by hand.
- **Checked so far by program and by automated (AI) audit**; it awaits independent verification and has not been refereed. The proof was obtained with extensive use of AI agents directed by the author; the paper's Section 11 says exactly what was checked and how.
- **Independent evidence:** L(T) ≥ 0 was verified directly for every T ⊆ {1,…,30} (`checks/exhaustive30.cpp`, exact arithmetic, written from the multiplier table alone) and by branch and bound for every T ⊆ {1,…,50}.
- Scrutiny is welcome: please open an issue.

**Start here:** [`paper/berger-mani.pdf`](paper/berger-mani.pdf) is the paper (LaTeX source in `paper/`). Sections 1–4 and 8 are short and self-contained; Sections 5–7 and Appendices B–D describe the case analysis and the certificates for degrees 4–13.

## How the proof works, in one paragraph

Berger and Mani's linear programming method reduces the conjecture to one inequality, L(T) ≥ 0, for every finite set T of positive integers. It uses the random sum-free set {x : {xt} ∈ [1/3, 2/3)}. We give an explicit signed multiplier on sets of size ≤ 3 (37 table values) and prove the inequality:
- **by hand** in degrees 1–3 and ≥ 14 (one small finite check in degree 3);
- **by case analysis closed with exact computations**, some of them large, in degrees 4–5 and 10–13;
- **by 525 exact certificates** in degrees 6–9, one per normalised profile (71 + 105 + 148 + 201).

## Repository layout

| Path | What it is |
|---|---|
| `paper/` | The paper (PDF and LaTeX source) |
| `checks/` | `exhaustive30.cpp`: exact check of the multiplier on every subset of {1,…,30}; `tripleTail.cpp`: check of the triple-moment bounds used in degrees 6–9; with their outputs |
| `proof/proof-draft.md` | Full proof (long: every case and table) |
| `proof/audit.md` | Record of the automated (AI) audit, newest review first |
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
