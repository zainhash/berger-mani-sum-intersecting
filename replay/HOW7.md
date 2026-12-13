AI draft, not yet checked by a mathematician

# Run seven

Add the latest run-seven supplement after run4d, run4e-addendum, run5f, run5-712-addendum and run6c. Read HOW6.md for preceding steps. With Python assertions on and the same NumPy and SciPy environment as before, run from the combined folder

~~~sh
python3 -B base7.py replay
python3 -B oddmain7.py replay
python3 -B -m s8mix.check3
python3 -B -m s8mix.check4
python3 -B -m s9mix.odd
python3 -B -m s9mix.extras.odd6
python3 -B s89/j99/verify.py
~~~

Use cfix. Files starting r7 are logs. These checks use external arithmetic only. For counts after replay use python3 -B progress7.py.

For (3,3,3) in degree nine run

~~~sh
python3 -B -m s9mix.extras.audit
python3 -B -m s9mix.extras.verify 3
~~~

The corrected version has 98 rows. Discard any preliminary 104-row computation.

Continue the verification in degrees eight and nine with

~~~sh
python3 -B s89/j91/verify.py
python3 -B -m s8mix.check6
python3 -B -m s9mix.extras.verify2
~~~

For the new degree-seven blocks, second pair of degree-eight supplements and odd-unit degree-nine checks run

~~~sh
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

~~~sh
python3 -B vgrid7.py replay 0
python3 -B vgrid7.py replay 2
python3 -B compv7.py replay
python3 -B -m s8mix.check8
python3 -B -m s8mix.check9
python3 -B -m s8mix.check11
python3 -B -m s9mix.extras.verify31
~~~

Odd higher entry refinements in degree seven

~~~sh
python3 -B when7.py replay
python3 -B when07.py replay
python3 -B when14.py replay
~~~

Mandatory supplement to when7 and when07. Run the following. This replaces run7e, where the smaller neighbors of 4 and 8 with denominator five were missing from the coverage.

~~~sh
python3 -B retro7.py replay
python3 -B -m s9mix.extras.verify21
~~~

The first command checks 14 additional branches, and the second checks the extra mixed degree-nine profile (3,2,1).

For the additional 365, 405 and 204 rows run

~~~sh
python3 -B chain7.py replay
python3 -B chain37.py replay
python3 -B -m s9mix.extras.verify62
~~~

To complete the two-unit calculations and replay the further degree-eight and degree-nine additions, use the commands below sequentially. The first command is an extra direct histogram comparison. The next six are all required for (7,2,0,2).

~~~sh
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

~~~sh
python3 -B obrun6.py replay
python3 -B apfinish6.py replay
python3 -B -m s8mix.check16
~~~

The next five commands cover degree six with three units and (c,A) equal to (1,3), (2,3), (3,1), (3,2) and (3,0) respectively. The next four are the mixed degree-eight and degree-nine supplements.

~~~sh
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

~~~sh
python3 -B -m s8mix.check20
python3 -B s89/j88/verify.py
~~~

For three units and two odd nonunits in degree six, the three additional parity checks are

~~~sh
python3 -B multig6.py replay 0
python3 -B multig6.py replay 1
python3 -B multig6.py replay 2
~~~

The centered triple range used in the new degree-six checks can also be tested against the complete small100 list from the earlier archive.

~~~sh
python3 -B triple7range.py
~~~

For (6,3,1,1) the first script independently enumerates the orientation and residue choices. The second checks all 54 bounds, including the two choices of a nonunit source.

~~~sh
python3 -B orient6.py
python3 -B flexfit6.py replay
~~~

Partial (6,3,1,0), excluded from the count. Run all three together.

~~~sh
python3 -B pre610.py
python3 -B onlytest6.py replay
python3 -B start610.py replay
~~~
