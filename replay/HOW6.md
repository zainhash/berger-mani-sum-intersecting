AI draft, not yet checked by a mathematician

# Sixth run verification

Extract the run4d, run4e-addendum, run5f and run5-712-addendum archives in order. Then add this supplement. Work in that directory with the existing Python, NumPy and SciPy environment and assertions enabled. Read the earlier replay guides for prior certificates. The old 5a, 5b and 5c archives have been withdrawn. This is an external calculation only.

For the last four degree-eleven parity profiles run

~~~sh
python3 -B s612/verify.py
python3 -B s722verify.py 1
python3 -B s722verify.py 2
python3 -B s101verify.py 2 3
~~~

These cover the four profiles left after the 712 supplement. The numbers of rational rows are 94, 182, 172 and 104 respectively, plus the fixed-list and support checks. The maximum ratio is less than .999958. The first script uses fork where available to recycle memory between rows.

For the argument with one unit in degrees six through nine run

~~~sh
clang++ -O3 -std=c++17 oddtight6.cpp -o oddtight6
./oddtight6
python3 -B singlecheck6.py replay scert6
~~~

The first check uses tripleT.cpp. The second checks all 471 rows and the coverage outside the stated omissions. No refitting is necessary. The labels base, single and full in the second output correspond to the three systems in single6.md. The older counts used in the draft are from the previous replay guides. The new contributions for m=1 are 0,5,1,12.

## Revision 6b

This includes 6a, replacing it in the extraction order. Run the following after the earlier steps, from the combined folder.

~~~sh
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

### Run 6c

Continue with these commands. Run 6c replaces both 6a and 6b.

~~~sh
python3 -B colverify6.py replay
python3 -B s89/check82.py
python3 -B -m s8mix.check2
python3 -B -m s9mix.tverify
python3 -B prog6c.py
~~~

There are 324, 25, 139 and 816 further rational rows, respectively. The profile counts at this point are 27, 15, 77 and 55. The score lookup uses the base cfix throughout.
