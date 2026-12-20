AI draft, not yet checked by a mathematician

# Replaying the Berger–Mani certificates

Companion to the paper in `paper/` and the proof notes in `proof/proof-draft.md` · arxiv-2304.14167 · 14 December 2026 · run 12m

> **Note for public readers (20 December 2026).** This guide was written for the original working directory. The eleven ZIP archives are the release assets of this repository (release `v0.2-public-ready`); download them into one directory and use that directory wherever the guide says `~/maths/lefttosolve/notes/`. Links to `../../papers/…` and `../../notes/…` refer to that working directory: the proof notes are `proof/proof-draft.md`, the audit is `proof/audit.md`, and the Lean file is `lean/BergerMani-conditional.lean`. The replay was prepared on macOS with `clang++` (it uses `-dynamiclib`).

## What each check establishes

1. **File integrity.** The [SHA-256 manifest](r12/SHA256SUMS) covers the draft, this guide, all eleven ZIP files and the local Lean checkpoint. The table below also gives the digest of each archive. The evolving [audit](../../papers/written/arxiv-2304.14167-audit.md) is separate.
2. **Inventory and saved results.** The short check after extraction regenerates the profile keys, compares the coverage file byte for byte and reconstructs the last 25 summaries from saved records. It tests bookkeeping only.
3. **Numerical replay.** Follow stages 1–11 in order on the same working copy. The early stages contain dependencies for later stages. A full replay requires every applicable branch, including the refinements of coarse tests that exceed one. Review the correspondence with the mathematical hypotheses in the draft and the package arguments. A sample audit alone cannot certify an exhaustive bound.

The conditional Lean theorem `BergerMani.remaining` still assumes the grid score bounds in degrees 3–13 and the energy bound at 14. See the [checkpoint notes](r12/LEAN.md). None of the commands here submits anything or establishes a complete Lean proof.

## Exact archive order

The files live directly under `~/maths/lefttosolve/notes/`. Use each row once, including both addenda. Each row shows the cumulative number of distinct file paths. This guide lives outside the extraction directory. The shorter `REPLAY.md` inside the first ZIP covers stage 1 only.

| Order | Archive | Files | Calculation | SHA-256 |
|---:|---|---:|---|---|
| 1 | [`arxiv-2304.14167-run4d.zip`](../arxiv-2304.14167-run4d.zip) | 718 | [Stage 1](#stage-1) · Base calculation through run four | `aab09d587f589ed84636ddd5f82b79f98915f38bae4655693448bbde4e503eaa` |
| 2 | [`arxiv-2304.14167-run4e-addendum.zip`](../arxiv-2304.14167-run4e-addendum.zip) | 760 | [Stage 2](#stage-2) · Degree ten and eleven addendum | `394cca9c559a77bf8a065e67ba13653e2255da40fead74973ac6ea3d2f11b8c6` |
| 3 | [`arxiv-2304.14167-run5f.zip`](../arxiv-2304.14167-run5f.zip) | 934 | [Stage 3](#stage-3) · Corrected run five | `4635ff20805954dffe811399cf1b63f1a69f21c51758cf4093b40904f226a48a` |
| 4 | [`arxiv-2304.14167-run5-712-addendum.zip`](../arxiv-2304.14167-run5-712-addendum.zip) | 949 | [Stage 4](#stage-4) · Degree eleven, profile 712 | `f602c5394043c36e7c974c6efa72ed5970a01929cfc3e9b46ccf902da96ae4c1` |
| 5 | [`arxiv-2304.14167-run6c.zip`](../arxiv-2304.14167-run6c.zip) | 1,067 | [Stage 5](#stage-5) · End of degree eleven and first combined census | `92e36040e400b1870e262251ccd78be37f197621661298f25d2c2c3f56b260d3` |
| 6 | [`arxiv-2304.14167-run7n.zip`](../arxiv-2304.14167-run7n.zip) | 1,438 | [Stage 6](#stage-6) · Corrected parity cases | `fba44130a49cccb74bbcf40f7b882bfee0f9f9bc1ea93c3f4c77dfffb7a462af` |
| 7 | [`arxiv-2304.14167-run8n.zip`](../arxiv-2304.14167-run8n.zip) | 2,164 | [Stage 7](#stage-7) · End of degree six | `2be8c98728ef1444a7f2dd6fc3d4c1f17dfff88cfbec933963713f186a237af2` |
| 8 | [`arxiv-2304.14167-run9p.zip`](../arxiv-2304.14167-run9p.zip) | 3,139 | [Stage 8](#stage-8) · End of degree eight | `c5fd5591537cd4e13a3350b4acdd7578e71abd8d22cf56711ba8ed6afb957421` |
| 9 | [`arxiv-2304.14167-run10u.zip`](../arxiv-2304.14167-run10u.zip) | 4,050 | [Stage 9](#stage-9) · End of degree seven | `bcae47e8bae23d3507d89abe357273434c53ec847785c1dd6c2f412b8b370e88` |
| 10 | [`arxiv-2304.14167-run11t.zip`](../arxiv-2304.14167-run11t.zip) | 4,989 | [Stage 10](#stage-10) · The next 33 degree-nine profiles | `25727b307bfb6f7b1b7d0ce45f24e2946a1b172aa88d827c8c3535650b69a243` |
| 11 | [`arxiv-2304.14167-run12m.zip`](../arxiv-2304.14167-run12m.zip) | 5,908 | [Stage 11](#stage-11) · The final 25 degree-nine profiles | `02e199fa7f9cc151650ad721df9c94c0cc1e03a9561284e18353aab21556959a` |

## Prepare a fresh directory

Use Bash on macOS with Python 3.10, NumPy, SciPy and clang++ supporting C++17, signed `__int128` and `-dynamiclib`. The packaging check used Python 3.10.2, NumPy 1.22.1 and SciPy 1.7.3. Keep Python and C++ assertions enabled. Leave `SAMPLE` and `NDEBUG` undefined. Allow about 1.57 GB for extraction plus several GB for intermediate files. Run the checks serially with one numerical thread. The full calculation consists of many separate jobs and can take hours.

Run the following blocks in the same Bash session. The first block verifies the manifest before creating a new working copy. Run it in a clean Bash session without custom Python module paths or compiler flags. Stop on a checksum failure, assertion, missing row, unexplained error or unexpected exit. Keep the original ZIP files unchanged. Some commands intentionally replace data or logs in the working copy.

~~~bash
set -e
unset PYTHONOPTIMIZE PYTHONPATH
set -o pipefail
cd "$HOME/maths/lefttosolve"
base="$PWD/notes/arxiv-2304.14167"
shasum -a 256 -c "$base/r12/SHA256SUMS"
work=$(mktemp -d "$PWD/notes/berger-mani.XXXXXXXX")
echo "Fresh working directory $work"
nice -n 10 python3 -B - "$work" <<'PY'
import hashlib, pathlib, shutil, sys, zipfile
root = pathlib.Path(sys.argv[1])
runs = "4d 4e-addendum 5f 5-712-addendum 6c 7n 8n 9p 10u 11t 12m".split()
seen = set()
for run in runs:
    with zipfile.ZipFile(f"notes/arxiv-2304.14167-run{run}.zip") as z:
        for member in z.infolist():
            path = pathlib.Path(member.filename)
            assert not path.is_absolute() and ".." not in path.parts
            dest = root / path
            dest.parent.mkdir(parents=True, exist_ok=True)
            with z.open(member) as src, dest.open("wb") as out:
                shutil.copyfileobj(src, out)
            seen.add(path)
        print(run, len(z.infolist()), len(seen))
assert len(seen) == 5908
digest = hashlib.sha256()
for path in sorted(seen, key=str):
    h = hashlib.sha256()
    with (root / path).open("rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    digest.update(f"{h.hexdigest()}  {path}\n".encode())
assert digest.hexdigest() == "2ade44ac2be3ea392207098208fc68cbf8cdf1643361fb5a95cdbff1cff70067"
print("Overlay SHA-256", digest.hexdigest())
PY
cd "$work"
mkdir -p scratch logs
export TMPDIR="$PWD/scratch" CLANG_MODULE_CACHE_PATH="$PWD/scratch/clang"
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
export PYTHONDONTWRITEBYTECODE=1
python3 -B -c 'import numpy, scipy, sys; assert __debug__; print(sys.version, numpy.__version__, scipy.__version__)'
~~~

The overlay digest above hashes the sorted list of extracted file digests and relative names, with two spaces before each name and one LF after it. Check it before generating intermediate files. The only changed file at a previously used path is `s9mix/NOTES.md` in run7n. Use the later copy where names coincide.

## Quick check of the archived results

Run this before any numerical replay. The first two commands save a reference copy and regenerate the coverage table. The comparison fails if the keys or their first registration stages differ.

~~~bash
cp r12/coverage.csv scratch/expected.csv
PYTHONPATH=. nice -n 10 python3 -B r12/census.py --complete --write
cmp scratch/expected.csv r12/coverage.csv
PYTHONPATH=. nice -n 10 python3 -B r12/table.py --complete
python3 -B - <<'PY'
from pathlib import Path
from csv import reader
with open("r12/coverage.csv") as f:
    rows = reader(f)
    assert next(rows) == ["k","m","c","a","first_inventory"]
    data = [tuple(map(int,row)) for row in rows]
assert len(data) == len({r[:4] for r in data}) == 525
for stage in (11,12):
    entries = [line.split() for line in Path(f"r{stage}/checked").read_text().splitlines()]
    want = {f"{m}{c}{a}" for k,m,c,a,t in data if t == stage and k == 9}
    assert len(entries) == len(want) and {r[0] for r in entries} == want
    assert all(Path(r[2]).is_file() for r in entries)
    print(f"Run {stage} matches {len(entries)} degree-nine profiles")
PY
~~~

Expect four empty missing lists. Each row gives the cumulative number of profiles, indexed by degree. The keys are `(k,m,c,a)` as defined in the draft. In the degree-nine packages a three-digit name records `m,c,a` in that order.

| Through archive | Degree 6 | Degree 7 | Degree 8 | Degree 9 |
|---|---:|---:|---:|---:|
| 6c | 27 | 15 | 77 | 55 |
| 7n | 37 | 31 | 93 | 76 |
| 8n | 71 | 74 | 97 | 85 |
| 9p | 71 | 93 | 148 | 105 |
| 10u | 71 | 105 | 148 | 143 |
| 11t | 71 | 105 | 148 | 176 |
| 12m | 71 | 105 | 148 | 201 |

The final sum is **525**. The run 12 summary in stage 11 alone must give **25 profiles, 1,854 lists, 2,051 bounds and 15,692,396,052 evaluations**. Repeated evaluations count each time a case is subdivided. The separate totals for degrees ten and eleven are 265 and 341. They are checked in stages 1–5 and do not appear in this census.

## Build prerequisites for the later stages

Do this once after extracting everything. The run12m stack contains the missing `r9u/plus` and `r9four/fast` sources. Several verification imports load native libraries even when using saved coefficients. The following block includes the carry library required by degree seven, profile 422, and tests the imports and the 72-list inventory for profile 412. Subsequent build commands may rebuild the same libraries.

~~~bash
bash r12/imports.sh
for f in r10/bell r10/slow r10/pot r10/root r10marks/post r10four/canon r10four/carry r9six/labels
do
    nice -n 10 clang++ -std=c++17 -O3 -fno-modules -dynamiclib "$f.cpp" -o "$f.dylib"
done
PYTHONPATH=. nice -n 10 python3 -B -c 'import r10.replay, r10.cover12, r10four.replaylow'
PYTHONPATH=. nice -n 10 python3 -B -m r10.cover12
~~~

Expect `inventory 42 47 11 41` and the five coverage lines for 46, 47, 53, 65 and 71. The 42 prior lists and 30 remaining lists are distinct. The other numbers count checks and branches. The numerical steps for 412 are in stages 8 and 9.

## Numerical replay

The sections below consolidate the archived command sequences. Older counts describe the point reached in that stage. A later section may finish the cases left by a partial check. Read the expected counts even when an executable exits successfully. Save standard output and standard error separately if logging. Keep redirections inside the commands intact, including those that write intermediate tables. The recorded coefficients suffice throughout. Omit all optional searches and training modes.

<a id="stage-1"></a>

## 1. Base calculation through run four

Archived instructions in run4d · `REPLAY.md`

The older table `c215` is needed in the root directory for the odd degree upper bounds. The actual multiplier table is cfix. At the sole difference, key 207, c215 gives 1600 and cfix gives 1582. Fixed-ratio scores for degree five may use the larger c215 value to bound the actual score from above. Keep both files as supplied.

Python 3.10, clang++ with C++17 and __int128, and the existing NumPy and SciPy environment were used. Do not disable assertions. The standalone Python verifiers for the dual certificates require no optimization calls, although some import the optimization library. Only the optional regeneration steps use the optimizer. Do not run verification jobs concurrently on a small machine. Several individual checks take minutes and the entire collection takes much longer. Read the final lines of each verifier and check that no failure is reported. Some checkers produce a stream of candidate rows as output rather than a pass indicator.

Build the named programs from the archive directory. The names ending in .cpp include some headers that are implementation files. In particular, keep the output executable name for small100.cpp different from the data file small100.

~~~bash
for stem in c42 tr215 fourfast planebound specialT specabs mixed2 hard2 twoR smallm3 hard3 oddunit plan5 plan5a test5 fastblocks rank neg450 ext4 rem2 gather3 unit3 apsmart odd4 low4 drank low115 low160 arank aunit prank orank
do
  clang++ -O3 -std=c++17 "$stem.cpp" -o "$stem" || exit 1
done
clang++ -O3 -std=c++17 small100.cpp -o gen100
~~~

### Ground set, tails and degree four

The tail majorants and count lists are insensitive to the pair revision. The reference tests on same-residue sets cannot encounter 2:7. For Python checks reading the hardcoded table name, create a separate directory with the corrected table under that name.

~~~bash
./c42 42 <cfix
./tr215 <c215
python3 configs.py
python3 verify215.py
python3 units12.py
python3 twelve215.py
./fourfast <cfix
./planebound 800 61 >planeexceptions
./specialT
./specabs
./mixed2 <cfix >fixedmix
(cat cfix; grep '^H' fixedmix) | ./hard2
./twoR <cfix
./gen100 >small100
./smallm3 <cfix >fixedm3
(cat cfix; grep '^H' fixedm3) | ./hard3
mkdir -p fixed
cp *.py fixed/
cp cfix fixed/c215
cp fixedm3 fixed/m3log
(
  cd fixed || exit 1
  for name in one215 common nondouble noncheck seven sevencheck special m2cert doubleR m3big hard3
  do
    python3 "$name.py" || exit 1
  done
)
~~~

### Degree five

The computations for the unique unit, five units and two units use the following sequence. Keep the first six columns of E5a for the comparisons. Its diagnostic decimal field in the original run had the wrong coefficient and is unused. The original case lists and dual certificates are included to facilitate checking before running lengthy generators.

~~~bash
./oddunit 400 3
python3 k5verify.py
./plan5 1100 >E5
./plan5 1800 1101 >E5b
./plan5a 1800 >E5a
python3 gen5.py
./test5 test5x4 test5x5 <c215
python3 gen10.py
python3 reduce10.py
./test5 reduced4 reduced5 <c215
./fastblocks <c215
python3 addex.py
./test5 add4 add5 <c215
python3 rank.py
./rank <c215
./neg450 800 3 >neg450log
python3 basebound.py
python3 cert2.py
python3 m2create.py
./ext4 m2bases 2 <c215
python3 verifyblocks.py
cut -d' ' -f1-3 bremain >bremain3
./rem2 <c215
~~~

For three units use the following. The standalone file heavy4 is the sorted collection of primitive quadruples given by pairs of distinct entries in heavy.D at unit keys. The snippet checks the supplied file.

~~~bash
python3 select3.py
python3 gather3.py
./gather3 <input3 >m3bases
./ext4 m3bases 2 <c215
python3 - <<'PY'
from heavy import *
assert {norm((a,b,x,y)) for (a,b),S in D.items() if a*b%3 for x,y in combinations(S,2)} == {tuple(map(int,row.split())) for row in open("heavy4")}
PY
./ext4 heavy4 3 <c215
./unit3 1800 101 >u3exc
python3 apbad.py
python3 apcases.py
python3 refineap.py
./apsmart <c215
~~~

For four units, the following covers the cases in the draft. The later four-unit checks in this stage finish the cases left here. Each rank verifier takes c215 on standard input and reads its own named plane data in the working directory. The generators write those files. The skipped rank tests in the LP verifiers are counted as geometric cases and receive independent sweeps.

~~~bash
./odd4 1800 >E4odd
python3 odd4.py
./ext4 o4u 2 <c215
./ext4 o4m 3 <c215
./test5 /dev/null o5 <c215
./low4 1600 3 >low4data
python3 dverify.py
python3 drank.py
./ext4 dbaseu 2 <c215
./ext4 dbasem 3 <c215
./drank <c215
./low115 4100 3 >lo115b
./low160 2050 3 >lo160
python3 arank.py
./test5 /dev/null apts <c215
./ext4 abaseu 2 <c215
./ext4 abasem 3 <c215
./arank <c215
./aunit <auplanes >aextra
./ext4 aextra 2 <c215
python3 qodd.py
python3 podd.py
./ext4 pbaseu 2 <c215
./ext4 pbasem 3 <c215
./prank <c215
python3 overify.py
./ext4 obaseu 2 <c215
./ext4 obasem 3 <c215
./orank <c215
./test5 /dev/null opts <c215
~~~

Use the supplied coefficient lists with verifyblocks.py, dverify.py and overify.py. Regeneration may select different coefficients.

Continue in the same working directory with test5 and ext4 from the first build.
~~~bash
python3 verify11.py
clang++ -O3 -std=c++17 plane11.cpp -o plane11
./test5 /dev/null pt11 <cfix
./ext4 qu11 2 <cfix
./ext4 qm11 3 <cfix
./plane11 <cfix
~~~
cert11 contains the 708 coefficient lists. The optional argument build replaces it using the optimizer. The verifier uses verify11.py, planes11.py, joint3.py, ofirst.py and their run-two dependencies. The ordered columns are the two Z inequalities, two inequalities per unit pair in lexicographic order, then triples in lexicographic order with two inequalities for fixed moments, none for the remaining forced additive triples, and one lower bound otherwise. Equalities use upper then lower. For each node visit the set of exceptions sorted lexicographically as in the verifier, depth first, skipping canonical nodes already seen. The integer output counts are in verify11.log and check11log.

For the second derivative lemma run
~~~bash
clang++ -O3 -std=c++17 stepopt.cpp -o stepopt
./stepopt 3 10000 80 32000 16 >opt80.replay
cmp opt80.replay opt80
~~~

For degree five with two or three odd units and an even multiple of three, use the following commands in this folder. All certificates are data. The optional search programs plan20.py and plan30.py are not required, and running them will replace d20cert and d30cert. The replay materializes large intermediate equation lists. Delete regenerated scratch files only after comparing results. Use the original c215 where loaded by the Python code and cfix on the direct sweeps.
~~~bash
clang++ -O3 -std=c++17 a20.cpp -o a20
for k in 20 30; do
  ./a20 <a${k}in >a${k}out
  python3 replay${k}.py
  grep -Fx '[]' missing${k} || exit 1
  clang++ -O3 -std=c++17 r${k}.cpp -o r${k}
  if [ "$k" = 20 ]; then o=3; else o=7; fi
  ./r${k} "$o" <r${k}in
  ./test5 /dev/null pt${k} <cfix
  ./ext4 qu${k} 2 <cfix
  ./ext4 qm${k} 3 <cfix
  python3 loss${k}.py
  clang++ -O3 -std=c++17 f${k}.cpp -o f${k}
  ./f${k} <cfix
done
~~~
The plane checkers must be run with NO argument. Any nonzero argument is a training mode that skips tests and is not a proof. Preserve slopes20 and slopes30. The column order is MKeys in design20.py and design30.py. Each d*cert row stores the rational equation system, the bound level, then pairs (coefficient, column index) with zero-based indices into forms expanded in its generation order. Both signs of an exact value are emitted upper first. See the paper for normalization and coverage. The stepopt.cpp main is renamed in files using only fast, so its return value is unused.

For the .05 refinement use
~~~bash
clang++ -O3 -std=c++17 strong.cpp -o strong
./strong 3 26000 50 80000 20 >opt50.replay
cmp opt50.replay opt50
~~~

For three odd units plus an odd multiple of three (31), compile without SAMPLE or NDEBUG and use no training argument. This is the final list, including the supplemental 207 node checks. The original auxiliary computation used 6705 rows plus 114 rows, with those outputs concatenated after shifting the latter row indices by 6705. The combined a31in suffices. The resulting a31out should have 316785 rows. Use the files reg31, state31, smoothin, and both opt80 and the earlier triple tables. The sampled programs and numerical slope selection are not needed.
~~~bash
for name in auxplane r31 fast31; do
  clang++ -O3 -std=c++17 "$name.cpp" -o "$name" || exit 1
done
./auxplane <a31in >a31out
./auxplane <smoothin >smoothout
python3 replay31.py
grep -Fx '[]' missing31 || exit 1
./r31 23 <r31in
./test5 /dev/null pt31 <cfix
./ext4 qu31 2 <cfix
./ext4 qm31 3 <cfix
python3 loss31.py
./fast31 <cfix
~~~
The r31in stream starts each new stored set of exception rows with its negative size. Each other record contains a positive count, two base rows and that many indices of stored sets. The mask 23 has bits 0,1,2,4. In fast31log the progress indicator W counts planes passing the smallplane test. The last four lines give the final totals.

### Short relations and basis of coordinates

The full run-three inputs are included in run4d. The table in ranktwo.py checks the first short-relation bound independently of all degree-five parity programs. The checks in clump.py and basis.py give the additional basis bounds. Only the optional argument build to basis.py regenerates pbcert. The checker itself uses rational coefficients and needs no optimization call.

~~~bash
python3 ranktwo.py
python3 clump.py
python3 basis.py
~~~

### Counts by residue and parity at degrees six through eleven

Run the earlier small100, lo115b and low4data verifications as well. The odd-list energy calculation confodd.py is imported by the scripts below. Regenerating DA10 takes roughly half a minute. The auxiliary table uses the same compiled program as the 31 calculation. The only optional optimization mode for other.py or flat.py is a second argument after the degree. Omit that argument for replay. The last output line gives the degree, total number of count classes, number certified by the profile test, largest certified upper bound and list of successes in order (m,c,a).

~~~bash
cp DA10 DA10.original
python3 l10.py
cmp DA10 DA10.original
clang++ -O3 -std=c++17 auxplane.cpp -o auxplane
./auxplane <aodd10 >oa10
python3 tenodd.py
for k in 6 7 8 9 10 11; do python3 other.py "$k" || exit 1; done
for k in 7 9; do python3 flat.py "$k" || exit 1; done
~~~

ocert files correspond to other.py, fcert to flat.py. The case keys are (a,b,c,e,mode) with mode zero for no split, one for distinct 3-adic valuations among the nonunits and two for a single nonunit valuation. The two conditional upper bounds are combined by maximum. The aggregate table in part10.md excludes the extra all-odd case from the count 245.

### Incremental verification above 42

After c42.cpp, the degree bounds below five and above eleven are used. For each new maximum the executable checks only tuples containing that maximum. Use cfix throughout. The atom counts, numbers of visited nodes and minimum visited slacks are listed in increment.md and the inc*log files.

~~~bash
clang++ -O3 -std=c++17 inc.cpp -o inc
clang++ -O3 -std=c++17 tight.cpp -o tight
for n in 43 44; do ./inc "$n" <cfix || exit 1; done
for n in 45 46 47 48 49 50; do ./tight "$n" <cfix || exit 1; done
~~~

For a separate exact integration of the minimum visited witnesses in the saved logs, run the following check. It covers only the witnesses.

~~~bash
python3 witness.py 50
~~~

Each separate run used less than ten minutes on the original machine. The executable upper input limit of 52 is not a verification claim. Only the explicitly listed sizes were checked.

### Run four

In the working directory with verified DA10, dual215, and cfix, run these with assertions enabled.

~~~bash
python3 dyadic4.py
python3 mixedgrid4.py
python3 mixcheck4.py
~~~

The first and last commands check dycert4 and mixcert4. Comparing with d4log and mc4log is optional. To search again for the dual coefficients add gen to those two Python commands in a scratch copy. The scripts import the first part of other.py and use its existing imports. Verification of the supplied integer rows does not use an optimizer. The grid computation reads no saved table.

For all-unit cases with a=4,5,6 run the following. The first regenerates the 25 laws and checks olaw4. The second replays 31 integer certificates named certanc followed by a,d,h and, at 521, low or high. Leave all dependencies in the same working directory.

~~~bash
python3 tightodd4.py
python3 checkallanc4.py
~~~

The integer replay needs finalanc4.py, the prefix of liftB.py, cro4.py, dyadic4.py and the earlier dependencies. The numerical search programs ancb4.py, ancplus4.py and solveodd4.py are optional only. The coefficient files in this archive already suffice.

### Four odd units, even nonunit in degree five

Use the same working directory as steps above, with the run-three inputs including opt50 and all earlier moment tables, and compiled auxplane and ext4. Keep assertions enabled, including in C++. The code uses C++17, signed __int128 and a 64-bit long long. All commands below are local calculations. The source files named .h are included literally. The compiler may warn about no explicit return at the end of the unused main from red2.cpp.

~~~bash
python3 checkstat40.py
./auxplane <smooth5in >smooth5out
python3 new50.py
cp hv40 hu40
cp pv40 pu40
for stem in gr40 g350 r50 planestat40 cross40 prune40 planeck40 pp40 last40 r9
do
  clang++ -O3 -std=c++17 "$stem.cpp" -o "$stem" || exit 1
done
./gr40 >b40
./r50 statem40 <b40 >rfeat40
python3 addapply.py
./auxplane <au9in >au9out
python3 nine40.py
./r9 15 <r9in
./ext4 qu9 2 <cfix
./g350 <b40 >c40
./planestat40 <c40 >cf40
./prune40 <cf40 >negpts40 2>pfinal40
cat pfinal40 pl9 | ./planeck40 >pcrest40b
./pp40 >ppoints40
./planestat40 <pb40 >badpb40
./cross40 1 0 <pb40 >xp40
./planeck40 <badpb40 >pxpb40
for i in {0..19}
do
  ./cross40 20 "$i" <c40 >"xc$i" || exit 1
done
cat xc{0..19} negpts40 pcrest40b ppoints40 xp40 pxpb40 pt9 | ./last40
~~~

Run the brace expansions under Bash. One cross40 shard took roughly 20 seconds. The whole twenty-shard traversal took several minutes. Check all exits, counts and assertions. addapply.py deliberately prints nine rank-two exceptions, which are the input of nine40.py. The ids must agree with that list. r9 should report 249830 inputs and zero mixed bases. The redirections capturing stderr from prune40 are part of the calculation. No special compiler optimizations that disable assertions are appropriate. The archive includes coefficient rows, and no training stage is required.

### Two odd units, two even units and an odd multiple of three in degree five

Continue with the earlier data in this archive. Run commands under bash or zsh. Use Python 3, NumPy and SciPy for imports, plus C++17 with signed __int128. Assertions must stay enabled. Run one stage at a time and check the exit status of every executable. No optimizer is called by this replay. Allow several GB of local scratch disk. Intermediate tables can be removed after later stages have finished. The subgroups A,C,B,D,E,F,G are ordered for duplicate removal.

~~~bash
set -e
set -o pipefail
python3 checkstat21.py
./auxplane <smoothin >smoothout
./auxplane <smooth5in >smooth5out
for x in red2 rank21 exclude21 aux21 fused21 retry21 fallback21 speedfallback21 speedblock21 tdirect21 tend21
do
  clang++ -O3 -std=c++17 "$x.cpp" -o "$x"
done
./auxplane <staold21in >staold21out
python3 event21.py
./rank21 init <init21a
./red2 2 <second21a >praw2a
python3 sat2a.py
prev=()
for t in A C B D E F G
do
  bash prepare21.sh "$t" "${prev[@]}"
  ./aux21 <"Q$t" >"T$t" 2>"L$t"
  prev+=("$t")
done
python3 confirm21.py
python3 fetch21.py A A
./rank21 A <tree21_A
cat planesinit planesA | ./fused21 badA >hardA 2>passAlog
prev=(A)
for t in C B D E F G
do
  prev+=("$t")
  bash go21.sh "$t" "${prev[@]}"
  bash do21.sh "$t"
done
for t in A C
do
  ./retry21 "remain$t" <"bad$t" >"more$t" 2>"retry${t}log"
  python3 splitquery.py "$t"
  ./fallback21 <"small$t" >"far${t}new" 2>"fall${t}newlog"
  ./speedblock21 <"block$t" >"speed$t" 2>"speed${t}log"
  bash finishAC.sh "$t"
done
for t in B D E F G
do
  bash refine21.sh "$t"
  bash finish21.sh "$t"
done
~~~

All seven giant files must be empty. The script confirm21.py checks all 83902 canonical systems occur exactly once. The data res21_* are the integer coefficient lists, stored as Python literals. No optional training step is needed. Check the generated logs against the reference logs in the expected21 directory. The first pair of batches used fallback21 and a separate extra point pass. Later batches combine these and add the derivative shortcut in speedfallback21. Both methods use the same bounds. For the initial run rank21 on init,A,C was repeated with a widened intermediate product and the resulting lists compared byte for byte. The reference counts use exact comparisons. Printed decimal slack is only diagnostic.

### Degree eleven additions in run 4d

Use the archive root with the previous data, Python, NumPy and SciPy. Leave Python assertions enabled. Run these verification commands without optimizer generation flags.

~~~bash
python3 full11.py
python3 seven11.py 11
python3 upperaudit.py
python3 energyA3.py
python3 energyP6.py
python3 testP6.py
python3 last11.py
~~~

The first two programs verify 98 all-unit rows and seven new mixed cases. Check the final seven11 row reports all seven. The next three audit the higher-hit exceptions and enumerate the two high-energy branches. Expect (1,7,49) with 15/49 and 2/49, and eleven primitive lists above 157/100. energyP6.py recreates high6set in descending order of (energy,tuple). testP6.py needs that ordering only to reproduce generation, and checks a bound below .918. last11.py checks 112 rows including the complementary low-energy branch. Logs for comparison are full11log, seven11log, p6log and last11final. The last11list rows give a,c followed by d values where the four-phase improvement is used for h=1. All results are private external computations. These additions cover 23 further count classes, leaving 159 open in degree eleven. See unit11.md, seven11.md and tenunits11.md for the argument. The last paragraph of twentyone4.md adds a clarification to the earlier degree-five check.

<a id="stage-2"></a>

## 2. Degree ten and eleven addendum

Archived instructions in run4e-addendum · `ADDENDUM.md`

Use the rows specified in `forced11.md`. Some exploratory rows fail. For zcap use only q = 2, 3, with q and a in the first two columns. For zlink use d = 3. For zfour and zdrop take only mode zero, the first row after the headers. Require each selected final value to be below one.

~~~bash
for name in remaining10 zcap11 zlink11 zfour11 zdrop11 zforced11
do
    python3 -B "$name.py"
done
~~~

<a id="stage-3"></a>

## 3. Corrected run five

Archived instructions in run5f · `HOW5.md`

For this stage use only run5f. The withdrawn 5a–5c omitted the ratio 1 to 10 for two even nonunits in the minimal layer at three. Runs 5d and 5e are superseded as well.

For the elementary audit, fixed-list checks and lower degrees, run

~~~bash
python3 lowaudit5.py
python3 verifyU5.py
python3 smaller5.py verify fixedsmct5
python3 miniver5.py
~~~

The audit includes 3920 primitive and scaled examples, all label comparisons on the grid and 27070 checks against the negative-score bound. It is a diagnostic. The arguments in the draft explain the unbounded cases. fixedsmct5 has 357 rows and minict5a has 547. The final external coverage in degrees six through nine is respectively 17, 3, 60 and 31 classes. Earlier counts in otlog6 through otlog9 use the preceding archive verifiers.

For degree eleven run each of these commands. The larger replays take several minutes apiece. They compute the integer residuals from the supplied coefficients. They do not use the numerical optimization stage.

~~~bash
python3 closed5.py hcheck5 hfour5 gs5_0 gs5_1 pcheck5 hdlb5
python3 closed5.py w5
python3 closed5.py we5
python3 closed5.py depw5 depwe5 qz5 depqz5
python3 closed5.py gridw5
python3 closed5.py gridwe5
python3 closed5.py total
python3 vten5.py 4 5
python3 noedge5.py
python3 edgefinal5.py
python3 groupverify5.py verify
python3 farverify5.py verify
python3 jointverify5.py
~~~

The first six commands check 3623 rows cumulatively. The next checks the union with the 183 earlier classes as encoded in logcounts5.old, giving 322. In particular gs5_0 and gs5_1 must be present together. The older archives contain the supporting proofs for the initial classes. The next command verifies the two further ten-unit classes by mask coverage. The commands with edge in their names cover the conditional ratio-10 split for a selected pair and require both branches, giving 325. The next two commands handle three and four even entries at the minimal three-adic level and the cumulative count reaches 330. Finally the joint calculation gives 331 of 341. The cumulative programs use file keys for earlier stages and therefore rely on all preceding verification commands passing. Short output records are included. Files for unsuccessful explorations are not needed. The generation subcommands are not replay steps.

Three further classes are covered by

~~~bash
python3 mixedcheck5.py verify 8,2,2 6,3,0
python3 ultra6.py
python3 verify901.py
~~~

The mixed check replays 60+24 and 132+180 branches respectively. The enumeration checks the stored list of 16 six-element high-energy sets. The last check replays 31 ordinary cases, two cases under the energy cap and the remaining high-energy case. The corresponding paper sections are in mixed5.md and nine5.md. The total for degree eleven is 334 of 341. The seven outstanding profiles are (6,1,2), (7,1,2), (7,2,2), (8,1,2), (9,1,2), (10,1,2), (10,1,3). The next checks reduce this list.

The next profile requires the two-unit savings for 4u and 10u in tail812.md. Use

~~~bash
python3 verify812.py
~~~

The 59 + 60 ordinary rows, one capped row and 14 forced rows plus the support test give 335 of 341.

The final nine-unit check uses the same savings. For tail912.md run

~~~bash
python3 verify912.py base
python3 verify912.py forced
~~~

This verifies 41 + 12 ordinary rows, three capped rows and 14 + 10 forced rows with mask coverage. The cumulative degree-eleven count is 336 of 341. The five profiles left are (6,1,2), (7,1,2), (7,2,2), (10,1,2), (10,1,3). This archive supersedes 5d and 5e. All run-five evidence is external to Lean.

<a id="stage-4"></a>

## 4. Degree eleven, profile 712

Archived instructions in run5-712-addendum · `HOW712.md`

~~~bash
python3 verify712.py base
python3 verify712.py forced
~~~

The first command covers 68 ordinary empty-graph rows, 129 ordinary path rows, two capped empty-graph rows and one capped path row. The second covers 11 and 9 forced rows with full support checks. The two forced sets correspond to i=j=1 with d=2 and to i=1, j=0 with d=3. Both use h=1.

Run-five evidence was collected in parts. The base command passed the first 68 and at least the first 70 of the 129 graph rows, recorded in pass712base. Concurrently reverse712.py checked all the keys, the three capped rows and at least the last 75 graph rows, recorded in revlog712. Both processes were stopped at 12:53:06 UTC for the time limit with overlap at rows 55 through 70. The two parts of the forced command were run separately, see pass712D2 and pass712D3. The two standard commands above are simpler for a full replay. remaining712.py alone only checks the masks and raw sizes.

With this supplement the external degree-eleven count is 337/341. The remaining profiles are (6,1,2), (7,2,2), (10,1,2), (10,1,3). Stage 5 checks those four profiles.

<a id="stage-5"></a>

## 5. End of degree eleven and first combined census

Archived instructions in run6c · `HOW6.md`

For the last four degree-eleven parity profiles run

~~~bash
python3 -B s612/verify.py
python3 -B s722verify.py 1
python3 -B s722verify.py 2
python3 -B s101verify.py 2 3
~~~

These cover the four profiles left after the 712 supplement. The numbers of rational rows are 94, 182, 172 and 104 respectively, plus the fixed-list and support checks. The maximum ratio is less than .999958. The first script uses fork where available to recycle memory between rows.

For the argument with one unit in degrees six through nine run

~~~bash
clang++ -O3 -std=c++17 oddtight6.cpp -o oddtight6
./oddtight6
python3 -B singlecheck6.py replay scert6
~~~

The first check uses tripleT.cpp. The second checks all 471 rows and the coverage outside the stated omissions. No refitting is necessary. The labels base, single and full in the second output correspond to the three systems in single6.md. The older counts used in the draft are from the previous replay guides. The new contributions for m=1 are 0,5,1,12.

### Revision 6b

The combined 6c archive already includes this revision. Run the following after the earlier steps, from the combined folder.

~~~bash
python3 -B parity6.py
python3 -B maint6.py replay
python3 -B verifymax6.py replay
python3 -B s89/check.py
python3 -B -m s8mix.hgen
python3 -B -m s8mix.check
python3 -B -m s9mix.everify
python3 -B -m s9mix.pverify
python3 -B prog6.py
~~~

The first three finish the one-unit cases, with 556175 one-block checks, eight marked or absence rows and 311 partner rows. They use the doubled translate at the doubled time. Only empty individual mark lists are passed to the base routine of single6.py. The other profiles are covered by the three all-unit files, 202 degree-eight mixed rows and 112 plus 223 degree-nine rows. The last command summarizes the sets using saved logs, after successful verification. Counts through this revision are 21,15,70,53 in degrees six to nine and all 341 at eleven.

#### Run 6c

Continue with these commands. Run 6c replaces both 6a and 6b.

~~~bash
python3 -B colverify6.py replay
python3 -B s89/check82.py
python3 -B -m s8mix.check2
python3 -B -m s9mix.tverify
python3 -B prog6c.py
~~~

There are 324, 25, 139 and 816 further rational rows, respectively. The profile counts at this point are 27, 15, 77 and 55. The score lookup uses the base cfix throughout.

<a id="stage-6"></a>

## 6. Corrected parity cases

Archived instructions in run7n · `HOW7.md`

~~~bash
python3 -B base7.py replay
python3 -B oddmain7.py replay
python3 -B -m s8mix.check3
python3 -B -m s8mix.check4
python3 -B -m s9mix.odd
python3 -B -m s9mix.extras.odd6
python3 -B s89/j99/verify.py
~~~

Use cfix. Files starting r7 are logs. These checks use external arithmetic only. The cumulative count follows at the end of this stage.

For (3,3,3) in degree nine run

~~~bash
python3 -B -m s9mix.extras.audit
python3 -B -m s9mix.extras.verify 3
~~~

The corrected version has 98 rows. Discard any preliminary 104-row computation.

Continue the verification in degrees eight and nine with

~~~bash
python3 -B s89/j91/verify.py
python3 -B -m s8mix.check6
python3 -B -m s9mix.extras.verify2
~~~

For the new degree-seven blocks, second pair of degree-eight supplements and odd-unit degree-nine checks run

~~~bash
python3 -B full7.py replay 0 1
python3 -B full7.py replay 2 1
python3 -B third7.py replay
python3 -B fourth7.py replay
python3 -B -c 'from s8mix.check6 import replay; replay("cert7a")'
python3 -B -m s8mix.check7
python3 -B -m s9mix.extras.mverify
~~~

Use the corrected r7thirdcorr with one-phase bounds rescaled as in the draft. The fourth7 replay already includes the correction.

Phase grids, additional dyadic projection and the three-unit case follow.

~~~bash
python3 -B vgrid7.py replay 0
python3 -B vgrid7.py replay 2
python3 -B compv7.py replay
python3 -B -m s8mix.check8
python3 -B -m s8mix.check9
python3 -B -m s8mix.check11
python3 -B -m s9mix.extras.verify31
~~~

Odd higher entry refinements in degree seven

~~~bash
python3 -B when7.py replay
python3 -B when07.py replay
python3 -B when14.py replay
~~~

Mandatory supplement to when7 and when07. Run the following. This replaces run7e, where the smaller neighbors of 4 and 8 with denominator five were missing from the coverage.

~~~bash
python3 -B retro7.py replay
python3 -B -m s9mix.extras.verify21
~~~

The first command checks 14 additional branches, and the second checks the extra mixed degree-nine profile (3,2,1).

For the additional 365, 405 and 204 rows run

~~~bash
python3 -B chain7.py replay
python3 -B chain37.py replay
python3 -B -m s9mix.extras.verify62
~~~

To complete the two-unit calculations and replay the further degree-eight and degree-nine additions, use the commands below sequentially. The first command is an extra direct histogram comparison. The next six are all required for (7,2,0,2).

~~~bash
python3 -B checkhist7.py
python3 -B main20.py replay
python3 -B e20.py replay 1
python3 -B col20.py replay 1
python3 -B col20.py replay 2
python3 -B col20.py replay 3
python3 -B col20.py replay 4
python3 -B -m s8mix.check12
python3 -B -m s8mix.check15
python3 -B -m s9mix.extras.verify51
python3 -B -m s9mix.extras.genericcheck 4 1
python3 -B s89/j92/verify.py
~~~

For (6,3,3,3) run both of the first two commands below. The last checks (8,3,1,2).

~~~bash
python3 -B obrun6.py replay
python3 -B apfinish6.py replay
python3 -B -m s8mix.check16
~~~

The next five commands cover degree six with three units and (c,A) equal to (1,3), (2,3), (3,1), (3,2) and (3,0) respectively. The next four are the mixed degree-eight and degree-nine supplements.

~~~bash
python3 -B ptverify6.py 1
python3 -B ptverify6.py 2
python3 -B pall6.py replay 31
python3 -B pall6.py replay 32
python3 -B apend6.py replay
python3 -B -m s8mix.check17
python3 -B -m s9mix.extras.check331 3 1
python3 -B -m s9mix.extras.verify626
python3 -B -m s9mix.extras.verify454
~~~

The first of the following checks (8,5,3,0). The second verifies partial regions of (8,8,0,8), excluded from the completed profile count.

~~~bash
python3 -B -m s8mix.check20
python3 -B s89/j88/verify.py
~~~

For three units and two odd nonunits in degree six, the three additional parity checks are

~~~bash
python3 -B multig6.py replay 0
python3 -B multig6.py replay 1
python3 -B multig6.py replay 2
~~~

The centered triple range used in the new degree-six checks can also be tested against the complete small100 list from the earlier archive.

~~~bash
python3 -B triple7range.py
~~~

For (6,3,1,1) the first script independently enumerates the orientation and residue choices. The second checks all 54 bounds, including the two choices of a nonunit source.

~~~bash
python3 -B orient6.py
python3 -B flexfit6.py replay
~~~

Partial (6,3,1,0), excluded from the count. Run all three together.

~~~bash
python3 -B pre610.py
python3 -B onlytest6.py replay
python3 -B start610.py replay
~~~

~~~bash
python3 -B progress7.py
~~~

<a id="stage-7"></a>

## 7. End of degree six

Archived instructions in run8n · `HOW8.md`

For (6,3,1,0) first run the three partial checks at the end of stage 6. The additional 24 rows are checked by the following commands. The first checks the two unbranched nonunit-source rows and nine unit-source rows. The second checks the two branched nonunit-source rows by six subcases each. The last checks the remaining three equivalent unit-source rows by one representative.

~~~bash
python3 -B left610.py replay 0 1 4 5 6 7 8 9 10 11 12
python3 -B mix8.py replay
python3 -B force8.py replay
~~~

The files under r8root with "rep" in the name give local replay logs. The hunt is only an exploratory search, independent of the verification.

More degree six and seven profiles. The first command passes all 24 rows with no missing branches and no graph needed.

~~~bash
python3 -B bulk8.py replay 0 1
python3 -B r8seven3/replay.py 43
python3 -B r8many/verify510.py
~~~

For (6,3,0,2) the unrestricted and no-edge part except for the zero nonunit list is rem8. The unit-source and nonunit-source checks on all split rows use forceall8 and nonunit8. The zero list exception is z02. For (6,3,1,2) replay12 covers the exceptional row except for unit sources, which are included in forceall8.

~~~bash
python3 -B rem8.py 0 2
python3 -B forceall8.py replay 0 2
python3 -B nonunit8.py replay 0 2
python3 -B z02.py replay
python3 -B rem8.py 1 2
python3 -B forceall8.py replay 1 2
python3 -B nonunit8.py replay 1 2
python3 -B replay12.py
~~~

For the entire four-unit block in degree six use the first two commands below. These include the earlier individual four-unit checks. The next commands verify further degree-seven profiles and the worker 3 supplements, all included here.

~~~bash
sh r8six4/replay.sh
python3 -B -m r8six4.audit
python3 -B r8seven3/replay.py 03 40 41 02 13
python3 -B w3a/replay4.py
python3 -B w3a/auditpairs.py
python3 -B w3b/evenrun.py 8 6
python3 -B w3c/replayc.py
python3 -B w3d/replayd.py
~~~

For the last three-unit profile in degree six use the following. The first three commands omit only the zero residue exception. nap8 uses the earlier opt50 list. end03 verifies the two special bounds, 61 coarse rows, then 32 refined rows. It reads aph8 and refaph8 as modules, using the grid routines from r8seven3. Use the top-level driver end03 for this calculation.

~~~bash
python3 -B rem8.py 0 3
python3 -B forceall8.py replay 0 3
python3 -B nonunit8.py replay 0 3
python3 -B nap8.py
python3 -B end03.py replay
~~~

For the next degree seven and eight profiles run

~~~bash
python3 -B r8seven3/replay.py 23
python3 -B r8many/verify520.py
python3 -B w3e/replaye.py
~~~

For all five-unit profiles in degree six run the following. The audit runs last.

~~~bash
nice -n 10 sh r8six5/replay.sh
~~~

The six even units and odd nonunit in degree seven require a C++17 compiler with signed 128-bit integers, followed by the rational price checks.

~~~bash
nice -n 10 clang++ -std=c++17 -O3 r8many/parity610.cpp -o r8many/p610
nice -n 10 r8many/p610
nice -n 10 python3 -B r8many/verify610.py
~~~

Six units in degree six use the following combined replay and auxiliary audit.

~~~bash
nice -n 10 sh r8six6/replay.sh 1 2 3 4 5 6
nice -n 10 python3 -B -m r8six6.audit
~~~

Further degree-seven replays and (9,4,1,4) from worker three follow.

~~~bash
nice -n 10 python3 -B r8seven3/replay.py 33 42 31 32 12 21 10 20
nice -n 10 python3 -B -m r8z.replay 01 14
nice -n 10 python3 -B w3f/replayf.py
nice -n 10 python3 -B w3f/checkcrt.py
~~~

For the 39+15+2 rows at (7,4,0,3) run

~~~bash
nice -n 10 python3 -B -m r8z.full03
~~~

These finish the three-unit profiles in degree seven.

~~~bash
nice -n 10 python3 -B r8seven3/replay.py 11 22 30
~~~

For (7,4,3,3) and (9,4,3,4) use

~~~bash
nice -n 10 python3 -B -m r8seven4.replay 3 3
nice -n 10 python3 -B w3g/replayg.py
nice -n 10 python3 -B w3g/inspectpairs.py
~~~

For (7,4,1,0) use both main and coincidence checks. The additional direct comparison uses exact phases. For (7,4,3,1), (7,7,0,1) and (9,4,2,4) use the following commands.

~~~bash
nice -n 10 python3 -B -m r8z.full10
nice -n 10 sh r8z/double.sh replay
nice -n 10 python3 -B -m r8z.audit10
nice -n 10 python3 -B -m r8seven4.replay 3 1
nice -n 10 clang++ -std=c++17 -O3 r8many/parity701.cpp -o r8many/p701x
nice -n 10 r8many/p701x
nice -n 10 python3 -B r8many/v6o.py
nice -n 10 python3 -B r8many/verify701.py
nice -n 10 python3 -B w3h/replayh.py
nice -n 10 python3 -B w3h/checknew.py
~~~

For the five-unit profiles with two even nonunits and at least three odd units and both remaining all-odd-unit profiles use

~~~bash
nice -n 10 python3 -B r8seven3/replay5.py 543
nice -n 10 python3 -B r8seven3/audit5.py
nice -n 10 python3 -B -m r8u.replay 15 25
~~~

For (7,5,2,4), (7,6,1,6), (7,6,0,1) and (9,4,4,4) use the following commands.

~~~bash
nice -n 10 python3 -B -m r8u.replay 24
nice -n 10 python3 -B -m r8v.replay 16
nice -n 10 python3 -B r8many/verify601.py
nice -n 10 python3 -B w3i/replayi.py
nice -n 10 python3 -B w3i/checkdouble.py
~~~

For (7,5,1,4) and (7,5,0,2) run

~~~bash
nice -n 10 python3 -B -m r8u.replay 14
nice -n 10 python3 -B r8seven3/small5.py 2
~~~

For (7,4,3,4) and (7,5,0,1) use

~~~bash
nice -n 10 python3 -B -m r8seven4.partial 34full
nice -n 10 python3 -B r8seven3/partial1.py
nice -n 10 python3 -B r8seven3/notens1.py
nice -n 10 python3 -B -m r8u.fixed replay
~~~

For (7,5,2,1) run

~~~bash
nice -n 10 python3 -B -m r8u.final2 base 21
nice -n 10 python3 -B -m r8u.final2 more 21
~~~

For (7,5,2,3) run

~~~bash
nice -n 10 python3 -B -m r8u.final2 base 23
nice -n 10 python3 -B -m r8u.final2 more 23
~~~

For (9,3,2,0) and (9,3,1,0) use

~~~bash
nice -n 10 python3 -B w3j/replayj.py
nice -n 10 python3 -B w3j/checkev.py
nice -n 10 python3 -B w3k/replayk.py
~~~

For (9,3,4,0) run

~~~bash
nice -n 10 python3 -B w3l/replayl.py
nice -n 10 python3 -B w3l/checkl.py
~~~

For (7,5,2,2) run the first line. The second checks sample phases for the three common root profiles. The optional search for violations is omitted.

~~~bash
nice -n 10 python3 -B -m r8u.replay 22
nice -n 10 python3 -B -m r8u.samples
~~~

For the partial profile (7,5,1,1) the following cover 59 ordinary lists and two subcases of the remaining list.

~~~bash
nice -n 10 python3 -B -m r8u.part11 base 11
nice -n 10 python3 -B -m r8u.replay11 ten
nice -n 10 python3 -B -m r8u.replay11 plain
~~~

The further partial result leaves mixed branches 8 and 12 on row 31.

~~~bash
nice -n 10 python3 -B -m r8u.mixed11 replay 0 1 2 4 5
nice -n 10 python3 -B -m r8u.mixed11b replay 6 7 9 11 13 14 15 16 17 18 19 20
nice -n 10 python3 -B -m r8u.exact11 replay 3 10
~~~

~~~bash
python3 -B progress8.py
~~~

<a id="stage-8"></a>

## 8. End of degree eight

Archived instructions in run9p · `HOW9.md`

Set PYTHONPATH with the following block for stages 8–11.

~~~bash
export PYTHONPATH="$PWD"
~~~

For (7,5,1,1) first replay the partial profile at the end of stage 7, then the final two branches below. The search in r9u/test.py does not contribute to the proof.

~~~bash
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 python3 -B -m r9u.linked replay 8 12
~~~

For (9,3,3,0) replay worker 3's m supplement.

~~~bash
nice -n 10 python3 -B w3m/replaym.py
nice -n 10 python3 -B w3m/checkm.py
~~~

For (7,6,0,6) run the twenty-list verifier including the twelfths refinement.

~~~bash
nice -n 10 python3 -B -m r9six.final06
~~~

For (7,4,3,0) and (7,6,0,5) run

~~~bash
nice -n 10 python3 -B -m r9four.replay30
nice -n 10 python3 -B -m r9four.audit
nice -n 10 python3 -B -m r9six.final05
~~~

For (7,7,0,7) the script builds and checks the trilinear bound and verifies every residue list. Check that the C++ test says bad 0 and the twelve rows pass. For (9,4,5,0) use both n scripts.

~~~bash
nice -n 10 sh r9seven/replay7.sh
nice -n 10 python3 -B w3n/replayn.py
nice -n 10 python3 -B w3n/checkn.py
~~~

Additional grid checks for (7,6,0,5), then replays for (7,6,1,5), (7,7,0,6) and (9,4,2,0) follow.

~~~bash
nice -n 10 python3 -B -m r9six.check05
nice -n 10 python3 -B -m r9six.replay 15
nice -n 10 sh r9seven/replay6.sh
nice -n 10 python3 -B w3o/replayo.py
nice -n 10 python3 -B w3o/checko.py
~~~

The (7,6,1,1), (7,7,0,5) and (9,4,1,0) additions use the following.

~~~bash
nice -n 10 python3 -B -m r9six.full11
nice -n 10 sh r9seven/replaymany.sh 5
nice -n 10 python3 -B w3p/replayp.py
nice -n 10 python3 -B w3p/checkp.py
~~~

For the ordinary 73 and 72 rows of (7,5,1,2) and (7,5,1,3), the 15 positive nonunit-pair branches, nine branches with this excess removed and the 3200 direct samples use these commands. See r9u/split.md. The optional hunt.cpp only searches for violations.

~~~bash
nice -n 10 python3 -B -m r9u.set 2 3
nice -n 10 python3 -B -m r9u.checksplit
nice -n 10 python3 -B -m r9u.check60
~~~

For the profiles (7,7,0,2), (7,4,2,4), (8,3,c,a) with c and a in {2,3}, (8,6,2,6) and (8,7,0,1), all directories are now included. As elsewhere, work in the extraction directory and keep one BLAS thread.

~~~bash
export PYTHONPATH="$PWD"
nice -n 10 sh r9seven/replayh.sh 2
nice -n 10 python3 -B -m r9four.replay24
nice -n 10 python3 -B -m r9four.audit24
for pair in w2a323 w2b333 w2c322 w2d332
do
  w=$(echo "$pair" | cut -c1-3)
  p=$(echo "$pair" | cut -c4-6)
  nice -n 10 python3 -B -m "$w.d8" replay "$p"
  nice -n 10 python3 -B "$w/audit.py" "$p"
done
nice -n 10 python3 -B w2six26/replay26.py
nice -n 10 python3 -B w2seven01/replay01.py
nice -n 10 python3 -B w2seven01/audit01.py
~~~

For (9,4,4,0) run all five replays and compare the handoff file.

~~~bash
nice -n 10 python3 -B w3q/replayq.py
nice -n 10 python3 -B w3q/checkpair.py
cmp w3q/OPEN.txt w3r/fromq.txt
nice -n 10 python3 -B w3r/replay31.py
nice -n 10 python3 -B w3r/replay211.py
nice -n 10 python3 -B w3r/checkr.py
~~~

The seven tests for row 75 have maximum 1988677516627/1989000000000. The twenty tests for row 55 have maximum 15559387389671/15561000000000. Separate direct comparisons cover 6720 sampled phases over all six exceptional rows.

~~~bash
nice -n 10 python3 -B -m r9u.finish 375 255
nice -n 10 python3 -B -m r9u.auditpin
~~~

For (7,4,0,4) run both checks.

~~~bash
nice -n 10 python3 -B -m r9four.replay04
nice -n 10 python3 -B -m r9four.audit04
~~~

Additional degree-eight checks for (8,5,3,5), (8,4,2,2), (8,5,2,5), (8,5,3,4), (8,5,3,1), (8,6,0,5).

~~~bash
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2e/fast.py replay 535
PYTHONPATH="$PWD" nice -n 10 python3 -B w2e/audit.py 535
PYTHONPATH="$PWD" nice -n 10 python3 -B w2f/fast.py replay 422
PYTHONPATH="$PWD" nice -n 10 python3 -B w2f/audit.py 422
PYTHONPATH="$PWD" nice -n 10 python3 -B w2g/quick.py 525
PYTHONPATH="$PWD" nice -n 10 python3 -B w2g/qa.py 525
PYTHONPATH="$PWD" nice -n 10 python3 -B w2h/quick.py 534
PYTHONPATH="$PWD" nice -n 10 python3 -B w2h/qa.py 534
PYTHONPATH="$PWD" nice -n 10 python3 -B w2i/quick.py 531
PYTHONPATH="$PWD" nice -n 10 python3 -B w2i/qa.py 531
nice -n 10 python3 -B w2six05/replay12.py 05
nice -n 10 python3 -B w2six05/audit12.py 05
~~~

For row 67 with three odd units, cover absence of mixed gains on Z, then test the eight possible marks on Z. Only mark 12 needs the sequence (1,6,17,20,0). Its starting coefficients are (10,3) at positions (3,5), with R congruent to one. The maximum of all thirteen bounds on the row is 1139858341/1140000000. The score audit tested a further 500 sampled phases.

~~~bash
nice -n 10 python3 -B -m r9u.replaytree 367
nice -n 10 python3 -B -m r9u.treeaudit
nice -n 10 python3 -B -m r9u.treeaudit 367
~~~
For row 63 with two odd units, cover absence of mixed gains on Z, then test the eight marks on Z. Number the marks from zero in the full list of pair and 4,5,6 choices produced by markslist, before restricting to Z. Use (1,2,6,8,10) for mark 4, (1,2,6,5,10) for mark 10 and (1,2,6,5,8) for mark 14. All three final tuples have magnitudes 1,2,3,5,6,8,10, with integral 79009/90000. The maximum of the 24 bounds is 24448939525891/24453000000000. The separate audit compares 1500 phases.

~~~bash
nice -n 10 python3 -B -m r9u.replaytree 263
nice -n 10 python3 -B -m r9u.treeaudit 263
~~~

For (9,3,1,2) use both scripts.

~~~bash
nice -n 10 python3 -B w3s/replay9.py 312
nice -n 10 python3 -B w3s/audit9.py 312
~~~

Additional degree-eight checks for (8,5,0,4), (8,5,1,4), (8,6,2,5), (8,6,1,5), (8,6,2,1), (8,6,0,1).

~~~bash
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2j/inner.py 504
PYTHONPATH="$PWD" nice -n 10 python3 -B w2j/qa.py 504
PYTHONPATH="$PWD" nice -n 10 python3 -B w2k/quick.py 514
PYTHONPATH="$PWD" nice -n 10 python3 -B w2k/qa.py 514
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six25/packed12.py 25
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six25/audit12.py 25
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six15/packed12.py 15
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six15/audit12.py 15
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six21/packed12.py 21
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six21/audit12.py 21
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six01/packed12.py 01
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six01/audit12.py 01
~~~
For row 79 with three odd units, first omit all mixed gains, then test all nineteen possible marks. Use (1,2,5,6,7) on mark 2, (1,2,4,6,7) on mark 4 and (1,2,3,7) on mark 17. The three final tuples all have absolute coefficients 1 through 7 and integral 80689/90000. The maximum of all 34 bounds on the row is 2999714243/3000000000. The separate audit compares 1400 phases. This completes the profile (7,5,1,3) for all frequency sizes.

~~~bash
nice -n 10 python3 -B -m r9u.replaytree 379
nice -n 10 python3 -B -m r9u.treeaudit 379
~~~

The eight-odd-unit checks are self contained in w2odd.

~~~bash
( cd w2odd && nice -n 10 sh replay18.sh && nice -n 10 python3 -B coverage.py )
~~~

For four even units with two odd nonunits in degree seven run both checks.

~~~bash
nice -n 10 python3 -B -m r9four.replay20
nice -n 10 python3 -B -m r9four.audit20
~~~

Additional degree-eight checks for (8,6,2,3), (8,6,2,4).

~~~bash
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six23/packed12.py 23
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six23/audit12.py 23
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six24/packed12.py 24
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six24/audit12.py 24
~~~
There are 57 bounds including the nine direct integrations. The maximum is 818815451497/819000000000. The separate audit compares 4500 sampled phases. This completes (7,5,1,2) and hence all the five-unit profiles in degree seven.

~~~bash
nice -n 10 python3 -B -m r9u.replaytree 259
nice -n 10 python3 -B -m r9u.treeaudit 259
~~~

For (9,3,2,2) and (8,7,1,6) run these checks.

~~~bash
nice -n 10 python3 -B w3t/replay322.py
nice -n 10 python3 -B w3t/audit9.py 322
export PYTHONPATH="$PWD" TMPDIR="$PWD/w2seven16" CLANG_MODULE_CACHE_PATH="$PWD/w2seven16/localcache"
nice -n 10 clang++ -O3 -std=c++17 -dynamiclib w2seven16/replay718.cpp -o w2seven16/replay718.dylib
nice -n 10 python3 -B w2seven16/check718.py 1
~~~

Additional degree-eight checks for (8,5,2,4).

~~~bash
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2l/quick.py 524
PYTHONPATH="$PWD" nice -n 10 python3 -B w2l/qa.py 524
~~~

For four units, two odd, with three even nonunits in degree seven run both checks.

~~~bash
nice -n 10 python3 -B -m r9four.replay02
nice -n 10 python3 -B -m r9four.audit02
~~~

Additional degree-eight checks for (8,5,0,3), (8,5,3,2), (8,5,3,3), (8,8,0,5), (8,8,0,4), (8,8,0,6), (8,8,0,3), (8,6,1,3), (8,6,2,2), (8,7,1,2), (8,7,1,3), (8,7,0,2).

~~~bash
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m/inner.py 503
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m/qa.py 503
PYTHONPATH="$PWD" nice -n 10 python3 -B w2n/inner.py 532
PYTHONPATH="$PWD" nice -n 10 python3 -B w2n/qa.py 532
PYTHONPATH="$PWD" nice -n 10 python3 -B w2o/inner.py 533
PYTHONPATH="$PWD" nice -n 10 python3 -B w2o/qa.py 533
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m805/check8.py 05
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m804/check8.py 04
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m806/check8.py 06
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m803/check8.py 03
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six13/packed12.py 13
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six13/audit12.py 13
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six22/packed12.py 22
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six22/audit12.py 22
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m712/check8.py 12
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m713/check8.py 13
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m702/check8.py 02
~~~

Additional degree-eight checks for (8,6,0,4), (8,6,0,2), (8,6,1,2), (8,7,0,4), (8,7,1,4), (8,5,1,3), (8,5,2,3).

~~~bash
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six04/packed12.py 04
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six04/audit12.py 04
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six02/packed12.py 02
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six02/audit12.py 02
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six12/packed12.py 12
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six12/audit12.py 12
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m704/check8.py 04
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m714/check8.py 14
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m513/check8.py 13
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m523/check8.py 23
~~~

Run these additional checks on degrees eight and nine.

~~~bash
( cd w2sevenodd && nice -n 10 python3 -B seven.py && nice -n 10 python3 -B pairaudit.py )
nice -n 10 python3 -B w3u/replay352.py
nice -n 10 python3 -B w3u/audit9.py 352
nice -n 10 python3 -B w3u/auditprog.py
nice -n 10 python3 -B w3v/replay3.py 332
nice -n 10 python3 -B w3v/audit9.py 332
~~~

~~~bash
nice -n 10 python3 -B w3w/replay3.py 342
nice -n 10 python3 -B w3w/audit9.py 342
~~~

Additional degree-eight checks for (8,7,0,5), (8,7,1,5), (8,7,0,6).

~~~bash
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m705/check8.py 05
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m715/check8.py 15
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m706/check8.py 06
~~~

Additional degree-eight checks for (8,7,0,3), (8,5,1,2).

~~~bash
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m703/check8.py 03
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m512/check8.py 12
~~~

Additional degree-eight checks for (8,6,1,4), (8,6,0,3), (8,5,2,2).

~~~bash
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six14/packed12.py 14
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six14/audit12.py 14
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six03/packed12.py 03
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six03/audit12.py 03
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m522/check8.py 22
~~~

~~~bash
nice -n 10 python3 -B w3x/replay12.py 401 403
nice -n 10 python3 -B w3x/audit12.py 401 403
python3 -B r9u/laws8.py
~~~

All 51 degree-eight additions are included here. The separate w2 source archives are unnecessary for the inequalities. See r9u/MANIFEST.tsv for the original archive identifiers. The separate source comparison with the original helper ZIP files is outside this replay.

Profile (7,6,0,4) uses 110 bounds on 60 lists.

~~~bash
TMPDIR="$PWD/r9six" CLANG_MODULE_CACHE_PATH="$PWD/r9six/cache" nice -n 10 clang++ -std=c++17 -O3 -dynamiclib r9six/labels.cpp -o r9six/labels.dylib
nice -n 10 python3 -B -m r9six.audit04
nice -n 10 python3 -B -m r9six.full04
~~~

The following steps close (7,6,1,4), then check partial profiles (7,4,1,2), (7,4,3,2), (7,7,0,3) and (7,7,0,4). Compile labels.cpp first as above. The last four commands check two complete degree-nine profiles.

~~~bash
nice -n 10 python3 -B -m r9six.part14
nice -n 10 python3 -B -m r9six.ref14
nice -n 10 python3 -B -m r9six.six14
nice -n 10 python3 -B -m r9a.check51
nice -n 10 python3 -B -m r9a.replay
nice -n 10 python3 -B -m r9a.audit
nice -n 10 python3 -B -m r9four.replay32
nice -n 10 python3 -B -m r9four.audit32
nice -n 10 python3 -B -m r9four.check31
nice -n 10 sh r9seven/replaylate.sh 3 4
nice -n 10 sh r9seven/replayroots.sh
nice -n 10 python3 -B w3y/replay12.py 402
nice -n 10 python3 -B w3y/audit12.py 402
nice -n 10 python3 -B w3z/replay12.py 504
nice -n 10 python3 -B w3z/audit12.py 504
~~~

~~~bash
nice -n 10 python3 -B w3aa/replay9.py 451
nice -n 10 python3 -B w3aa/audit9.py 451
nice -n 10 python3 -B w3ab/replay9.py 453
nice -n 10 python3 -B w3ab/audit9.py 453
nice -n 10 python3 -B w3ac/replay12.py 503
nice -n 10 python3 -B w3ac/audit12.py 503
nice -n 10 python3 -B w3ad/replay12.py 502
nice -n 10 python3 -B w3ad/audit12.py 502
nice -n 10 python3 -B -m r9a.audit34
nice -n 10 python3 -B -m r9a.finish32
~~~

These last two checks finish (7,4,3,2) together with the three preceding r9four profile-32 checks. The file r9a/adjust replaces two price lists to allow ratio two between even units.

~~~bash
nice -n 10 python3 -B w3ae/replay501.py
nice -n 10 python3 -B w3ae/audit12.py 501
nice -n 10 python3 -B w3ae/checkextra.py
nice -n 10 python3 -B w3ag/replay9.py 452
nice -n 10 python3 -B w3ag/audit9.py 452
~~~

~~~bash
export TMPDIR="$PWD/scratch" CLANG_MODULE_CACHE_PATH="$PWD/scratch/clang"
python3 -B progress9.py
~~~

<a id="stage-9"></a>

## 9. End of degree seven

Archived instructions in run10u · `HOW10.md`

~~~bash
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
python3 -B progress10.py
bash r10/w3.sh
~~~

This first block replays the four new degree-nine checks and their audits. See w3af, w3ah, w3ai, w3aj argument.md and r10/w3.log.

For the fifth worker-three replay and degree seven (4,1,3) run

~~~bash
bash r10/ak.sh
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib r9four/fast.cpp -o r9four/libfast.dylib
bash r10/r413.sh
~~~

Check r10/ak.log and r10/re413 for the expected results. The C++ fitting library is loaded at import time but no fitting is performed by replay.py. Keep Python assertions and C++ assertions active. The four summary rows with first field 3 have 28,29,23,17 tests and respectively 0,1,0,1 iterated tests. Read r10/argument.md for details.

For (9,7,0,6) and (9,8,1,7) run

~~~bash
bash r10/mini.sh w3al:706 w3am:817
~~~

This changes only the block size. The final summaries are in r10/alm.log. The corrected largest direct value in the (7,4,1,3) text is 46188399967/46200000000, the maximum over all four batches. The previous working text quoted the fourth batch alone.

After the r9six labels compilation in stage 8, the new six-unit verifications use one process at a time.

~~~bash
nice -n 10 python3 -B -m r10six.replay 13
nice -n 10 python3 -B -m r10six.audit 13
~~~

Compare r10/re613 and r10/a613. The maximum is over all 73 tests of 68 lists.

For (9,8,0,6) and (9,6,0,4) run

~~~bash
bash r10/mini.sh w3an:806
bash r10/ao.sh
~~~

These use smaller blocks than the original programs, reconstructing the same exact dual residual maxima. For the 16 connected templates at 604:10, skip empty blocks per template and assert that every template has a nonempty block. The checks are in r10/anlog and r10/aolog.

Partial work on (7,4,1,1) and (7,4,1,2) is also included, with no increase in the inventory pending full replay. The price files are bas, uni, m1, m2, abs1, abs2, db1, link1. Only the saved prices, proof text and final replay instructions are needed for checking.

For the last list of (7,7,0,4), index 44, use the previous 49 checks from stage 8 and then

~~~bash
bash r10/check704.sh
nice -n 10 python3 -B -m r10seven.audit 444
~~~

The three blocks check one, four and 51 inequalities, including overlapping tests. Compare r10/ck704, r10/au704. The audit covers 228 mixed pair integrations and 768 phase tests.

The last two rows of (7,7,0,3) extend the partial verification from HOW9. Run the following after the previous 704 build.

~~~bash
bash r10/aligned.sh
nice -n 10 python3 -B -m r10seven.pathcheck
nice -n 10 python3 -B -m r10seven.audit 310 349
bash r10/finish349.sh
bash r10/ap.sh
~~~

The first four commands verify the remaining seven path shapes at 10, check 1536 paths and 928 shifts, and verify the remaining 75 bounds at 49. For shape 2 in alog the initial maximum is already negative, so its nine lifts are handled together. The final command verifies (9,6,0,3), including the forced-edge tests.

For (7,4,2,3), (9,9,0,6), (9,9,0,5), after the preceding builds, use

~~~bash
nice -n 10 clang++ -std=c++17 -O3 -fno-modules -dynamiclib r10/pot.cpp -o r10/pot.dylib
bash r10/four3.sh
bash r10/mini.sh w3aq:906 w3ar:905
~~~

The four-unit replay uses new integer kernels and 97 price vectors. See r10/ck423 and r10four/brief3.md. The two nine-unit replays include the directed ratio-ten bound. The logs r10/aqlog and r10/arlog include the audit counts.

The six-unit check requires the run-nine native kernels. The 903 and 904 steps include the energy cross-check. From the top of the extracted overlay use

~~~bash
nice -n 10 python3 -B -m r10six.replay 03
nice -n 10 python3 -B -m r10six.audit 03
bash r10/mini.sh w3as:903 w3at:904
nice -n 10 python3 -B w3as/auditenergy.py 903
nice -n 10 python3 -B w3at/auditenergy.py 904
~~~

For the seven-unit degree-nine supplements and for the two partial degree-seven branches with disjoint doubles use

~~~bash
bash r10/mini.sh w3au:705 w3av:716 w3aw:726
nice -n 10 python3 -B w3aw/auditenergy.py 726
nice -n 10 python3 -B -m r10.rtwin
~~~

The degree-eight check12 paragraph has been corrected to the low cutoff 1/25 inclusive. The graph[2,1] data and the computation are unchanged. In s8mix/brief12.md read the same correction.

For 805, 544 and 615 in degree nine and partial four-unit degree-seven replays use

~~~bash
bash r10/mini.sh w3ax:805 w3ay:544 w3az:615
bash r10/kernels.sh
bash r10/early.sh
bash r10/re412m.sh
nice -n 10 python3 -B -m r10marks.check47
~~~

The two checkeasy steps for 64 and 65 have separate outputs in ck412m and ck65. The precomputed integer prices are signed, with the upper bounds reconstructed by verify in r8seven4.moments. Keep assertions enabled.

Run the remaining six-unit checks for degree seven with

~~~bash
bash r10/ck612.sh
nice -n 10 python3 -B -m r10six.replay 02
nice -n 10 python3 -B -m r10six.audit 02
~~~

See r10six/FOCUS.md for the marked cases and r10six/BRIEF.md for the ordinary ones. The 612 transcript separates 59 lists from the 42 checks on list 47.

For (7,4,1,1) use the r10/tris regeneration described above, then

~~~bash
bash r10/kernels.sh
bash r10/final411.sh
~~~

This is the concatenation of the replays in first1, masklog (degree-seven lists with one odd unit), ck47, ckrem, cktwin, ckee and ckw4. The split by residue list and lift is in degree411.md, masked.py, remaining.py, strong.py and checkee.py. For the new degree-nine checks use

~~~bash
bash r10/mini.sh w3ba:803
nice -n 10 python3 -B w3ba/auditenergy.py 803
bash r10/bb.sh
~~~

Degree nine, eight units, first four additions from worker two. These use the same joint bound, included once in the draft. Use

~~~bash
bash r10/802.sh
cmp cfix w2n810/cfix
(cd w2n810 && nice -n 10 python3 -B verify.py)
bash r10/811.sh
bash r10/816.sh
~~~

Use the corrected 801 calculation below for list 0.

For (7,4,2,1) run

~~~bash
bash r10/four1.sh
~~~

The exact replay uses 124 initial bounds, 70 further ones and 168 on the remaining subcases. See r10/ck421.

Three additional degree-nine replays use

~~~bash
bash r10/801.sh
bash r10/be.sh
bash r10/w4a.sh
~~~

Use only the corrected w2n801b package supplied here in the directory w2n801. The corrected six aggregate keys use +4. The updated standalone replay of 79 bounds and the unchanged twelfth checks are recorded in 801final. W3be gives 441 and W4a gives 630.

#### 10p

Replay the additional degree-nine profiles 631,625,412,636 in the indicated order with the thread settings above.

~~~bash
bash r10/w4b.sh
bash r10/bc.sh
bash r10/bd.sh
bash r10/w4e.sh
~~~

The 412 sequence below includes the ten additional absent-unit lists with 64 lifts per list. The file precert supplies the preliminary price for 46 on lift 7 in r10.twounit. Other files in this profile currently include exploratory work.

#### 10q

For degree seven, profile 412, use the following complete sequence from `r10/degree412.md`. Keep the post and canon libraries built earlier. The marked replay overlaps two earlier commands.

~~~bash
python3 -B -m r10.cover12
bash r10/early2.sh
python3 -B -m r10.checkten
bash r10/re412m.sh
bash r10/masked.sh
sh r10marks/abs-check.sh
bash r10/twopre.sh
bash r10/verify12.sh
bash r10/ckpure.sh
python3 -B -m r10marks.proof71 1
python3 -B -m r10marks.proof71 0
nice -n 10 python3 -B -m r10marks.audit
nice -n 10 python3 -B -m r10marks.audit71
~~~

Use the recorded price vectors. The scripts mixpost, pure12, pot12, projpost and both12 provide routines for the verifier and also contain unused fitting code. Only the arguments in checkpure12 enter the proof. Exploratory dual fits, in particular fmix, are unnecessary for replay. The first files for 422 are included for continuation.

#### 10r

Degree nine 423 and 635 use the following two scripts with the thread settings above.

~~~bash
bash r10/bg.sh
bash r10/w4f.sh
~~~

In profile 422 the preliminary 125 bounds, 110 bounds on the final eight lists and 42 special cases at 18 and 23 have passed. The scripts r10four.replaylow and r10/end422.sh include additional work on the other lists. Only a complete 422 inventory counts.

#### 10s

Profile 422 completes degree seven. Check that `r10four/carry.dylib` from the prerequisite build is present. Use r10four/brief2.md and r10six/B422.md and B1823.md, with all earlier compiled libraries. After compilation run these checks.

~~~bash
python3 -B -m r10four.replay2 --fast
python3 -B -m r10four.replaylow
bash r10/end422.sh
python3 -B -m r10four.last
bash r10/t39.sh
python3 -B -m r10six.check422
python3 -B -m r10six.check18
python3 -B -m r10six.check23
~~~

The corrected test at list 22 includes mark zero on lift 6. Both the list index and the lift index must be specified in checkfinal because lift 6 occurs in two lists. The equivalent driver in end422.sh uses r10.last422. See r10/final422.md for the unmarked final checks. No statement here is a Lean proof.

For degree nine 433 run

~~~bash
bash r10/bk.sh
~~~

The replay includes both supplementary audits. The exact state count is 102,910,500.

For degree nine 421 run

~~~bash
bash r10/bf.sh
~~~

The replay includes both supplementary audits. The exact state count is 104,634,180.

For degree nine 431 run

~~~bash
bash r10/bh.sh
~~~

The replay includes both supplementary audits. The exact state count is 102,910,500.

~~~bash
python3 -B -m r10.open9
~~~

Expect 143 merged and 58 outstanding at this point. The remaining partial experiments on 721 and 632 are unnecessary. Both profiles have complete replays in stage 10.

<a id="stage-10"></a>

## 10. The next 33 degree-nine profiles

Archived instructions in run11t · `HOW11.md`

Run 11 adds 33 degree-nine profiles. Read each line of `r11/checked` as a profile, package name, argument file and supporting records. The loop below uses the archive order shown here. To resume one package, use `bash r11/replay.sh PACKAGE` with the same output destinations as the loop. Check every program exit and the final success line.

| Profile | Package | Argument |
|---|---|---|
| 540 | `w3bo` | `w3bo/argument.md` |
| 632 | `w4i` | `w4i/argument.md` |
| 541 | `w3bn` | `w3bn/argument.md` |
| 815 | `w2n815` | `w2n815/argument.md` |
| 430 | `w3bi` | `w3bi/argument.md` |
| 720 | `r11a` | `r11a/argument.md` |
| 543 | `w3bs` | `w3bs/argument.md` |
| 511 | `w3bu` | `w3bu/argument.md` |
| 721 | `r11c721` | `r11c721/argument.md` |
| 510 | `w3bp` | `w3bp/argument.md` |
| 530 | `w3bq` | `w3bq/argument.md` |
| 710 | `r11a710` | `r11a710/argument.md` |
| 701 | `r11a701` | `r11a701/argument.md` |
| 711 | `r11c711` | `r11c711/argument.md` |
| 520 | `w3br` | `w3br/argument.md` |
| 725 | `r11c725` | `r11c725/argument.md` |
| 702 | `r11a702` | `r11a702/argument.md` |
| 620 | `w4h` | `w4h/argument.md` |
| 531 | `w3bv` | `w3bv/argument.md` |
| 610 | `w4j` | `w4j/argument.md` |
| 534 | `w3bw` | `w3bw/argument.md` |
| 602 | `w4q602` | `w4q602/argument.md` |
| 521 | `w3cc` | `w3cc/argument.md` |
| 722 | `r11c722` | `r11c722/argument.md` |
| 514 | `w3bx` | `w3bx/argument.md` |
| 513 | `w3ca` | `w3ca/argument.md` |
| 532 | `w3by` | `w3by/argument.md` |
| 524 | `w3cf` | `w3cf/argument.md` |
| 703 | `w3ck` | `w3ck/argument.md` |
| 533 | `w3bz` | `w3bz/argument.md` |
| 723 | `r11c723` | `r11c723/argument.md` |
| 813 | `w2n813` | `w2n813/argument.md` |
| 704 | `w3cj` | `w3cj/argument.md` |

~~~bash
python3 -B progress11.py
count=0
while read -r code pkg argument records
do
    log="logs/run11-$pkg.log"
    echo "Run 11, profile $code, package $pkg"
    bash r11/replay.sh "$pkg" </dev/null >"$log" 2>"${log%.log}.err"
    test "$(tail -n 1 "$log")" = "All checks passed for $pkg"
    count=$((count+1))
done <r11/checked
test "$count" -eq 33
~~~

Expect 176 degree-nine profiles through this stage. The 721 driver combines the initial partial calculation and the remaining seven branches. The full 632 driver supersedes the partial run in stage 9. Profiles 712 and 724 are counted in stage 11 only. Their drivers rerun the earlier parts.

<a id="stage-11"></a>

## 11. The final 25 degree-nine profiles

Archived instructions in run12m · `HOW12.md`

Run 12 adds 25 degree-nine profiles. Read each line of `r12/checked` as a profile, package name, argument file and supporting records. The loop below uses the archive order shown here. To resume one package, use `bash r12/replay.sh PACKAGE` with the same output destinations as the loop. Check every program exit and the final success line.

| Profile | Package | Argument |
|---|---|---|
| 422 | `w3bj` | `w3bj/argument.md` |
| 432 | `w3bm` | `w3bm/argument.md` |
| 611 | `w4n` | `w4n/argument.md` |
| 442 | `w3bl` | `w3bl/argument.md` |
| 621 | `w4m` | `w4m/argument.md` |
| 542 | `w3bt` | `w3bt/argument.md` |
| 712 | `r12c712` | `r12c712/argument.md` |
| 512 | `w3cb` | `w3cb/argument.md` |
| 634 | `w4k` | `w4k/argument.md` |
| 522 | `w3cd` | `w3cd/argument.md` |
| 715 | `w2n715` | `w2n715/argument.md` |
| 523 | `w3ce` | `w3ce/argument.md` |
| 804 | `w2n804` | `w2n804/argument.md` |
| 812 | `w2n812` | `w2n812/argument.md` |
| 624 | `w4u` | `w4u/argument.md` |
| 724 | `r12c724` | `r12c724/argument.md` |
| 614 | `w3ch` | `w3ch/argument.md` |
| 613 | `w3cg` | `w3cg/argument.md` |
| 622 | `w4w` | `r12/s622.md` |
| 814 | `w2n814` | `w2n814/argument.md` |
| 633 | `w4odd` | `w4odd/argument.md` |
| 714 | `w3seven714` | `w3seven714/argument.md` |
| 713 | `w4y` | `w4y/argument.md` |
| 612 | `w4pp612` | `r12/s612.md` |
| 623 | `w3ci` | `w3ci/argument.md` |

The last summary program reads particular log paths from the combined tree. Keep the original archives intact and run this only in the fresh working copy. For ordinary rows the fourth field names the log, sometimes under `r11/`. For 712 and 724 the wrappers write the individual inputs to the summary themselves. Keep both streams separate, especially for 804, 812 and 814. The summary reads their branch values from the adjacent `.err` files.

~~~bash
python3 -B progress12.py
count=0
while read -r code pkg argument target records
do
    case "$code" in
        712|724) log="logs/run12-$pkg.log" ;;
        *) log="$target" ;;
    esac
    echo "Run 12, profile $code, package $pkg"
    bash r12/replay.sh "$pkg" </dev/null >"$log" 2>"${log%.log}.err"
    test "$(tail -n 1 "$log")" = "All checks passed for $pkg"
    count=$((count+1))
done <r12/checked
test "$count" -eq 25
bash r12/confirm622.sh >r12/confirm622.log
python3 -B r12/final712.py
python3 -B r12/final724.py
python3 -B r12/verifySpecial.py 612 622 623 633 713
PYTHONPATH=. python3 -B r12/census.py --complete --write
cmp scratch/expected.csv r12/coverage.csv
PYTHONPATH=. python3 -B r12/table.py --complete
~~~

### Checks that need special attention

- **612.** Keep the native first positive loss per pair. The audit discusses the conflicting ratios at list 119. The archived maximum on that list is 684499416987443/684684000000000. The maximum over all 180 lists occurs at 81. The two halves include 97,200 direct samples in total.
- **622.** The original outer shell encountered an error after its child finished. The supplied wrapper is corrected. A new replay must finish normally and pass the two extra terminal checks in `confirm622.sh`. Expect 177 ordinary rows, 13 branch rows and 117,612 samples. See `r12/incident622.md` for the historical log.
- **623.** Require every result index 0–15 once, 58 branch lines, six unsplit comparisons and ten lift audits. The run 12 wrapper checks the exits and `verifySpecial.py` checks the records.
- **633 and 713.** Check the five saved groups covering all 136 indices for 633. For 713 expect 28 bounds on 20 lists.
- **712 and 724.** Require the final complete outputs, respectively 40 bounds with 252,461,664 evaluations and 52 bounds with 727,456,314 evaluations. Ignore partial tables.

### Final comparison

The table below is the reference in `r12/index.md`. The last command reconstructs it and checks exact text equality. It must report `25 profiles 1854 lists 2051 bounds 15692396052 evaluations`. The preceding census must again have no missing keys. The inventory alone does not check the numerical bounds. These totals concern run 12 only.

| Profile | Package | Lists | Base states | Bounds | Evaluations | Largest exact bound |
|---|---|---:|---:|---:|---:|---:|
| 422 | w3bj | 144 | 155,568,600 | 156 | 163,225,116 | 173239682603/173250000000 |
| 432 | w3bm | 144 | 155,568,600 | 144 | 155,568,600 | 461973580973/462000000000 |
| 442 | w3bl | 120 | 93,341,160 | 122 | 93,397,860 | 1501364719273/1501500000000 |
| 512 | w3cb | 32 | 107,889,600 | 32 | 107,889,600 | 409403504833/409500000000 |
| 522 | w3cd | 24 | 150,274,800 | 24 | 150,274,800 | 409437970057/409500000000 |
| 523 | w3ce | 18 | 99,412,560 | 18 | 99,412,560 | 6142182723527/6142500000000 |
| 542 | w3bt | 100 | 192,099,600 | 100 | 192,099,600 | 1022314529653/1023750000000 |
| 611 | w4n | 126 | 927,878,490 | 126 | 927,878,490 | 3118670047/3120000000 |
| 612 | w4pp612 | 180 | 2,240,625,240 | 180 | 2,240,625,240 | 531246999979/531300000000 |
| 613 | w3cg | 24 | 131,822,496 | 38 | 352,598,688 | 153152564967737/153153000000000 |
| 614 | w3ch | 27 | 139,462,128 | 34 | 182,517,840 | 311217455477249/311220000000000 |
| 621 | w4m | 126 | 927,878,490 | 126 | 927,878,490 | 600460400341/600600000000 |
| 622 | w4w | 180 | 2,240,625,240 | 190 | 2,677,850,280 | 467999082851/468000000000 |
| 623 | w3ci | 16 | 131,822,496 | 64 | 923,031,216 | 12282346388326181/12282870600000000 |
| 624 | w4u | 180 | 2,203,008,840 | 180 | 2,203,008,840 | 31118317461613/31122000000000 |
| 633 | w4odd | 136 | 1,277,869,230 | 136 | 1,277,869,230 | 777892747129/778050000000 |
| 634 | w4k | 120 | 897,522,120 | 120 | 897,522,120 | 311160631451/311220000000 |
| 712 | r12c712 | 24 | 134,447,040 | 40 | 252,461,664 | 16378720952417/16380000000000 |
| 713 | w4y | 20 | 136,974,240 | 28 | 229,763,808 | 7038240972606647/7038281250000000 |
| 714 | w3seven714 | 24 | 185,250,096 | 24 | 185,250,096 | 30029178315421/30030000000000 |
| 715 | w2n715 | 18 | 88,554,816 | 18 | 88,554,816 | 478600397549295667/478603125000000000 |
| 724 | r12c724 | 12 | 100,343,802 | 52 | 727,456,314 | 422893032906969/422922500000000 |
| 804 | w2n804 | 30 | 104,242,968 | 38 | 125,731,512 | 341247501289/341250000000 |
| 812 | w2n812 | 14 | 54,171,936 | 29 | 154,066,416 | 60050514179/60060000000 |
| 814 | w2n814 | 15 | 104,242,968 | 32 | 356,462,856 | 11261195425327/11261250000000 |

The last column contains exact rational maxima. The base-state column counts ordinary orbits before branching. Evaluations include restrictions and repeated tests. Consult the [private audit](../../papers/written/arxiv-2304.14167-audit.md) for the scope of independent review.
