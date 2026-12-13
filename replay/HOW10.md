AI draft, not yet checked by a mathematician

# Run ten

Overlay on run9p, with the earlier files through run8n underneath. All computations are private and external to Lean. Keep cfix as supplied. Use Python with assertions, NumPy and SciPy, C++17 and one thread. Run each block from the extraction root. Generation-only fitting files are optional.

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
python3 -B progress10.py
bash r10/w3.sh
~~~

This first block replays the four new degree-nine checks and their audits. See w3af, w3ah, w3ai, w3aj argument.md and r10/w3.log. On platforms without macOS dynamic libraries replace the two fastcheck commands by the respective replay9.py checks and omit compilation.

For the fifth worker-three replay and degree seven (4,1,3) run

~~~sh
bash r10/ak.sh
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib r9four/fast.cpp -o r9four/libfast.dylib
bash r10/r413.sh
~~~

Check r10/ak.log and r10/re413 for the expected results. The C++ fitting library is loaded at import time but no fitting is performed by replay.py. Keep Python assertions and C++ assertions active. The four summary rows with first field 3 have 28,29,23,17 tests and respectively 0,1,0,1 iterated tests. Read r10/argument.md for details.

For (9,7,0,6) and (9,8,1,7) run bash r10/mini.sh w3al:706 w3am:817. This changes only the block size. The final summaries are in r10/alm.log. The corrected largest direct value in the (7,4,1,3) text is 46188399967/46200000000, the maximum over all four batches. The previous working text quoted the fourth batch alone.

After the r9six labels compilation from HOW9.md, the new six-unit verifications use one process at a time.

~~~sh
nice -n 10 python3 -B -m r10six.replay 13
nice -n 10 python3 -B -m r10six.audit 13
~~~

Compare r10/re613 and r10/a613. The maximum is over all 73 tests of 68 lists.

For (9,8,0,6) and (9,6,0,4) run

~~~sh
bash r10/mini.sh w3an:806
bash r10/ao.sh
~~~

These use smaller blocks than the original programs, reconstructing the same exact dual residual maxima. For the 16 connected templates at 604:10, skip empty blocks per template and assert that every template has a nonempty block. The checks are in r10/anlog and r10/aolog.

Partial work on (7,4,1,1) and (7,4,1,2) is also included, with no increase in the inventory pending full replay. The price files are bas, uni, m1, m2, abs1, abs2, db1, link1. Only the saved prices, proof text and final replay instructions are needed for checking.

For the last list of (7,7,0,4), index 44, use the previous 49 checks from HOW9 and then

~~~sh
bash r10/check704.sh
nice -n 10 python3 -B -m r10seven.audit 444
~~~

The three blocks check one, four and 51 inequalities, including overlapping tests. Compare r10/ck704, r10/au704. The audit covers 228 mixed pair integrations and 768 phase tests.

The last two rows of (7,7,0,3) extend the partial verification from HOW9. Run the following after the previous 704 build.

~~~sh
bash r10/aligned.sh
nice -n 10 python3 -B -m r10seven.pathcheck
nice -n 10 python3 -B -m r10seven.audit 310 349
bash r10/finish349.sh
bash r10/ap.sh
~~~

The first four commands verify the remaining seven path shapes at 10, check 1536 paths and 928 shifts, and verify the remaining 75 bounds at 49. For shape 2 in alog the initial maximum is already negative, so its nine lifts are handled together. The final command verifies (9,6,0,3), including the forced-edge tests.

For (7,4,2,3), (9,9,0,6), (9,9,0,5), after the preceding builds, use

~~~sh
nice -n 10 clang++ -std=c++17 -O3 -fno-modules -dynamiclib r10/pot.cpp -o r10/pot.dylib
bash r10/four3.sh
bash r10/mini.sh w3aq:906 w3ar:905
~~~

The four-unit replay uses new integer kernels and 97 price vectors. See r10/ck423 and r10four/brief3.md. The two nine-unit replays include the directed ratio-ten bound. The logs r10/aqlog and r10/arlog include the audit counts.

The six-unit check requires the run-nine native kernels. The 903 and 904 steps include the energy cross-check. From the top of the extracted overlay use

~~~
nice -n 10 python3 -B -m r10six.replay 03
nice -n 10 python3 -B -m r10six.audit 03
bash r10/mini.sh w3as:903 w3at:904
nice -n 10 python3 -B w3as/auditenergy.py 903
nice -n 10 python3 -B w3at/auditenergy.py 904
~~~

For the seven-unit degree-nine supplements and for the two partial degree-seven branches with disjoint doubles use

~~~
bash r10/mini.sh w3au:705 w3av:716 w3aw:726
nice -n 10 python3 -B w3aw/auditenergy.py 726
nice -n 10 python3 -B -m r10.rtwin
~~~

The degree-eight check12 paragraph has been corrected to the low cutoff 1/25 inclusive. The graph[2,1] data and the computation are unchanged. In s8mix/brief12.md read the same correction.

For 805, 544 and 615 in degree nine and partial four-unit degree-seven replays use

~~~
bash r10/mini.sh w3ax:805 w3ay:544 w3az:615
bash r10/kernels.sh
bash r10/early.sh
bash r10/re412m.sh
nice -n 10 python3 -B -m r10marks.check47
~~~

The two checkeasy steps for 64 and 65 have separate outputs in ck412m and ck65. The precomputed integer prices are signed, with the upper bounds reconstructed by verify in r8seven4.moments. Keep assertions enabled.

Run the remaining six-unit checks for degree seven with

~~~
bash r10/ck612.sh
nice -n 10 python3 -B -m r10six.replay 02
nice -n 10 python3 -B -m r10six.audit 02
~~~

See r10six/FOCUS.md for the marked cases and r10six/BRIEF.md for the ordinary ones. The 612 transcript separates 59 lists from the 42 checks on list 47.

For (7,4,1,1) use the r10/tris regeneration described above, then

~~~
bash r10/kernels.sh
bash r10/final411.sh
~~~

This is the concatenation of the replays in first1, masklog (degree-seven lists with one odd unit), ck47, ckrem, cktwin, ckee and ckw4. The split by residue list and lift is in degree411.md, masked.py, remaining.py, strong.py and checkee.py. For the new degree-nine checks use

~~~
bash r10/mini.sh w3ba:803
nice -n 10 python3 -B w3ba/auditenergy.py 803
bash r10/bb.sh
~~~

Degree nine, eight units, first four additions from worker two. These use the same joint bound, included once in the draft. Use

~~~
bash r10/802.sh
cmp cfix w2n810/cfix
(cd w2n810 && nice -n 10 python3 -B verify.py)
bash r10/811.sh
bash r10/816.sh
~~~

Profile 801 is excluded pending correction of the separate computation for list 0.

For (7,4,2,1), use the previous native prerequisites then run bash r10/four1.sh. The exact replay uses 124 initial bounds, 70 further ones and 168 on the remaining subcases. See r10/ck421.

Three additional degree-nine replays use

~~~
bash r10/801.sh
bash r10/be.sh
bash r10/w4a.sh
~~~

This supersedes the warning on 801. Use only the corrected w2n801b package supplied here in the directory w2n801. The corrected six aggregate keys use +4. The updated standalone replay of 79 bounds and the unchanged twelfth checks are recorded in 801final. W3be gives 441 and W4a gives 630.

### 10p

Replay the additional degree-nine profiles 631,625,412,636 in the indicated order with the thread settings above.

~~~
bash r10/w4b.sh
bash r10/bc.sh
bash r10/bd.sh
bash r10/w4e.sh
~~~

For the partial degree-seven computation on 412, compile r10marks/post.cpp into r10marks/post.dylib as in r10marks/NO.md. Run sh r10marks/abs-check.sh for ten additional absent-unit lists, with 64 lifts per list. The file precert supplies the preliminary price for 46 on lift 7 in r10.twounit. Other files in this profile currently include exploratory work.

### 10q

Degree seven profile 412 is complete. Follow r10/degree412.md after building all libraries for the earlier sections including r10four/canon and the post library in r10marks/NO.md. The three lines below give additional checks on the inventory, the projected laws and the labelled connected components.

~~~
nice -n 10 python3 -B -m r10.cover12
nice -n 10 python3 -B -m r10marks.audit
nice -n 10 python3 -B -m r10marks.audit71
~~~

Use the recorded price vectors. The scripts mixpost, pure12, pot12, projpost and both12 provide routines for the verifier and also contain unused fitting code. Only the arguments in checkpure12 enter the proof. Exploratory dual fits, in particular fmix, are unnecessary for replay. The first files for 422 are included for continuation.

### 10r

Degree nine 423 and 635 use the following two scripts with the thread settings above.

~~~
bash r10/bg.sh
bash r10/w4f.sh
~~~

In profile 422 the preliminary 125 bounds, 110 bounds on the final eight lists and 42 special cases at 18 and 23 have passed. The scripts r10four.replaylow and r10/end422.sh include additional work on the other lists. Only a complete 422 inventory counts.

### 10s

Profile 422 completes degree seven. Use r10four/brief2.md and r10six/B422.md and B1823.md, with all earlier compiled libraries. The complete replay after compilation is as follows.

~~~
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

For degree nine 433, run bash r10/bk.sh. The replay includes both supplementary audits. The exact state count is 102,910,500.

For degree nine 421, run bash r10/bf.sh. The replay includes both supplementary audits. The exact state count is 104,634,180.

Run python3 -B -m r10.open9 from the combined extraction root to list degree-nine profiles outside this archive. The local coordination log can contain later helper results awaiting the lead worker's replay. Only fully checked additions appear in progress10.py. The 721 experiment is separate and does not enter the count.

For degree nine 431, run bash r10/bh.sh. The replay includes both supplementary audits. The exact state count is 102,910,500.

### Partial work in 10u

Two of the seven lists for (9,7,2,1) have independent exact replays. After compiling w3aw/cost12.cpp as in w3aw/argument.md use python3 -B -m r10.check721. The numbers 0 and 6 each cover 484848 states. For the remaining five lists the full-state fitter in try721.py deliberately skips arrays above 680000 rows. Use a cutting-plane fit on batches and replay the price on all rows. The compressed native checker is required to agree with the standard model on a sample.

The partial verification of 632 needs the separate W4i archive. The script w4ipre.sh checks the first 24 lists. Its log is i631prelog despite the file name. This work contributes nothing to the certified count yet.
