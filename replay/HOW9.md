AI draft, not yet checked by a mathematician

# Run nine

Use this supplement after the combined extraction through run8n, retaining cfix. Use Python with assertions and the existing SciPy and NumPy installation. Keep BLAS single threaded. All checks here are outside Lean.

For (7,5,1,1) first replay the partial profile at the end of HOW8.md, then the final two branches below. The search in r9u/test.py does not contribute to the proof.

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 python3 -B -m r9u.linked replay 8 12
~~~

For (9,3,3,0) replay worker 3's m supplement.

~~~sh
nice -n 10 python3 -B w3m/replaym.py
nice -n 10 python3 -B w3m/checkm.py
~~~

For (7,6,0,6) run the twenty-list verifier including the twelfths refinement.

~~~sh
nice -n 10 python3 -B -m r9six.final06
~~~

For (7,4,3,0) and (7,6,0,5) run

~~~sh
nice -n 10 python3 -B -m r9four.replay30
nice -n 10 python3 -B -m r9four.audit
nice -n 10 python3 -B -m r9six.final05
~~~

For (7,7,0,7) the script builds and checks the trilinear bound and verifies every residue list. Check that the C++ test says bad 0 and the twelve rows pass. For (9,4,5,0) use both n scripts.

~~~sh
nice -n 10 sh r9seven/replay7.sh
nice -n 10 python3 -B w3n/replayn.py
nice -n 10 python3 -B w3n/checkn.py
~~~

Additional grid checks for (7,6,0,5), then replays for (7,6,1,5), (7,7,0,6) and (9,4,2,0) follow.

~~~sh
nice -n 10 python3 -B -m r9six.check05
nice -n 10 python3 -B -m r9six.replay 15
nice -n 10 sh r9seven/replay6.sh
nice -n 10 python3 -B w3o/replayo.py
nice -n 10 python3 -B w3o/checko.py
~~~

The (7,6,1,1), (7,7,0,5) and (9,4,1,0) additions use the following.

~~~sh
nice -n 10 python3 -B -m r9six.full11
nice -n 10 sh r9seven/replaymany.sh 5
nice -n 10 python3 -B w3p/replayp.py
nice -n 10 python3 -B w3p/checkp.py
~~~

For the ordinary 73 and 72 rows of (7,5,1,2) and (7,5,1,3), the 15 positive nonunit-pair branches, nine branches with this excess removed and the 3200 direct samples use these commands. See r9u/split.md. The optional hunt.cpp only searches for violations.

~~~sh
nice -n 10 python3 -B -m r9u.set 2 3
nice -n 10 python3 -B -m r9u.checksplit
nice -n 10 python3 -B -m r9u.check60
~~~

For the profiles (7,7,0,2), (7,4,2,4), (8,3,c,a) with c and a in {2,3}, (8,6,2,6) and (8,7,0,1), all directories are now included. As elsewhere, work in the extraction directory and keep one BLAS thread.

~~~sh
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

~~~sh
nice -n 10 python3 -B w3q/replayq.py
nice -n 10 python3 -B w3q/checkpair.py
cmp w3q/OPEN.txt w3r/fromq.txt
nice -n 10 python3 -B w3r/replay31.py
nice -n 10 python3 -B w3r/replay211.py
nice -n 10 python3 -B w3r/checkr.py
~~~

The seven tests for row 75 have maximum 1988677516627/1989000000000. The twenty tests for row 55 have maximum 15559387389671/15561000000000. Separate direct comparisons cover 6720 sampled phases over all six exceptional rows.

~~~sh
nice -n 10 python3 -B -m r9u.finish 375 255
nice -n 10 python3 -B -m r9u.auditpin
~~~

For (7,4,0,4) run both checks.

~~~sh
nice -n 10 python3 -B -m r9four.replay04
nice -n 10 python3 -B -m r9four.audit04
~~~

Additional degree-eight checks for (8,5,3,5), (8,4,2,2), (8,5,2,5), (8,5,3,4), (8,5,3,1), (8,6,0,5).

~~~sh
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

~~~sh
nice -n 10 python3 -B -m r9u.replaytree 367
nice -n 10 python3 -B -m r9u.treeaudit
nice -n 10 python3 -B -m r9u.treeaudit 367
~~~
For row 63 with two odd units, cover absence of mixed gains on Z, then test the eight marks on Z. Number the marks from zero in the full list of pair and 4,5,6 choices produced by markslist, before restricting to Z. Use (1,2,6,8,10) for mark 4, (1,2,6,5,10) for mark 10 and (1,2,6,5,8) for mark 14. All three final tuples have magnitudes 1,2,3,5,6,8,10, with integral 79009/90000. The maximum of the 24 bounds is 24448939525891/24453000000000. The separate audit compares 1500 phases.

~~~sh
nice -n 10 python3 -B -m r9u.replaytree 263
nice -n 10 python3 -B -m r9u.treeaudit 263
~~~

For (9,3,1,2) use both scripts.

~~~sh
nice -n 10 python3 -B w3s/replay9.py 312
nice -n 10 python3 -B w3s/audit9.py 312
~~~

Additional degree-eight checks for (8,5,0,4), (8,5,1,4), (8,6,2,5), (8,6,1,5), (8,6,2,1), (8,6,0,1).

~~~sh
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

~~~sh
nice -n 10 python3 -B -m r9u.replaytree 379
nice -n 10 python3 -B -m r9u.treeaudit 379
~~~

The eight-odd-unit checks are self contained in w2odd.

~~~sh
( cd w2odd && nice -n 10 sh replay18.sh && nice -n 10 python3 -B coverage.py )
~~~

For four even units with two odd nonunits in degree seven run both checks.

~~~sh
nice -n 10 python3 -B -m r9four.replay20
nice -n 10 python3 -B -m r9four.audit20
~~~

Additional degree-eight checks for (8,6,2,3), (8,6,2,4).

~~~sh
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six23/packed12.py 23
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six23/audit12.py 23
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six24/packed12.py 24
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six24/audit12.py 24
~~~
There are 57 bounds including the nine direct integrations. The maximum is 818815451497/819000000000. The separate audit compares 4500 sampled phases. This completes (7,5,1,2) and hence all the five-unit profiles in degree seven.

~~~sh
nice -n 10 python3 -B -m r9u.replaytree 259
nice -n 10 python3 -B -m r9u.treeaudit 259
~~~

For (9,3,2,2) and (8,7,1,6) run these checks.

~~~sh
nice -n 10 python3 -B w3t/replay322.py
nice -n 10 python3 -B w3t/audit9.py 322
export PYTHONPATH="$PWD" TMPDIR="$PWD/w2seven16" CLANG_MODULE_CACHE_PATH="$PWD/w2seven16/localcache"
nice -n 10 clang++ -O3 -std=c++17 -dynamiclib w2seven16/replay718.cpp -o w2seven16/replay718.dylib
nice -n 10 python3 -B w2seven16/check718.py 1
~~~

Additional degree-eight checks for (8,5,2,4).

~~~sh
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2l/quick.py 524
PYTHONPATH="$PWD" nice -n 10 python3 -B w2l/qa.py 524
~~~

For four units, two odd, with three even nonunits in degree seven run both checks.

~~~sh
nice -n 10 python3 -B -m r9four.replay02
nice -n 10 python3 -B -m r9four.audit02
~~~

Additional degree-eight checks for (8,5,0,3), (8,5,3,2), (8,5,3,3), (8,8,0,5), (8,8,0,4), (8,8,0,6), (8,8,0,3), (8,6,1,3), (8,6,2,2), (8,7,1,2), (8,7,1,3), (8,7,0,2).

~~~sh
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

~~~sh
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

~~~sh
( cd w2sevenodd && nice -n 10 python3 -B seven.py && nice -n 10 python3 -B pairaudit.py )
nice -n 10 python3 -B w3u/replay352.py
nice -n 10 python3 -B w3u/audit9.py 352
nice -n 10 python3 -B w3u/auditprog.py
nice -n 10 python3 -B w3v/replay3.py 332
nice -n 10 python3 -B w3v/audit9.py 332
~~~

~~~sh
nice -n 10 python3 -B w3w/replay3.py 342
nice -n 10 python3 -B w3w/audit9.py 342
~~~

Additional degree-eight checks for (8,7,0,5), (8,7,1,5), (8,7,0,6).

~~~sh
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m705/check8.py 05
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m715/check8.py 15
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m706/check8.py 06
~~~

Additional degree-eight checks for (8,7,0,3), (8,5,1,2).

~~~sh
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m703/check8.py 03
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m512/check8.py 12
~~~

Additional degree-eight checks for (8,6,1,4), (8,6,0,3), (8,5,2,2).

~~~sh
export PYTHONPATH="$PWD"
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six14/packed12.py 14
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six14/audit12.py 14
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six03/packed12.py 03
PYTHONPATH="$PWD" nice -n 10 python3 -B w2six03/audit12.py 03
PYTHONPATH="$PWD" nice -n 10 python3 -B w2m522/check8.py 22
~~~

~~~sh
nice -n 10 python3 -B w3x/replay12.py 401 403
nice -n 10 python3 -B w3x/audit12.py 401 403
python3 -B r9u/laws8.py
~~~

All 51 degree-eight additions are included here. The separate w2 source archives are unnecessary for the inequalities. See r9u/MANIFEST.tsv for the original archive identifiers. The optional integrity check coverage8.py uses those original zip files in the worker-two directory.

Profile (7,6,0,4) uses 110 bounds on 60 lists.

~~~sh
TMPDIR="$PWD/r9six" CLANG_MODULE_CACHE_PATH="$PWD/r9six/cache" nice -n 10 clang++ -std=c++17 -O3 -dynamiclib r9six/labels.cpp -o r9six/labels.dylib
nice -n 10 python3 -B -m r9six.audit04
nice -n 10 python3 -B -m r9six.full04
~~~

The following steps close (7,6,1,4), then check partial profiles (7,4,1,2), (7,4,3,2), (7,7,0,3) and (7,7,0,4). Compile labels.cpp first as above. The last four commands check two complete degree-nine profiles.

~~~sh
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

~~~sh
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

~~~sh
nice -n 10 python3 -B w3ae/replay501.py
nice -n 10 python3 -B w3ae/audit12.py 501
nice -n 10 python3 -B w3ae/checkextra.py
nice -n 10 python3 -B w3ag/replay9.py 452
nice -n 10 python3 -B w3ag/audit9.py 452
~~~
