# Third run verification guide for arxiv-2304.14167

Private supporting calculations for the partial draft in papers/written. There is no Lean result. This supersedes the earlier README. Use a fresh copy of the source archive within ~/maths. The older table c215 is needed in the root directory for the odd degree upper bounds. The actual multiplier table is cfix. These differ only at key 207. Fixed-ratio scores for degree five may use the larger c215 value to bound the actual score from above. Keep both files as supplied.

Python 3.10, clang++ with C++17 and __int128, and the existing NumPy and SciPy environment were used. Do not disable assertions. The standalone Python verifiers for the dual certificates require no optimization calls, although some import the optimization library. Only the optional regeneration steps use the optimizer. Do not run verification jobs concurrently on a small machine. Several individual checks take minutes and the entire collection takes much longer. Read the final lines of each verifier and check that no failure is reported. Some checkers produce a stream of candidate rows as output rather than a pass indicator.

Build the named programs from the archive directory. The names ending in .cpp include some headers that are implementation files. In particular, keep the output executable name for small100.cpp different from the data file small100.

~~~sh
for stem in c42 tr215 fourfast planebound specialT specabs mixed2 hard2 twoR smallm3 hard3 oddunit plan5 plan5a test5 fastblocks rank neg450 ext4 rem2 gather3 unit3 apsmart odd4 low4 drank low115 low160 arank aunit prank orank
do
  clang++ -O3 -std=c++17 "$stem.cpp" -o "$stem" || exit 1
done
clang++ -O3 -std=c++17 small100.cpp -o gen100
~~~

## Ground set, tails and degree four

The tail majorants and count lists are insensitive to the pair revision. The reference tests on same-residue sets cannot encounter 2:7. For Python checks reading the hardcoded table name, create a separate directory with the corrected table under that name.

~~~sh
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

## Degree five

The computations for the unique unit, five units and two units use the following sequence. Keep the first six columns of E5a for the comparisons. Its diagnostic decimal field in the original run had the wrong coefficient and is unused. The original case lists and dual certificates are included to facilitate checking before running lengthy generators.

~~~sh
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

~~~sh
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

For four units, the following covers the cases in the draft. The general case is still incomplete. Each rank verifier takes c215 on standard input and reads its own named plane data in the working directory. The generators write those files. The skipped rank tests in the LP verifiers are counted as geometric cases and receive independent sweeps.

~~~sh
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

Optional reconstruction in a scratch copy uses python3 blockLP.py, python3 dverify.py build and python3 overify.py build. Check the resulting integer coefficient files independently with verifyblocks.py, dverify.py and overify.py. Different optimizer versions may select other dual lists. The archived lists are the ones checked in the run. Development notebooks, unneeded exploratory scripts, executables, credentials and the private paper are excluded from the archive.

Run three additions in the same directory as the run-two files. Keep all run-two inputs and rebuild test5 and ext4 as above.
```
python3 verify11.py
clang++ -O3 -std=c++17 plane11.cpp -o plane11
./test5 /dev/null pt11 <cfix
./ext4 qu11 2 <cfix
./ext4 qm11 3 <cfix
./plane11 <cfix
```
cert11 contains the 708 coefficient lists. The optional argument build replaces it using the optimizer. The verifier uses verify11.py, planes11.py, joint3.py, ofirst.py and their run-two dependencies. The ordered columns are the two Z inequalities, two inequalities per unit pair in lexicographic order, then triples in lexicographic order with two inequalities for fixed moments, none for the remaining forced additive triples, and one lower bound otherwise. Equalities use upper then lower. For each node visit the set of exceptions sorted lexicographically as in the verifier, depth first, skipping canonical nodes already seen. The integer output counts are in verify11.log and check11log.

For the second derivative lemma run
```
clang++ -O3 -std=c++17 stepopt.cpp -o stepopt
./stepopt 3 10000 80 32000 16 >opt80.replay
cmp opt80.replay opt80
```

For degree five with two or three odd units and an even multiple of three, use the following commands in this folder. All certificates are data. The optional search programs plan20.py and plan30.py are not required, and running them will replace d20cert and d30cert. The replay materializes large intermediate equation lists. Delete regenerated scratch files only after comparing results. Use the original c215 where loaded by the Python code and cfix on the direct sweeps.
```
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
```
The plane checkers must be run with NO argument. Any nonzero argument is a training mode that skips tests and is not a proof. Preserve slopes20 and slopes30. The column order is MKeys in design20.py and design30.py. Each d*cert row stores the rational equation system, the bound level, then pairs (coefficient, column index) with zero-based indices into forms expanded in its generation order. Both signs of an exact value are emitted upper first. See the paper for normalization and coverage. The stepopt.cpp main is renamed in files using only fast, so its return value is unused.

For the .05 refinement use
```
clang++ -O3 -std=c++17 strong.cpp -o strong
./strong 3 26000 50 80000 20 >opt50.replay
cmp opt50.replay opt50
```

For three odd units plus an odd multiple of three (31), compile without SAMPLE or NDEBUG and use no training argument. This is the final list, including the supplemental 207 node checks. The original auxiliary computation used 6705 rows plus 114 rows, with those outputs concatenated after shifting the latter row indices by 6705. The combined a31in suffices. The resulting a31out should have 316785 rows. Use the files reg31, state31, smoothin, and both opt80 and the earlier triple tables. The sampled programs and numerical slope selection are not needed.
```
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
```
The r31in stream starts each new stored set of exception rows with its negative size. Each other record contains a positive count, two base rows and that many indices of stored sets. The mask 23 has bits 0,1,2,4. In fast31log the progress indicator W counts planes passing the smallplane test. The last four lines give the final totals.

## Short relations and basis of coordinates

Use the full private run-three archive. The table in ranktwo.py checks the first short-relation bound independently of all degree-five parity programs. The checks in clump.py and basis.py give the additional basis bounds. Only the optional argument build to basis.py regenerates pbcert. The checker itself uses rational coefficients and needs no optimization call.

~~~
python3 ranktwo.py
python3 clump.py
python3 basis.py
~~~

## Counts by residue and parity at degrees six through eleven

Run the earlier small100, lo115b and low4data verifications as well. The odd-list energy calculation confodd.py is imported by the scripts below. Regenerating DA10 takes roughly half a minute. The auxiliary table uses the same compiled program as the 31 calculation. The only optional optimization mode for other.py or flat.py is a second argument after the degree. Omit that argument for replay. The last output line gives the degree, total number of count classes, number certified by the profile test, largest certified upper bound and list of successes in order (m,c,a).

~~~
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

## Incremental verification above 42

After c42.cpp, the degree bounds below five and above eleven are used. For each new maximum the executable checks only tuples containing that maximum. Use cfix throughout. The atom counts, numbers of visited nodes and minimum visited slacks are listed in increment.md and the inc*log files.

~~~
clang++ -O3 -std=c++17 inc.cpp -o inc
clang++ -O3 -std=c++17 tight.cpp -o tight
for n in 43 44; do ./inc "$n" <cfix || exit 1; done
for n in 45 46 47 48 49 50; do ./tight "$n" <cfix || exit 1; done
~~~

For an independent exact integration of the minimum visited witnesses in the saved logs, run python3 witness.py 50 in this directory. This cross-check only covers the witnesses.

Each separate run used less than ten minutes on the original machine. The executable upper input limit of 52 is not a verification claim. Only the explicitly listed sizes were checked.
