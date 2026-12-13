# Corrected run 5 replay

AI draft, not yet checked by a mathematician

This supplement replaces the withdrawn 5a, 5b and 5c files. Extract after run4d and run4e-addendum, using one directory. Run from that directory in ordinary Python with assertions enabled. Use the same NumPy and SciPy environment as in the preceding supplements. There is no Lean proof. Do not use the withdrawn files. They omitted the ratio 1 to 10 for two even nonunits in the minimal layer at three.

For the elementary audit, fixed-list checks and lower degrees, run

~~~
python3 lowaudit5.py
python3 verifyU5.py
python3 smaller5.py verify fixedsmct5
python3 miniver5.py
~~~

The audit includes 3920 primitive and scaled examples, all label comparisons on the grid and 27070 checks against the negative-score bound. It is a diagnostic. The arguments in the draft explain the unbounded cases. fixedsmct5 has 357 rows and minict5a has 547. The final external coverage in degrees six through nine is respectively 17, 3, 60 and 31 classes. Earlier counts in otlog6 through otlog9 use the preceding archive verifiers.

For degree eleven run each of these commands. The larger replays take several minutes apiece. They compute the integer residuals from the supplied coefficients. They do not use the numerical optimization stage.

~~~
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

~~~
python3 mixedcheck5.py verify 8,2,2 6,3,0
python3 ultra6.py
python3 verify901.py
~~~

The mixed check replays 60+24 and 132+180 branches respectively. The enumeration checks the stored list of 16 six-element high-energy sets. The last check replays 31 ordinary cases, two cases under the energy cap and the remaining high-energy case. The corresponding paper sections are in mixed5.md and nine5.md. The total for degree eleven is 334 of 341. The seven outstanding profiles are (6,1,2), (7,1,2), (7,2,2), (8,1,2), (9,1,2), (10,1,2), (10,1,3). The conjecture remains open here.

The next profile requires the two-unit savings for 4u and 10u in tail812.md. Use

~~~
python3 verify812.py
~~~

The 59 + 60 ordinary rows, one capped row and 14 forced rows plus the support test give 335 of 341.

The final nine-unit check uses the same savings. For tail912.md run

~~~
python3 verify912.py base
python3 verify912.py forced
~~~

This verifies 41 + 12 ordinary rows, three capped rows and 14 + 10 forced rows with mask coverage. The cumulative degree-eleven count is 336 of 341. The five profiles left are (6,1,2), (7,1,2), (7,2,2), (10,1,2), (10,1,3). This archive supersedes 5d and 5e. All run-five evidence is external to Lean.
