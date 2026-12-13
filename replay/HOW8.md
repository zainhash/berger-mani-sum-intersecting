AI draft, not yet checked by a mathematician

# Run eight

Overlay the latest run-eight supplement on the full run7n extraction as in HOW7.md and earlier guides. Earlier run-eight supplements are replaced. Use cfix. All commands below are for the combined directory with Python assertions on, NumPy and SciPy as before. This is external arithmetic. No Lean verification.

For (6,3,1,0) first run the three partial checks at the end of HOW7.md. The additional 24 rows are checked by the following commands. The first checks the two unbranched nonunit-source rows and nine unit-source rows. The second checks the two branched nonunit-source rows by six subcases each. The last checks the remaining three equivalent unit-source rows by one representative.

~~~sh
python3 -B left610.py replay 0 1 4 5 6 7 8 9 10 11 12
python3 -B mix8.py replay
python3 -B force8.py replay
~~~

For (6,4,2,4) use

~~~sh
python3 -B -m r8six4.run replay 2 4
~~~

Use python3 -B progress8.py for the cumulative counts. The files under r8root with "rep" in the name give local replay logs. The hunt is only an exploratory search, independent of the verification.

More degree six and seven profiles. The first command passes all 24 rows with no missing branches and no graph needed.

~~~sh
python3 -B bulk8.py replay 0 1
python3 -B -m r8six4.run replay 1 4
python3 -B -m r8six4.run replay 1 3
python3 -B -m r8six4.run replay 2 1
python3 -B -m r8six4.run replay 2 2
python3 -B -m r8six4.run replay 2 3
python3 -B r8seven3/replay.py 43
python3 -B r8many/verify510.py
~~~

For (6,3,0,2) the unrestricted and no-edge part except for the zero nonunit list is rem8. The unit-source and nonunit-source checks on all split rows use forceall8 and nonunit8. The zero list exception is z02. For (6,3,1,2) replay12 covers the exceptional row except for unit sources, which are included in forceall8.

~~~sh
python3 -B rem8.py 0 2
python3 -B forceall8.py replay 0 2
python3 -B nonunit8.py replay 0 2
python3 -B z02.py replay
python3 -B rem8.py 1 2
python3 -B forceall8.py replay 1 2
python3 -B nonunit8.py replay 1 2
python3 -B replay12.py
~~~

For the entire four-unit block in degree six use the first two commands below. These replace the individual four-unit commands earlier. The next commands verify further degree-seven profiles and the worker 3 supplements, all included here.

~~~sh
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

~~~sh
python3 -B rem8.py 0 3
python3 -B forceall8.py replay 0 3
python3 -B nonunit8.py replay 0 3
python3 -B nap8.py
python3 -B end03.py replay
~~~

For the next degree seven and eight profiles run

~~~sh
python3 -B r8seven3/replay.py 23
python3 -B r8many/verify520.py
python3 -B w3e/replaye.py
~~~

For all five-unit profiles in degree six run the following. The audit runs last.

~~~sh
nice -n 10 sh r8six5/replay.sh
~~~

The six even units and odd nonunit in degree seven require a C++17 compiler with signed 128-bit integers, followed by the rational price checks.

~~~sh
nice -n 10 clang++ -std=c++17 -O3 r8many/parity610.cpp -o r8many/p610
nice -n 10 r8many/p610
nice -n 10 python3 -B r8many/verify610.py
~~~

Six units in degree six use the following combined replay and auxiliary audit.

~~~sh
nice -n 10 sh r8six6/replay.sh 1 2 3 4 5 6
nice -n 10 python3 -B -m r8six6.audit
~~~

Further degree-seven replays and (9,4,1,4) from worker three follow.

~~~sh
nice -n 10 python3 -B r8seven3/replay.py 33 42 31 32 12 21 10 20
nice -n 10 python3 -B -m r8z.replay 01 14
nice -n 10 python3 -B w3f/replayf.py
nice -n 10 python3 -B w3f/checkcrt.py
~~~

For the 39+15+2 rows at (7,4,0,3) run

~~~sh
nice -n 10 python3 -B -m r8z.full03
~~~

These finish the three-unit profiles in degree seven.

~~~sh
nice -n 10 python3 -B r8seven3/replay.py 11 22 30
~~~

For (7,4,3,3) and (9,4,3,4) use

~~~sh
nice -n 10 python3 -B -m r8seven4.replay 3 3
nice -n 10 python3 -B w3g/replayg.py
nice -n 10 python3 -B w3g/inspectpairs.py
~~~

For (7,4,1,0) use both main and coincidence checks. The additional direct comparison uses exact phases. For (7,4,3,1), (7,7,0,1) and (9,4,2,4) use the following commands.

~~~sh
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

~~~sh
nice -n 10 python3 -B r8seven3/replay5.py 543
nice -n 10 python3 -B r8seven3/audit5.py
nice -n 10 python3 -B -m r8u.replay 15 25
~~~

For (7,5,2,4), (7,6,1,6), (7,6,0,1) and (9,4,4,4) use the following commands.

~~~sh
nice -n 10 python3 -B -m r8u.replay 24
nice -n 10 python3 -B -m r8v.replay 16
nice -n 10 python3 -B r8many/verify601.py
nice -n 10 python3 -B w3i/replayi.py
nice -n 10 python3 -B w3i/checkdouble.py
~~~

For (7,5,1,4) and (7,5,0,2) run

~~~sh
nice -n 10 python3 -B -m r8u.replay 14
nice -n 10 python3 -B r8seven3/small5.py 2
~~~

For (7,4,3,4) and (7,5,0,1) use

~~~sh
nice -n 10 python3 -B -m r8seven4.partial 34full
nice -n 10 python3 -B r8seven3/partial1.py
nice -n 10 python3 -B r8seven3/notens1.py
nice -n 10 python3 -B -m r8u.fixed replay
~~~

For (7,5,2,1) run

~~~sh
nice -n 10 python3 -B -m r8u.final2 base 21
nice -n 10 python3 -B -m r8u.final2 more 21
~~~

For (7,5,2,3) run

~~~sh
nice -n 10 python3 -B -m r8u.final2 base 23
nice -n 10 python3 -B -m r8u.final2 more 23
~~~

For (9,3,2,0) and (9,3,1,0) use

~~~sh
nice -n 10 python3 -B w3j/replayj.py
nice -n 10 python3 -B w3j/checkev.py
nice -n 10 python3 -B w3k/replayk.py
~~~

For (9,3,4,0) run

~~~sh
nice -n 10 python3 -B w3l/replayl.py
nice -n 10 python3 -B w3l/checkl.py
~~~

For (7,5,2,2) run the first line. The second checks sample phases for the three common root profiles. The third is only a search for violations on selected lists and supplies no part of the proof.

~~~sh
nice -n 10 python3 -B -m r8u.replay 22
nice -n 10 python3 -B -m r8u.samples
nice -n 10 python3 -B r8root/hunt7x.py
~~~

For the partial profile (7,5,1,1) the following cover 59 ordinary lists and two subcases of the remaining list.

~~~sh
nice -n 10 python3 -B -m r8u.part11 base 11
nice -n 10 python3 -B -m r8u.replay11 ten
nice -n 10 python3 -B -m r8u.replay11 plain
~~~

The further partial result leaves mixed branches 8 and 12 on row 31.

~~~sh
nice -n 10 python3 -B -m r8u.mixed11 replay 0 1 2 4 5
nice -n 10 python3 -B -m r8u.mixed11b replay 6 7 9 11 13 14 15 16 17 18 19 20
nice -n 10 python3 -B -m r8u.exact11 replay 3 10
~~~
