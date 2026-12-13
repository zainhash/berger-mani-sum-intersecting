AI draft, not yet checked by a mathematician

# Degree eight in the Berger–Mani multiplier calculation

Private supplement to the main draft on Berger and Mani, [On sum-intersecting families of positive integers](https://arxiv.org/abs/2304.14167), Conjecture 1.2. The target in each profile is \(-\mathbb E h(T\cap S(t))\le1\) for eight distinct positive frequencies, with the unchanged cfix table. The entries of a profile after the degree count units modulo three, odd nonunits and odd units. These are external rational certificates. They do not establish the whole conjecture or constitute Lean verification.

## Scope and verification

Write a profile as (8,m,c,a). After dividing out common powers of two and three there is a unit and there is an odd frequency. Thus 1 ≤ m ≤ 8, 0 ≤ c ≤ 8−m, 0 ≤ a ≤ m and a+c ≥ 1. The number of such profiles is ∑ₘ ((m+1)(9−m)−1) = 148. The index in progress8.py accounts for 97 profiles certified in earlier runs. The final section reconstructs these 97 profiles from their certificates. It checks 60 by separate scalar computations and the other 37 with an additional arithmetic check on the original matrices. This supplement adds 51 disjoint profiles, for a combined count of 148. The 1648 new certificate rows include both ordinary residue lists and subcases. Across the new profiles the largest upper bound is 196871028147881/196875000000000 at (8,6,1,5). Each profile's bound is the maximum over its lists and any further cases.

The checks depend on the signed-energy and centered-moment estimates of the main draft. Assertions must be enabled. Use Python 3 with NumPy and SciPy, and one thread per numerical library. Find the archives w2*.zip and MANIFEST.tsv under notes/arxiv-2304.14167-w2. Run inventory.py there to check the inventory against the base, then catalogue.py to compare the archives with the working copies. The manifest gives SHA-256 digests. Run python3 -B coverage8.py --complete from there for a separate standard-library audit of the archive hashes, case labels, residue counts and union with original.tsv. That audit only checks the index and the listed case data. Replay the inequalities separately as below. Each replay assumes extraction of the indicated archives in the stated base. Set the following in each working directory.

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
export TMPDIR="$PWD" PYTHONPATH="$PWD" CLANG_MODULE_CACHE_PATH="$PWD/cxxcache"
~~~

Write χ for the character modulo three taking values 0, 1, −1 on the residues 0, 1, 2. The signed energy of a pair with positive coprime reduced magnitudes p,q is χ(pq)/(pq). For two units oriented to residue 1 modulo three, it equals the reciprocal of their signed reduced product. The energy of a list sums this quantity over unordered pairs. For degree eight the multiplier L(T) in the main draft is 1+E h(T∩S). Thus an upper bound of one on the expected negative score suffices. Let Y bound this negative score after averaging over translates. Let F be the array of retained statistics with expected value in a product K of intervals, convex hulls and zero sets. For any price vector p,

    E Y ≤ max_x (Y(x) − p·F(x)) + max_{u in K} p·u.

The first maximum is over a finite set containing representatives of all possible phase configurations. Taking maxima over blocks and then their maximum gives exactly the same result. The second maximum separates over the factors of K. The sum of k pair laws in a common convex hull lies in k times that hull, by averaging, with no independence assumption. All prices are integers with an indicated common denominator. A floating-point fit only proposes prices. Verification uses integer residuals and rational support maxima.

## Eighteen translates with three to five units

Use the degree-six five-unit eighteen-translate test from the main draft with eight entries, retaining all 28 pair marginals in the full version. Divide out common powers of two and three. Reverse signs independently to give units residue 1 modulo three and nonunits residues 0, 3, 9 or 12 modulo 18. This preserves hits almost everywhere. Sort units within odd and even groups, and select their first list lexicographically under common multiplication by 1, 7 or 13 modulo 18. This dilation preserves the expectation, the parity and all nonunit residues. Every profile in this table has at least one odd unit. A common rotation sends its residue to 1, so the lexicographically first list starts with 1.

Take 18 cells on each unit and six on every nonunit. Translation by one eighteenth adds the frequency on unit indices and one third of the frequency on nonunit indices, modulo the corresponding number of cells. Translate to put the first index at zero. For the units retain a least list under translation, simultaneous reflection and permutation within the residue classes. Enumerate all nonunit indices, sorted in each class. At residues 0 and 9 the reflected index has the same hit pattern over the translates and can be folded independently. Both stationarity tests and all pair tests use this same folding on the corresponding grids.

At each translate charge 3000 for a singleton and −3000 for no hits. For two hits subtract the least compatible pair cost, starting from 1582 and testing each cheaper reduced pair in cfix in both orders and relative signs. Require a common factor giving the signed residues modulo 18 and a common phase giving both cells, tested on the subdivision by the lcm of the two absolute reduced frequencies times their respective cell counts. The actual reduced pair passes both tests whenever its cost is cheaper. Drop the nonpositive charges for larger hit sets.

To justify using the same pair cost throughout a translated orbit, let g be a common multiplier witnessing the two residue congruences. A shift by h eighteenths carries a witnessing common phase to that phase plus hg/18 modulo one. This bijects the two support tests. Negating a coordinate of residue 0 or 9 leaves that residue fixed, reflects its cell outside a finite boundary set and changes only a permitted relative sign. Simultaneous reflection also preserves compatibility. Thus the least cost is invariant under all the reductions used here.

For each divisor d equal to 2 or 3 use the coarse grids with cell counts divided by d. The coarse index at the d-fold phase is the original index reduced modulo the coarse cell count. The sum of coarse histograms at the first d translates has the same expectation as d copies of this histogram at the d-fold phase, by uniformity. Use orbits under simultaneous translation, reflection and the same permutations and folds. For the pair laws use the run-seven CRT convex enclosures at reduced product cutoff 400, summed with multiplicity by residue type.

Add the centered triple intervals of the main draft as for five units in degree seven, omitting triples with exactly one unit. Each price multiplies the sum over the 18 translates of the product of three centered flags, divided by three, aggregated over the residue type. In particular the bounds for a common lowest layer apply also when all three residues belong to {3,12}, by division by three. Failure of the progression congruence before division still excludes a progression. For the extra column summing all unit triples use the looser five-unit bounds, valid here since there are at most ten unit triples and at most four progressions. With integer prices in units of 10⁻⁷, subtract the priced statistics from the score divided by 18000, take its maximum over the full grid, and add the support maximum for each pair law and each triple interval. This is exactly the rational verifier in r8u/moments.py. Its checks bound the two groups of integer products separately by 2⁶¹, leaving room for the score.

Order the signed unit frequencies. The number of progressions with any fixed middle entry is at most the smaller of the two side counts. Summing gives at most four for five or fewer entries. The aggregate upper bound therefore allows four progression triples and six other triples. The odd bounds used here are .616 and .180 respectively, and the general bounds are .715 and .310. Positive allowances for missing triples only weaken the bound. The lower endpoint −90 for the summed statistic allows ten triples at −1.5 with factor six.

In the second version keep just stationarity and the pair laws within each of the two groups of units and nonunits. The third version keeps just stationarity. In both, assemble any mixed radix code from its separate contributions for the two groups, adding them for the same translate and sign before minimization. The first unit index is zero. Its coarse index is zero at the multiple and on each of the first d translates for divisor d, since its residue is one. There are at most thirteen retained pair prices per state in the second version. Thus the absolute integer residual in these two versions is at most 54000·10⁷ + 18000·(10+13)·10¹⁰, within the signed 64-bit range.

There are (c+1)(9−m−c) nonunit lists. For the units, writing C(n,2) for the binomial coefficient, cyclically rotating the two residue triples gives (C(a+2,2) C(m−a+2,2) + 2δ)/3 orbits. Both nonidentity rotations fix precisely the balanced multiplicities, so δ is one if a and m−a are both divisible by three and zero otherwise. The same count applies to the special eighteen-translate cases with seven and eight units below.

Extract on run8n. The first three count columns refer to these three versions. The sample audit checks residue coverage and compares direct calculations on 40 states per list. It reuses the pair-cost tables. For the 110 stationarity-only rows in w2e and w2f it samples the general orbit routine, while the original price verifier uses the separate implementation in fast.py. The exact price check runs on the entire grid.

| m,c,a | Full | Within groups | Stationarity only | Maximum | Archive |
|---|---:|---:|---:|---:|---|
| 3,2,2 | 72 | 0 | 0 | 346465115947/346500000000 | w2c.zip |
| 3,2,3 | 48 | 0 | 0 | 2213450422203/2213750000000 | w2a.zip |
| 3,3,2 | 72 | 0 | 0 | 4199305829/4200000000 | w2d.zip |
| 3,3,3 | 48 | 0 | 0 | 78192592351/78203125000 | w2b.zip |
| 4,2,2 | 4 | 0 | 104 | 44998049/45000000 | w2f.zip |
| 5,0,3 | 0 | 19 | 61 | 2999603/3000000 | w2m.zip |
| 5,0,4 | 3 | 3 | 54 | 8998867/9000000 | w2j.zip |
| 5,1,4 | 2 | 0 | 88 | 5624827/5625000 | w2k.zip |
| 5,2,4 | 0 | 0 | 90 | 17994401/18000000 | w2l.zip |
| 5,2,5 | 1 | 0 | 41 | 14987917/15000000 | w2g.zip |
| 5,3,1 | 3 | 0 | 57 | 29995673/30000000 | w2i.zip |
| 5,3,2 | 0 | 4 | 76 | 9999511/10000000 | w2n.zip |
| 5,3,3 | 0 | 3 | 77 | 8997391/9000000 | w2o.zip |
| 5,3,4 | 3 | 0 | 57 | 140602/140625 | w2h.zip |
| 5,3,5 | 22 | 0 | 6 | 1496079543997/1496250000000 | w2e.zip |

Use the archive stem as P and concatenate the three digits m,c,a as C. These commands select the respective replay and audit.

~~~sh
case "$P" in
  w2[a-d]) nice -n 10 python3 -B -m "$P.d8" replay "$C" && nice -n 10 python3 -B "$P/audit.py" "$C" ;;
  w2[e-f]) nice -n 10 python3 -B "$P/fast.py" replay "$C" && nice -n 10 python3 -B "$P/audit.py" "$C" ;;
  w2[ghikl]) nice -n 10 python3 -B "$P/quick.py" "$C" && nice -n 10 python3 -B "$P/qa.py" "$C" ;;
  w2[jmno]) nice -n 10 python3 -B "$P/inner.py" "$C" && nice -n 10 python3 -B "$P/qa.py" "$C" ;;
  *) exit 1 ;;
esac
~~~

## Twelve translates with five to eight units

Orient units to one modulo three and odd nonunits to three modulo twelve. Among the odd units use residues 1 and 7, with at most half of residue 7 after common multiplication by seven. This preserves the even unit residues 4 and 10 and the even nonunit residues 0 and 6. An odd nonunit can be reoriented as needed. Try every multiplicity in each group. All rows here have at least one odd unit.

First consider the six-unit case. Use twelve translates and twelve cells in each coordinate. Translate one residue-1 unit index to zero. Sort indices inside each unit class, choosing the least unit tuple over all admissible anchors and simultaneous reflection. Complete each with every nonunit pair, sorted within equal classes. At residues 0 and 6 reflect indices individually to the lower six if needed, since negation preserves these residues and the hit set. Use −3000 on an empty translate and 3000 on a singleton. On a pair use minus the least compatible cost from cfix or minus 1582, whichever is larger. Test all signs and orientations, a compatible common multiplier modulo twelve, and membership of the index pair in the indicated ratio's exact joint support. Use zero for more hits. Multiply the sum by 3/2 and round upwards before applying divisor 18000.

For each of m equal to 2 and 3 put d=12/m. With index tuple x and residue tuple V match the sum of the coarse orbits of floor(((x+jV) modulo 12)/m), for j from zero to m−1, to m times the orbit of x modulo d. This follows by averaging the initial law over twelfth shifts and using invariance under multiplication by m. The orbits allow shifts by V modulo d, simultaneous reflection, individual reflection on residues 0 and 6, and sorting within residue classes. For m=2 the rows marked False whose residue list changes modulo six coarsen further by grouping residues modulo six, taking individual reflections on increments zero and three in that projection.

Use the run-nine pair hull at resolution twelve with the twelfth symmetries above. For each residue pair sum its orbit indicators over all index pairs of this type. Divide the centered product statistic by its usual scaling, or equivalently use nine times the joint hit count minus twelve for each pair. Its expectation is 24 times the signed energy. Apply the earlier general and odd upper bounds to all six units and to their odd and even parts of size at least three. Also use the earlier same-residue upper bounds on the odd subgroups of residues one and seven. The uniform lower endpoint −768 is weaker than the pointwise bound −180 on each sum. There are no triple tests. The exact checker uses integer prices at scale ten million.

Here is a derivation of the pair law. Write

    D_r(z,i) = 12 #{n in [0,r) ∩ ℤ with floor((12n+z)/r) = i} − r

for 0 ≤ z,i < 12 and r positive. Use the zero matrix at r=0. Counting integers in the interval [ir,(i+1)r) congruent to z modulo 12 shows that D_r depends only on r modulo 12 and has zero column sums. For coprime p,q > 0, write a uniform phase as (k+(z+θ)/12)/(pq) with k uniform modulo pq, z uniform modulo 12 and θ uniform on [0,1), independently. Conditional on z, the two indices have independent counts q+D_q(z,i) and p+D_p(z,j), normalized by 12q and 12p, because k gives independent residues modulo q and p. Averaging gives 1/144 plus (D_qᵀD_p)(i,j)/(12³pq). The same formula holds for signed q. In fact D_{−q}(z,i) = −D_q(11−z,i) by complementary residue intervals, and D_p(11−z,j) = D_p(z,11−j). This accounts for reflection of the second index. Simultaneous reversal handles negative p. Fold and sum entries over the prescribed pair orbits, retaining only directions compatible with a common multiplier giving both actual residues.

Let B be the vector of orbit sizes divided by 144. For each resulting correction vector R after summing D_qᵀD_p over the orbits and incorporating the sign of pq, use the endpoint B+R/(12³n). Start n at 401 for both directions of every residue pair with gcd(p,q,12)=1 and compatible common multiplier. Enumerate the coprime pairs of distinct magnitudes with |pq| ≤ 400, and lower n to the smallest product magnitude giving that direction, if any. Also keep B itself. An actual pair with product magnitude M has some retained direction and n ≤ M. Its law is the combination of B and that endpoint with respective weights 1−n/M and n/M. The auxiliary endpoints need not themselves be probability laws. The same argument applies at resolutions six and eighteen by replacing twelve in the matrix formula, coarsening any nonunit indices deterministically for the eighteen-grid test. In particular the cutoff places no bound on the allowed frequencies.

For all these profiles, phase translation and simultaneous reflection permute the input translates up to coarse symmetries and preserve the projected key at the multiple. Individual reflection at 0 and 6 preserves every hit bit, since the increment commutes with reflection. The two possible relative signs in the pair-support test absorb this reflection. All projected statistics used for that coordinate are folded. These are pointwise identities on the retained tests. No independent sign symmetry of the whole joint law is assumed.

Use six positions in the initial tuple and two in the completion. The six-unit case above occupies exactly those first six. Other counts use the following changes.

* With five units, position six is an odd nonunit oriented to 3. Use the same normalization on the first six coordinates. Apply energy bounds only to subsets of the first five.
* With seven units, keep one unit in the completion along with the single nonunit.
* With eight units, retain two unit indices in the completion. The search chooses their classes to reduce the grid size.

In every case a residue-one anchor remains in the first six positions. Sort within equal classes in each part separately. Even if a class straddles the two parts, every joint tuple has a representative, possibly with duplicates. Choose the subset for the energy test once for the frequency list, before varying the phase. The fine sorting never crosses its boundary. The pair sums and coarse histograms may merge common classes across that boundary since these are marginal identities. Each retained unit hits four times per twelve translates. Consequently a sum of the energy statistics on up to six units lies between −180 and 360 pointwise.

The number of residue lists here is (⌊a/2⌋+1)(m−a+1)(9−m−c). These factors count choices for the number of odd units of residue 7 up to interchange, even units of residue 10 and even nonunits of residue 6. All odd nonunits have residue 3. The price check uses all phase configurations, with the packed versions taking blocks of at most 180000 at a time. The separate audit compares the CRT formula against direct grids on compatible coprime pairs of distinct absolute values through 40 with both relative signs.

| m,c,a | Lists | Pair comparisons | Maximum | Archive |
|---|---:|---:|---:|---|
| 5,1,2 | 24 | 6831 | 2519847307/2520000000 | w2m512.zip |
| 5,1,3 | 18 | 6831 | 7649748299/7650000000 | w2m513.zip |
| 5,2,2 | 16 | 3897 | 2099679431/2100000000 | w2m522.zip |
| 5,2,3 | 12 | 3897 | 19685709483457/19687500000000 | w2m523.zip |
| 6,0,1 | 18 | 5356 | 10663007278867/10664062500000 | w2six01.zip |
| 6,0,2 | 30 | 5819 | 393718003289171/393750000000000 | w2six02.zip |
| 6,0,3 | 24 | 5819 | 1023656807721463/1023750000000000 | w2six03.zip |
| 6,0,4 | 27 | 5889 | 54834731407277/54843750000000 | w2six04.zip |
| 6,0,5 | 18 | 5098 | 5117949859160923/5118750000000000 | w2six05.zip |
| 6,1,2 | 20 | 3581 | 20472971647/20475000000 | w2six12.zip |
| 6,1,3 | 16 | 3581 | 16248162721529/16250000000000 | w2six13.zip |
| 6,1,4 | 18 | 3651 | 40948505118869/40950000000000 | w2six14.zip |
| 6,1,5 | 12 | 2860 | 196871028147881/196875000000000 | w2six15.zip |
| 6,2,1 | 6 | 1538 | 54592976657/54600000000 | w2six21.zip |
| 6,2,2 | 10 | 1935 | 2923989121/2925000000 | w2six22.zip |
| 6,2,3 | 8 | 1935 | 13646753683/13650000000 | w2six23.zip |
| 6,2,4 | 9 | 2005 | 97403486319101/97500000000000 | w2six24.zip |
| 6,2,5 | 6 | 1214 | 19685982353183/19687500000000 | w2six25.zip |
| 7,0,2 | 24 | 2569 | 131240408127457/131250000000000 | w2m702.zip |
| 7,0,3 | 20 | 2569 | 299988083/300000000 | w2m703.zip |
| 7,0,4 | 24 | 2639 | 8124285768289/8125000000000 | w2m704.zip |
| 7,0,5 | 18 | 2639 | 106633831568477/106640625000000 | w2m705.zip |
| 7,0,6 | 16 | 1848 | 5117531661952399/5118750000000000 | w2m706.zip |
| 7,1,2 | 12 | 1619 | 13649520511/13650000000 | w2m712.zip |
| 7,1,3 | 10 | 1619 | 146245563307733/146250000000000 | w2m713.zip |
| 7,1,4 | 12 | 1689 | 10236054203/10237500000 | w2m714.zip |
| 7,1,5 | 9 | 1689 | 5118234365352811/5118750000000000 | w2m715.zip |
| 8,0,3 | 12 | 1269 | 406162479993/406250000000 | w2m803.zip |
| 8,0,4 | 15 | 1339 | 56868574751237/56875000000000 | w2m804.zip |
| 8,0,5 | 12 | 1339 | 16249393868989/16250000000000 | w2m805.zip |
| 8,0,6 | 12 | 1339 | 568080825746657/568750000000000 | w2m806.zip |

Extract on the combined run9f directory. Let P be the archive stem and C the two digits c,a including any leading zero.

~~~sh
case "$P" in
  w2six05) nice -n 10 python3 -B "$P/replay12.py" "$C" && nice -n 10 python3 -B "$P/audit12.py" "$C" ;;
  w2six*) nice -n 10 python3 -B "$P/packed12.py" "$C" && nice -n 10 python3 -B "$P/audit12.py" "$C" ;;
  w2m???) nice -n 10 python3 -B "$P/check8.py" "$C" ;;
  *) exit 1 ;;
esac
~~~

## Six odd units and two odd nonunits in degree eight

Use the six-cell versions of the signed grids, pair laws and stationarity equations from the degree-six calculation. Orient units to 1 modulo six. Over six translates charge −3000 for empty, 3000 for one, and minus the least compatible pair cost on two hits, dropping nonpositive scores on more hits. Multiply the sum by three for divisor 18000. For each pair the sum of nine times the joint hit indicator minus one has mean twelve times the signed energy. Use the six-odd-unit bound 8901103/10000000 on total unit energy. No triple bound is used.

First take the nonunit pair energy at most 1/19. Above this, the reduced product must be positive in sign, odd and one modulo three, hence 7 or 13. If both frequencies are divisible by nine the only possible pair of cost 687 would have ratio 1 to 3, which is excluded even between a unit and a nonunit. Delete that cost and reuse the six-cell calculation. These two rows each have 300 states. Set one unit index to zero by translation, sort the units and retain their least tuple over translations and simultaneous reflection. Nonunit indices can be reflected separately and sorted, since their increment is three. All score and stationarity tests use these same symmetries.

Otherwise write the nonunits as 3g and 3Ng for N equal to 7 or 13 and g congruent to 1 modulo six after a possible simultaneous sign change. At a uniform phase t set L to the floor of 6gt and θ to its fractional part. With H=3N, use z=floor(Hθ) and the sorted six unit indices x obtained by subtracting L from the individual sixth indices modulo six. This subtraction is translation by −L sixths. The two nonunit indices after this translation are floor(z/N) and z modulo six. Use the same scores, unit energy and pair laws except for the nonunit pair, whose dependence is already exact. Give z the uniform distribution.

For m equal to 2 or 3 let e=6/m. At phase s the coarse fractional bin is ⌊H{egs}⌋. For a signed unit u the relative index is (⌊eus⌋−⌊egs⌋) modulo e. Sort these six relative indices. At the initial phase these are floor((z+iH)/m) and the sorted floors of ((x+i) modulo six)/m, where i is L modulo m. Conditional on z and the sorted x, all i are equally likely by translating by a sixth. At mt the same statistics are z and the sorted reductions of x modulo e. Equate the two distributions. This gives 9702 and 18018 states respectively.

From the combined extraction through run9f with w2six26 extracted inside it, run the following inside the extraction directory. The replay requires SciPy, NumPy and assertions. The supplied prices suffice for verification.

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
PYTHONPATH="$PWD" TMPDIR="$PWD/w2six26" nice -n 10 python3 -B w2six26/replay26.py
~~~

The maximum of the four rational bounds is 355947140190211/356250000000000. This is an external computation.

## Seven units with only one odd entry in degree eight

Use the earlier one-odd-entry lift formula. Denote the odd unit by A and write the seven even entries as 2ᴴ times (U,N), with U six units and N the sole nonunit. Take maximal H. Let k count the odd entries of U and c the parity of N, requiring k+c>0. These are reduced counts. At a uniform reduced phase s, set J to the hit bit of A. Among lifts to the original phase its hit frequency is

    p = 1/3 + (−1/2)ᴴ (J−1/3).

Indeed the odd A permutes the lifts, and each application of doubling gives the complementary half of the current bit. For H=1,2,3 the numerators over eight at J=0,1 are (4,0), (2,4), (3,2). For H≥2 the latter two cases suffice by linear interpolation with common score bounds.

Orient A and U to residue 1 modulo three. Use sixth indices and all six translates of s by multiples of a sixth, setting the A index to zero by translation. Give odd units residue 1 and even units residue 4 modulo six. N has residue 3c. Its index can be folded by reflection as both shifts 0 and 3 commute with reflection. Sort indices within interchangeable classes, retaining marks as singletons.

Use doubling and tripling stationarity. With m=2,3 and d=6/m, coarse indices (x+iv mod 6) div m at i=0,…,m−1 average to the law of x mod d at the multiple. Canonicalize modulo simultaneous translation by the residue vector, reflection, class permutations and folding N. Shifting the fine phase permutes these m terms up to coarse translation. Use the projected pair hull of r9six.grid at six cells. Include coincidence for A with any odd unit in U, since reduction allows equality. When mode is nonnegative, at most one member of a class of size b can coincide with A, since the reduced units are distinct. Adjoin the combinations of one coincidence with b−1 copies of each ordinary endpoint. With mode equal to −1 the verifier permits the unrestricted coincidence endpoint, a weaker constraint.

On odd U, even U and all U impose the DA10 energy bounds by group size and odd count. For each pair sum (3I−1)(3I′−1) over six translates, giving mean twelve times its energy. For triples sum centered products divided by three, with mean twice the centered moment. Use the established odd bounds [−.280,.616] or general bounds [−1.5,.715], lowering upper bounds to .180 or .310 outside progressions, with at most floor((n−1)²/4) progressions in a group of n. Rows with a specified mask also use the earlier triple bounds grouped by residues on U,N. For triples involving N the upper bound is 1.2 and the lower bound is −.5 if odd or −1.5 otherwise. For nonodd triples without a signed zero sum modulo six use −.6. For U triples the lack of a progression congruence gives the improved upper bounds.

The scores in thousandths are −3000, 3000, minus the pair cost and zero for zero, one, two or more hits. For a pair in U,N begin with 1582 and use the least smaller cfix value compatible with both residues and indices. For each ordered primitive signed ratio (a,b), test a common factor modulo six and index support on the 6 lcm(|a|,|b|) grid. Reflection of N just changes its sign. For A against a unit use 1073 except for H=1 against odd reduced units where 376 suffices. Against N use 1500 except at H=1 and c=1 where 285 suffices. These follow from the two-adic orders in cfix. Average the two alternatives for A with probabilities p and 1−p.

Only at H=1 and (c,k) in {(0,3),(1,2),(1,3)} refine these costs. Mask bit 1 marks presence of the unique original A to unit ratio 7 to 10, placing its reduced unit first. Others then cost at least 918. Mask bit 2 marks the original A to nonunit ratio 5 to 6 for c=1, without which its cost is at least 1359. Require the marked pair laws and supports of (7,−5) and (5,3) on reduced phases. The support filter for (5,3) accepts all three folded nonunit indices when the first index is zero. Indeed cells 0, 36, 72 in the 90-cell subdivision give (0,0), (0,1), (0,2), respectively. Thus using the unfolded support in this filter discards no possible value. When both occur also impose the exact joint law of (35,−25,21), conditioned on first index zero and folding the last. The internal pair (25,21) costs 1582.

For c=1,k=2 with both marks, split further according as the other odd reduced unit has magnitude 7 in those common units. In its absence the costs with A and N are each at least 1500. In its presence include the signed member −7 in the joint law, use pair (5,−1) with A, and charge 687 against N and 1582 against the first unit. In the marked laws conditioning on the first index being zero agrees with translating to that index, since all six translates act transitively on the first index.

For c=0,k=3 split on whether N has two-adic order one or higher. In the first case each even unit costs at least 687 against N. In the second each odd unit costs at least 1500 against N. When the first mark is absent split on the original ratio 5 to 2 between A and a unit. If present put this odd reduced unit first and use its exact support and projected law (5,−1), charging 918. Other odd units cost at least 1500 against A.

Round the average score times 18000 upwards. The existing exact verifier applies integer prices scaled by 10⁷ to the stationary, pair, marked and moment terms. All 51 rows pass with maximum 37474219586917/37500000000000. The auxiliary checks compare five marked grids, 92 primitive pair grids and 4123 lift values. From the combined run9f directory with w2seven01 extracted inside it run

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 PYTHONPATH="$PWD"
nice -n 10 python3 -B w2seven01/replay01.py
nice -n 10 python3 -B w2seven01/audit01.py
~~~

There are 13 possible pairs (c,k) and three lift endpoints. Replacing three of the 39 base rows by six, five and four rows respectively gives 51 checks.

## Degree eight with six odd units, one even unit and one nonunit

Use the signed-circle draft's even-degree scores and the eighteen translates. In order, record the six odd units, the even unit E and the nonunit. Orient units to be 1 modulo three and sort the odd residues. Reduce by simultaneous multiplication by 1,7,13 modulo 18. The odd types are 1,7,13 and the even types 4,10,16. Orient the nonunit to 3 or 9 when odd, 12 or 0 when even. This gives 28 times two lists.

For units record the eighteenth index and for the nonunit the sixth index. Write d for these resolutions and w for the vector of shift increments, dividing the nonunit residue by three. Use the usual least code for the first six indices modulo reflection, translation and permutations of equals. With a residue-one anchor h and orientation s in {1,−1}, the restored digits are

    s(xᵢ−wᵢxₕ)+[s<0](wᵢ−1) modulo dᵢ.

Keep every E index and nonunit index, folding the latter by reflection when its increment is 0 or 3. In those cases reversing the nonunit alone preserves its residue and hits. For exactly two hits use the least applicable pair cost from allpt6.costs. Test the signed primitive ratio against the residues using a common factor modulo 18 and against the observed pair indices on its full joint grid. Charge −3000 on empty sets, +3000 on singletons, minus the pair cost on pairs and zero otherwise. Sum over all eighteen translates.

For r=2 and 3, put D=d/r. At each of the r input points use the indices floor(((x+kw) mod d)/r), where 0≤k<r. At the multiple use x modulo D. Canonicalize by simultaneous translation, reflection and permutations within the original residue groups, again folding nonunits when applicable. These stationarity terms are unchanged by choosing a representative on the original grid. In particular translation permutes the r input points up to coarse translations. Canonical codes are indexed after sorting distinct values. To compute the lookup table efficiently, fix the first input digit to zero and compute codes for each permitted coarse translation and reflection separately on the two parts (six odd units, remaining two entries), filling omitted digits with zero. The sum is the full code before minimization. For the tables used in the test, the first digit is already zero.

When the merge bit is one, use even E indices j only. They also represent j+1 because the hit mask is unchanged, including after every translate. Take the smaller pair charge separately for each pair involving E. In the tripling equations, divide the coarse E index by two and round down, reducing its resolution from six to three and its translation increment to w_E/2. This index agrees for j and j+1 at every input and at the multiple. In particular the latter is floor((j mod 6)/2). This operation respects reflection and translation. In the doubling equations the input indices also agree, while the index at the multiple may differ. Use the larger of the two prices at that multiple in the upper residual, since its stationarity coefficient is −2.

Prices are integers of magnitude below 10¹⁰ at scale 10⁷. Subtract the two stationary differences, multiplied by 18000, from 10⁷ times the integer score. The sum of absolute coefficients is ten, so residuals fit signed 64-bit integers. Dividing the exact largest residual by 18000·10⁷ bounds the desired expectation. The separate check compares the C++ result with a direct eighteen-translate computation on ten sampled cells per list and compares the factored stationarity lookups across all coarse translations, reflections and within-class sorting.

From the combined run9f directory with w2seven16.zip extracted there use

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 PYTHONPATH="$PWD"
nice -n 10 clang++ -O3 -std=c++17 -dynamiclib w2seven16/replay718.cpp -o w2seven16/replay718.dylib
nice -n 10 python3 -B w2seven16/check718.py 1
~~~

At (8,7,1,6) all 56 rows pass across 164281176 states with maximum 89993129/90000000. There are 560 independent direct residual comparisons and 64260 coarse lookup comparisons. These are external checks.

## Eight units with seven odd entries

Use the notation and cfix of the main draft, through run9f. Orient the eight frequencies to be 1 modulo three. By multiplying all frequencies by 7 if necessary let m ≤ 3 count the odd entries congruent to 7 modulo 12. The other odd entries are 1 modulo 12 and the even entry e is either 4 or 10 modulo 12. Common dilation preserves the mean and multiplying 4 or 10 by 7 leaves its residue unchanged.

Retain the twelfth indices of all eight entries at a common uniform phase. On the odd positions take the least tuple up to adding the vector of frequencies V times any integer, simultaneously reflecting the indices x to 11−x, and sorting within classes. Keep every index of the even entry, retaining possible duplicates. The first odd class has minimal representative beginning with zero. Taking a minimum in the first class before testing the second class is sufficient.

For r=2,3, let d=12/r. Equate the averaged histogram of d-bin configurations at the r phases t+k/12, k from zero to r−1, to that at rt. The respective indices are floor(((x+kV) mod 12)/r) and x mod d. In each histogram identify common translations by V modulo d, simultaneous reflection and permutations of entries of the same residue modulo d. For d=4 first reverse the indices of residue-7 odd entries and their signs so that all seven odd entries have residue 1. These equalities follow from measure invariance. Translating or reflecting the original twelfths just permutes the r phases up to the stated symmetries. In particular a shift by r twelfths translates the d-bin indices by V.

At 4t, use the usual pair and triple statistics on the two odd classes, all odd entries and all eight. Use the same-residue upper bounds of s89/j88 and the existing odd-list and parity estimates for seven and eight. For the odd triples use the lower bound −.280, the ordinary upper bound .180 and the additional .436 at most floor((n−1)²/4) times by the ordering of the middle. The all-unit upper bound similarly uses .310 and .405. Bound the signed cross energy with the even member by the first seven directed products of the respective two-adic gap. For e=10 the products are 10,10,22,22,34,34,46. For e=4 the gap is at least two. Gap two gives 4,28,28,52,52,76,76, gap three divides the gap-one sum by four, and higher gaps decrease by factors of four.

To see the product counts, write the positive reduced product as 2^h times an odd number. The odd number is congruent to 2 modulo three for h odd and to 1 for h even. For h=1 the first four possible odd parts are the primes 5,11,17,23. For h=2 the first four are 1 and the primes 7,13,19. Each prime gives two ways to distribute the odd part between the two coprime entries, while 1 gives just one. The fixed even frequency determines the odd partner uniquely for each ratio. For h+2 the same products are multiplied by four. Thus the upper bound 1.563263 on the energy of all eight used in the code also follows from the seven-odd bound 1.0928816 plus the larger of the two displayed sums of reciprocals.

The distance identities for odd pairs can also be checked directly from the twelfth matrices above. For like classes take the distance of y−x from zero on the cyclic group. For different classes take the distance of y−7x−3. Index distances by j=0,…,6 and let wⱼ equal one at 0 and 6, two otherwise. For a single pair put R=3·1[x≡y modulo 3]−1. The centered vector in the test is

    Fⱼ = 2(12·1[distance=j]−wⱼ) − wⱼ(12·1[j≤K]−2K−1)R,

where K is zero for like classes, three for different classes. The CRT matrix gives E R = 2/(pq) on the signed coprime pair (p,q). Multiply E F by pq/2. In the four reduced residue cases (1,1), (1,7), (7,1), (7,7), the resulting vectors are zero, zero, −24·(0,1,0,0,0,−1,0) and 24·(1,−2,1,0,−1,2,−1) respectively. Indeed, sum the entries of D_qᵀD_p in each distance class and divide by 144 before subtracting wⱼ(12·1[j≤K]−2K−1). Thus for each group the verifier can annihilate the indicated direction using its coordinate equal to one. The calculation uses the reduction of each signed odd pair by a gcd oriented to one modulo six. A common factor of residue 7 can interchange the two reduced possibilities within each group. The script laws8.py checks these four vectors, the four mixed vectors below, the marked supports for (5,3) and (5,2), and the bound on the total energy. Its separate direct check of the signed CRT formula through 24 is supplementary.

For a mixed pair with odd index x and even index y let j=y−ex modulo 12, identified with e−1−j by reflection. Use six times the indicator of its class minus one. Dividing the signed frequencies by a signed common gcd that is 1 modulo 6 gives normalized residues a=1 or 7 and b=e. The corresponding expectation divided by signed energy is given below, ordered by the lesser representatives of j.

| e | a=1 | a=7 |
|---|---|---|
| 4 | 8,8,−4,−4,−4,−4 | 20,−4,−28,20,−16,8 |
| 10 | 2,2,2,2,2,−10 | 14,−10,14,−10,2,−10 |

The same twelfth CRT formula applies to coprime odd and even frequencies. Each displayed pair of residues itself has gcd one. Hence compute the coefficient using these representatives directly on 12ab equal bins with labels floor(i/b) and floor(i/a) modulo 12. Subtract the first vector and eliminate the direction of its difference with the second exactly as for the odd pairs. Use the sum over the pairs of each class. All pair prices use retained statistics invariant under the initial symmetries.

At t+k/12 for k=0,1,2,3 sum the scores over the three thirds. Use −3000,3000,−1500,0 for zero, one, two, or more hits, with possible gains on mixed pairs. The sum divided by 12000 bounds the objective upon averaging. In ordinary rows a tag 100a+b allows one odd partner in ratio a to b with the even frequency. The four possibilities with positive gains in cfix are 710 and 502 at e=10, or 104 and 508 at e=4. In each the oriented signs agree. Check a common factor modulo twelve producing the actual residues and the joint grid labels over 12ab equal cells. For each allowed ratio apply its gain times the largest number of the four phases in which a compatible odd position is the sole partner of the even entry. The support test is invariant under translation and reflection by the existence of the common factor. A tag missing from a row is assumed absent. This restriction applies only to possible gains.

### Single distinguished pair

In getm require exactly one of the exceptional ratios, write it a:b and give the odd partner oriented residue c. The first retained index is this partner's, normalized to zero by translation. The even index y then lies in the class of y−e x before normalization since ec=e modulo 12. Reflection followed by renormalization identifies j and e−1−j. Keep the lesser representative. Compute the exact masses of these classes on the 12ab bins above and impose them as equalities. In particular incompatible values are excluded. The six other odd indices remain arbitrary, sorted within their two classes. Only the designated partner receives its exceptional gain. Use the previous pair tests and the odd energy tests, including the same-residue remainder after removing this mark. No triples are needed on these rows. A cross-class pair can be read in either order. Reversing order multiplies the signed difference by −7 modulo 12. On folded indices this interchanges positions 1 and 5 and preserves the span used in the test.

### Retaining class labels

For the remaining rows use the same two distributional identities at d=6 and 4 but keep the original odd classes separate even when the residues agree after reduction. Sort only within each group of indistinguishable indices and leave any marked positions distinct. Use the least code up to translation by V and reflection, with the ranks of the sorted group tuples combined in mixed radix. The function labels computes this code on the Cartesian product of the coarse group histograms and renumbers minima in increasing order. These rows need no pair tests.

For m=2 and e=10 the odd entries have singleton counts W over the four shifts in columns shared only with the even entry. Give gain 1124 times the largest W and gain 582 times the lesser of the second largest W and the largest W eligible for ratio 5 to 2. Eligibility requires y−10x to be one of 0,2,4,5,7,9 modulo 12 by the same 120-cell test. If the latter eligible entry attains the unique largest W, swapping the two W values to give the larger coefficient the larger count only increases the bound. This also covers either or both gains absent.

At m=3 and e=10 split into no exceptional partner, just the 5 to 2 partner, just the 7 to 10 partner, and both. For each of the three nonempty cases try both possible classes c of the first partner. With one mark retain the possible even indices as in the preceding single-pair test. If just 7 to 10 occurs, also impose the exact masses computed there, by adding the residual maxima for the even indices with their prescribed weights. Include the energy bounds on the two odd classes, all odd entries and the remainder of the marked class. The remaining cases with marks need only the possible indices.

If both ratios occur, the marked odd entries and the even entry are proportional to 7,25,10 in that order. The two odd residues are c,8−c since their ratio reduces to 7 modulo 12. Enumerate the 4200 intervals of length 1/(12·350), where 350 is the lcm of 7,25,10. For the three twelfth indices a,b,y normalize the first to zero and keep b−7a, y−10a modulo 12 for the other two. Restrict the last index to the lesser representative under j↦9−j. This orbit enumeration is valid for every common factor by preservation of uniform measure. Reflection followed by the normalizing shift preserves the support and exchanges the two choices. In all marked rows of fixed only actual designated partners receive the corresponding gains.

### Coverage and verification

In seven-final.ct keys are m,e,t,c with c zero when no mark is prescribed. The seven t=−1 rows are the ordinary calculation. They allow both possible gains for e=4 and m≤2, only 508 for e=4 and m=3, both possible gains for e=10 and m≤1 and no gain for e=10 and m=3. The two t=104 rows cover the other case at m=3 and e=4 because 104 and 508 require different exact two-adic orders. Code −2 is the two-largest-count calculation at m=2 and e=10. The codes 502,710,0 with c=1 or 7 give the six nonempty marked cases at m=3 and e=10, with 0 meaning both ratios.

All prices have scale 10⁸. Multiply the score by this scale, subtract 12000 times the sum of the priced statistics and use the maximum residual divided by 12000 plus the priced rational bounds, all divided by 10⁸. Use the weighted maxima described above when applicable. The code uses signed 64-bit residuals. In ordinary or getm rows there are at most 60 moment prices, each of magnitude at most 10⁹, with coefficients of magnitude at most 3000, and at most seven stationarity terms of magnitude at most three before pricing. In the other rows the price bound is 10¹⁰, there are at most four moments of magnitude below 100 and the stationarity counts have absolute sum at most ten.

Extract w2sevenodd.zip and enter w2sevenodd. Use only seven.py and seven-final.ct, with Python, NumPy, SciPy, fork and assertions.

~~~sh
export TMPDIR="$PWD" OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 10 python3 -B seven.py
~~~

All 16 rows passed. The maximum was 124990080668479/125000000000000. As a separate check, run the following for all 365 coprime oriented mixed pairs with magnitudes at most 60.

~~~sh
nice -n 10 python3 -B pairaudit.py
~~~

## Degree eight, eight odd units

Use the notation, sufficient inequality and cfix of the main draft. Orient the frequencies to 1 modulo 3. Their residues V modulo 18 are 1,7,13. Dilation by 7 cycles these classes and preserves the integral, so keep one of each cyclic class of multiplicity triples. There are 15. In each list the first class is largest, possibly tied.

At uniform t record all eight eighteenth indices x. The hit masks of entry i record the shifts h=0 through 17 for which xᵢ+hVᵢ lies in [6,12) modulo 18. The upper score in units of 1500 is −2,2,−1,0 for zero, one, two, or more hits respectively, since no cheaper pair in cfix consists of two odd units and larger sets have nonpositive contribution. With A,B,C the masks of at least one, two, three hits and c the bit count, the sum is

    Y = 2(c(A)+c(A∖B)−18) − c(B∖C).

The required upper bound in target units uses Y/12, corresponding to division by 18000 on the thousandths scale.

For r=2,3 put d=18/r. Form a key on d-bin configurations by quotienting by common translation by an integer multiple of V, simultaneous reflection j↦d−1−j and permutations within each of the original three residue classes. The r keys of the tuples floor(((x+kV) mod 18)/r), 0≤k<r, have the same averaged distribution as the key of x mod d. Indeed these are the observations at t+k/18 and at rt, all uniformly distributed. Thus for any prices on the keys the weighted sum with coefficients 1,1,−2 for r=2 and 1,1,1,−3 for r=3 has mean zero. The sum is unchanged by the analogous symmetries on the fine grid, since translation by r steps gives coarse translation by V, and reflection reverses the order of shifts up to coarse translation.

The program enumerates sorted fine tuples, minimizing the first group under the common translation and reflection. A minimum has a zero first entry. In either orientation the other first-group indices after making position i zero are the signed differences from that position. All sorted choices for the other two classes are retained, including any duplicates from a tie. For the coarse keys rank a sorted n-tuple z of d-bin indices by the sum of binom(zᵢ+i,i+1) for i=0,…,n−1. Adding i gives a strictly increasing list, and the sum counts earlier lists in order by largest differing position. Combining the three ranks in mixed radix is injective. Atlas takes the minimum code over all 2d symmetries and renumbers the minima in order. There are fewer than 1.3 million combined coarse codes per list per divisor and at most 7212780 retained fine configurations on any list. All ranks, offsets, binomial coefficients through row 26 and masks fit signed 32 bits. For prices p of magnitude below 10¹¹ the maximum of 10⁸Y minus 12 times the signed price sum fits signed 64 bits, since the sum of absolute coefficients is ten. Dividing by 12·10⁸ gives the exact bound. The floating minimizer in phase.py is unused on replay.

Extract w2odd.zip separately and enter w2odd. From the directory containing phase.cpp, phase.py, phase.ct, replay18.sh and replay18.py run the following with clang++, Python, NumPy and SciPy. The verifier uses fork to release the data after each list.

~~~sh
nice -n 10 sh replay18.sh
~~~

All 15 lists pass, with maximum 4685327/4687500. As a separate count, coverage.py checks all 45 multiplicity triples and uses Burnside’s lemma on the first class. For a permutation of the 18 bins a fixed histogram is constant along cycles. Each cycle of length h therefore contributes a factor 1/(1−x^h) to the histogram generating series. Extract the coefficient for the prescribed class size, average it over all 36 rotations and reflections, and multiply by the multiset counts for the two remaining classes. This gives 30812773 states in total, agreeing with the enumerator. The largest coarse table has 1225125 entries. Run python3 -B coverage.py after the shell replay.

## Independent checks on the new prices

The files in `notes/arxiv-2304.14167-w2/independent8` give a second implementation for 598 of the 1648 new rows. The inputs from the original packages are the residue keys or list numbers, the choice of price layout and the integer prices. The verifier reads these records directly, without importing any of the original verification or optimization routines.

The separate calculation for all 488 ordinary twelfth-grid rows uses direct interval counts for every coprime pair of distinct magnitudes p,q with pq ≤ 400. For positive signs the indices are ⌊k/q⌋ and ⌊k/p⌋ modulo twelve on interval k of the subdivision into 12pq parts. For the opposite relative sign reflect the second index. For larger products use both endpoint directions at 401 as derived above. Price the energy sums by distributing their coefficients over the constituent pairs. For each price the independent calculation adds the exact support maximum to the residual maximum. The largest bound in each of the 31 profiles agrees with its table entry.

The second calculation for the 110 stationarity-only rows in w2e and w2f directly minimizes each coarse word over all translations and both signs. Their separate maxima are 1247421/1250000 over the six rows of (5,3,5) and 44998049/45000000 over the 104 rows of (4,2,2). The first maximum applies only to this subset of six, since one of the other 22 rows gives the larger maximum in the table.

In both calculations set the first index to zero, sort only within classes with the same increment and the same role, and retain all fine tuples including both reflections. For the twelfth-grid energy sums the roles distinguish the first six positions from the last two. With d cells and b free labels in a class the number of sorted tuples is the binomial coefficient C(d+b−1,b). Multiplying over classes gives an independent count for each row. The two scans respectively visited 3,116,018,448 and 353,949,912 configurations. The price bounds and the number of summands give the signed 64-bit limits checked by the wrappers. All rational support calculations use arbitrary precision.

The second implementation was extended to all 1648 rows of the 51 new profiles. The final section treats the earlier 97 profiles separately. The independent code reads price data from the original archives. It uses the multiplier in the main draft and the reductions in this supplement. It does not import the original checker or any fitting code.

For the remaining ordinary eighteen-translate rows, use the same enumeration as in the separate 110-row test. The full version recomputes triple statistics by multiplying the three centered flags at each translate. The version with only within-group pairs omits these statistics and all cross-group pair prices. In both cases the verifier builds each pair's price function directly on the two-index grid. For a positive primitive pair a,b the eighteenth labels on interval k of the subdivision into 18ab parts are ⌊k/b⌋ and ⌊k/a⌋ modulo eighteen. Reflect the second label for relative negative sign. For six cells divide its corresponding eighteenth label by three and round down.

For products greater than 400 the formula for twelfths above holds with 18 replacing 12 throughout, followed by summation over the coarser cells and orbits. For each primitive residue pair r,s modulo 18, lift r to an integer a in [1,18], then choose a positive b≡s modulo 18 coprime to a. This is possible by avoiding zero modulo each prime dividing a but not 18, since the primes 2 and 3 are already handled by primitivity. The direct orbit probability vector Q for this lift gives the direction ab(Q−U), where U is the law from independent uniform indices. For any other compatible reduced pair of these signed residues the deviation is this direction divided by the signed product. Thus it suffices to include U and both directions at denominator 401, besides all the direct laws through 400.

For the five special profiles see `verify701`, `verify18high` and `verify807`. The implementation for (6,2,6) keeps 2772 states on each of the two ordinary rows, retaining previously suppressed translates and reflections. Those for (7,1,6) and (8,0,8) keep all sorted states after fixing one anchor, including ties and both reflections. The calculation for (8,0,7) forms the pair identities from direct interval counts on example coprime lifts and computes the marked supports and masses by a separate grid enumeration. State counts include repetitions across price tests.

| Calculation | Rows | Configurations |
|---|---:|---:|
| Ordinary twelfths | 488 | 3,116,018,448 |
| Eighteenths with pairs and triples | 278 | 239,156,946 |
| Eighteenths with within-group pairs | 29 | 146,215,692 |
| Eighteenths with stationarity alone | 711 | 4,180,889,790 |
| (6,2,6) | 4 | 33,264 |
| (7,0,1) | 51 | 403,872 |
| (7,1,6) | 56 | 1,371,858,444 |
| (8,0,7) | 16 | 10,940,930 |
| (8,0,8) | 15 | 192,286,080 |
| Total | 1648 | 9,257,803,466 |

All 51 rational maxima agree with the original checks. In the private `audit8.zip` archive, `verify18/allrows.py` reconciles the transcripts with the manifest and `VERIFY.md` gives the reproduction commands. These calculations support the degree-eight multiplier inequality subject to the stated analytic reductions. No Lean verification is claimed.

### A short verification of the energy constants

For the price tests in this supplement write E(S) for the sum of signed pair energies. For a reduced pair of positive magnitudes a,b the summand is χ(ab)/(ab). Only positive contributions will be needed to generate candidates, but all signs are included in evaluating E. Here are the upper bounds verified by `energies.py`. The three columns apply respectively to units modulo three, odd units and odd units whose signed orientations agree modulo twelve.

| Number | Units | Odd units | Same oriented residue |
|---|---:|---:|---:|
| 2 | .2500000 | .1428572 | .076924 |
| 3 | .5625000 | .3061226 | .159764 |
| 4 | .8906250 | .4723035 | .243059 |
| 5 | 1.2625000 | .6467824 | .329213 |
| 6 | 1.7142858 | .8901103 | .452308 |
| 7 | unused | 1.0928816 | .542011 |

Let C(n) be a column with C(0)=C(1)=0. Induct on n. Suppose some list of n distinct magnitudes has energy greater than C(n). Start with one entry normalized to one. At a partial list S of size k put

    D = C(n) − E(S) − C(n−k).

The calculation checks D>0 at each visited list. The total cross energy must exceed D by induction on the complement. Thus some outside entry has energy against S greater than D/(n−k), and one of its pair energies exceeds D/(k(n−k)). Its ratio a/b to some member of S, reduced to lowest terms, therefore satisfies ab < k(n−k)/D and a≡b modulo three. For odd units a and b are odd, giving agreement modulo six. In the last column, positivity forces the two signs used for orientation to agree, and division by the odd common factor prime to three preserves agreement modulo twelve.

Try every such ratio at each entry. Adjoin the new value, clearing denominators and removing the common factor. Keep distinct entries and test the strict lower bound on the energy against S. Retaining all choices that pass ensures that a counterexample would survive to size n. The verifier finds no surviving set at size n in any column. The largest product cutoff after rounding down with the strict inequality is 86.

For the parity table DA10 through six, `parity.py` verifies the cases with zero or one odd entry by the first column and the wholly odd cases by the second. Otherwise start at an odd entry. In the argument above replace C(n) by the entry for n and the prescribed odd count f, and C(n−k) by the entry for n−k and f minus the odd count in S. Normalizing a partial set containing the starting entry divides by an odd number. When extending by a rational multiple of an existing entry, the reduced denominator of the new value in the normalized coordinates must be odd, since it divides that common factor. Thus the previous parities are retained. Check that the remaining number of odd entries can be attained. This verifies the mixed bounds with the same induction. It also gives a direct check of the small energy tables without invoking the larger degree searches.

### Checking the centered triple intervals

For three distinct positive magnitudes divide by their gcd and sort as a<b<M. Put G(x)=3·1_[1/3,2/3)({x})−1 and T equal to the mean of G(at)G(bt)G(Mt). Write “common” for three entries of the same order at three, equivalently three units in this primitive list. A resonance means twice one magnitude is the sum or absolute difference of the other two. Additivity means a+b=M. The lower bound is −1.5 in general, −.6 off additivity, −.5 for odd triples and −.280 for common odd triples. The upper bound is 1.2 in general. For common triples the upper bound is .715, improved to .310 off resonance. For common odd triples these last two numbers are .616 and .180. Dividing out a common factor can only introduce additional applicable parity improvements. In a common list oriented to one modulo three a resonance is a progression, since the signs in the relation are forced modulo three.

Here are details of a separate finite verification with three cutoffs. For a primitive relation r₁a+r₂b+r₃M=0 put p=|r₁r₂r₃| and l=|r₁|+|r₂|. Use the plane estimate in the main draft with width six,

    |T − P| ≤ 9l/(2M),     P = −χ(p)/p for p>0,     P = 0 for p=0.

Indeed a Fourier index surviving the initial average is an integer relation. Its projection and (r₁,r₂) belong to the same lattice of index M, so their determinant is divisible by M. The additional average in the direction (r₂,−r₁,0)/M over [−1/2,1/2] kills this mode unless the determinant vanishes. The surviving relations are then integer multiples of r, giving P by the Fourier calculation in the main draft. The product integral is Lipschitz in either of the first two phase shifts by the symmetric difference estimate. Its derivative almost everywhere is bounded by 18, since each endpoint average of the other two factors lies between −2 and 4. The mean absolute shift parameter is 1/4. This is the only plane estimate needed here.

The lattice of (r₁,r₂) with ar₁+br₂ divisible by M has index M. Minkowski's theorem on the closed diamond gives a relation with l≤√(2M) after dividing by the gcd. For positive p one has l≤p+1. For M>400 every upper bound of 1.2 follows from P≤1/2 and the error bound. For the general lower bound use P≥−1. Off additivity, a negative P has p≥4. At p=4 use 1/4+22.5/401 for the magnitude and otherwise 1/7+4.5√(2/401), both below .5. The latter error alone suffices for P≥0. Odd triples are never additive.

For common triples with M>800 a positive P at p=2 implies resonance, giving T≤1/2+13.5/801. At p=5 use 1/5+27/801. Otherwise, for P>0 and l≤23 use 1/8+4.5·23/801, and for l≥24 use 1/23+4.5√(2/801). The last three bounds are below .310. When P≤0 the error alone suffices.

For common odd triples with M>1600, positive p must be even. On the negative side the possible products start at four and ten. Use 1/4+22.5/1601 and 1/10+4.5√(2/1601), respectively, both below .280. On the positive side p=2 gives a resonance and 1/2+13.5/1601 suffices. Otherwise p≥8 if P>0. Up to l=9 use 1/8+40.5/1601. Above nine use convexity of 1/(l−1)+4.5l/M on [9,√(2M)]. Both endpoint values are below .180, as is the error alone for P=0.

For smaller M, `triples.cpp` tries short relations by two-dimensional lattice reduction. Every relation is checked directly and divided by its gcd before use. Failure to bound either side triggers exact integration. On a circle of length 3abM each factor of frequency x is positive exactly on the x intervals with endpoints (3j+1)abM/x and (3j+2)abM/x, 0≤j<x. Sort all endpoints and accumulate the lengths with factors −1, 2, −4, 8 according to the number of hits. Ties contribute zero intermediate length.

| Primitive class | Through M | Triples | Direct integrations |
|---|---:|---:|---:|
| Not common | 400 | 6,115,798 | 27,864 |
| Common with an even member | 800 | 18,727,997 | 436,792 |
| Common and odd | 1600 | 24,784,617 | 1,910,503 |

The independent count in `counts.py` partitions all three-element sets of numbers coprime to d by their common divisor, for d=1,3,6. Subtracting the counts for the nested classes gives the three totals above. All comparisons are rational.

## Audit of the first 97 degree-eight profiles

For the multiplier in the private draft on [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167), the degree-eight target is the inequality
\[
        -\int_0^1 h(U\cap S(t))\,dt\le 1
\]
for every eight-element set of positive integers U. Here h is in actual units after the division by 1000 in the definition of the multiplier. Multiplying U by a common integer preserves the integral by the measure-preserving circle map. After division by the gcd there is at least one odd element and at least one element prime to three. The four counts of odd and even units and odd and even nonunits give the triple (m,c,a) used throughout the draft, with a odd units among m units and c odd nonunits. Enumerating the four counts as a multiset of eight symbols gives precisely 148 admissible triples. This audit addresses the 97 triples preceding the 51 additions above. All counts below refer to external calculations.

### Three-phase bounds

The first computation reads only the prices in ocert8 and the two tables cfix and DA10. For an odd unit, one hit in each of the three phases gives a permutation of the three columns. For an even unit the first two hits have the same column and the third is different. Add the indicator matrices one entry at a time, retaining all distinct sums. Sorting the three pairs of unit counts within each phase, then exchanging the first two phases if needed, gives the profiles used to decode the prices. The exchange is allowed before adjoining the nonunits because their set of possible phase counts is invariant under the exchange. For nonunits use a single column, obtained by projection from the same two types of matrices. If all nonunits have the same order at three, divide by that power of three and retain all three columns of the rescaled list for the extra marginal condition. If the orders differ, split at the minimum order. The cross energy is zero, so the sum of the bounds on the two parts suffices.

For a unit sublist of size n with j hits in one column, the sum of centered products over triples in the column is
\[
    \sum_{r=0}^3 (-1)^{3-r}2^r {j\choose r}{n-j\choose 3-r}.
\]
Average over the three columns. This computes the triple statistics directly from the hit counts. A pair is priced at the lowest compatible table entry or the default, whichever is smaller. Taking the six possibilities for the common multiplier modulo six suffices for compatibility. The zero upper bound for the negative score on three or more hits follows from nonnegativity of every triple price and vanishing of larger prices. The stationarity, energy, marginal and triple prices then give the residual inequality in the three-phase argument of the main draft. When both order branches occur take the larger bound of the two, then the smaller of that and the unrestricted test. The independent evaluation of 200 trials over 103,292 states recovers 51 profiles. The largest successful upper bound is 5983/6000.

### Two layers and halving

For each remaining mixed list let i and j be the odd and even counts in the lowest nonunit layer at three. Require i+j positive. If b=m−a is positive there are d entries at the lowest positive two-adic order H among the units, with 1≤d≤b. Separate H=1 and H≥2. Where b=0 use one empty branch. A row that ignores d and H covers the entire corresponding subdivision.

The independent scalar implementation in levels.py constructs the rescaled nonunit law first. For each column it records both half-phase counts, the doubled counts, and the number of low-layer hits wherever the score uses that number. Each such column is a possible link to the main unit law. Price this link with opposite signs at multiplicities one on each of the rescaled columns and three on the actual column. Equal expectations follow from uniform translation. On the unit side enumerate all individual column permutations as before, splitting even units into the minimal and higher groups when needed. For the odd sign statistics enumerate multisets of permutations. A cyclic step from the initial to the doubled label has sign +1 and the reverse step has sign −1. If the sign sum is S on a list of size n, twice the sum of pairwise sign products is S²−n. Its expectation equals twice the signed energy by the sign identity in the main draft. The equality with twice the expected collision statistic holds after integration. Thus signs can be bounded without solving the count equations used in the earlier implementation. In the parent law for H=1 take both extrema of the product of the two sign sums, using the same orientation of the columns. The cross product for the odd units A and the halved minimal group D/2 has mean −2E(A,D), where E(A,D) denotes the signed cross energy. This cancels the doubled collision cross statistic, including when A intersects D/2.

For a sole nonunit hit, each reduced ratio fixes one possible unit partner. The only improving mixed ratios in cfix have order at three equal to one or two on the nonunit side. A hit above the minimal layer has order at least two, so only the second possibility need be tried there. Higher orders give no saving. Within a fixed order at three and a fixed order at two of that hit, assign each available gain over the default to the corresponding group of possible partners. Distinct reduced ratios yield distinct partners. For each group take its largest gains up to the number of singleton unit columns of that type. This relaxes simultaneous realizability. The relative two-adic shifts lie in [−1,3]. For an odd hit or one of order at most two, retaining H through six suffices. At higher order q every partner is even. For H≥2 one can replace q by four and clamp H−q to [−2,4], preserving the groups and all exclusions. For H=1 take q=3. The implementation includes these representatives. A repeated even member cannot realize ratio 7 to 10 with two different odd partners. This raises at least one of the pair floors from 376 to at least 918 and accounts for the saving of 542. The halving laws are those of the main draft.

The 31 degree-eight rows from fixedsmct5 and the 209 from minict5a have respective maxima 749977781496409/750000000000000 and 3999747083/4000000000. They cover nine profiles outright. Six of the later mixed profiles still need minict5a. The profiles 320, 321, 340, 401 and 511 need one row each and 430 needs 48. The digits here are m,c,a in that order. The 53 rows are included in the 209.

### Checking the auxiliary tables

The positive-pair extension argument in the preceding audit also verifies the general, odd and parity-refined energy bounds through size eight. For the table of exceptional lists replace the target bound by the cutoff C of the given group. Suppose a size-n set above C contains a partial set A of size k. The energy of the complement is at most B(n−k). Put
\[
        r=C-E(A)-B(n-k).
\]
On every partial set reached by the calculation r is positive. Some outside entry has total interaction with A exceeding r/(n−k), so a positive pair to A has reduced product strictly less than k(n−k)/r. Enumerate all such ratios, clear denominators, and keep the extensions whose total interaction exceeds that threshold r/(n−k). Begin at a singleton. This cannot lose an above-cutoff list, even when allowing several orders at three, since every selected positive pair is in the same order at three. Conversely at k=n−1 the final inequality forces the total above C. The nine groups in s8mix/graph contain exactly the resulting 210 primitive sets. The parity counts, energies, equal-order energies and centered triple sums agree entry by entry. The triple calculation integrates by sorted endpoints.

The supplemental triple lookup uses a cutoff of 535/1000. Direct integration recovers all 41,444 common primitive triples with maximum at most 100, six above the cutoff. Nonresonant triples obey the earlier 310/1000 bound. For resonant a<b<M the possibilities are M=2a+b, M=2b+a and M=2b−a. Direct integration for 101≤M≤385 gives 10,549 common primitive triples and maximum 53/103. Thereafter the resonance relation has product two and first-two norm three. The plane estimate gives at most 1/2+27/(2M), below 535/1000 from M=386 onward.

For the marked all-unit case with the three entries 14,35,50, write the other three members of the minimal even group as 2x after the same rescaling. The x are ratios of odd integers prime to three. The fixed contribution to the weighted estimate is
\[
 e(7,25)+5(e(35,14)+e(35,50)).
\]
Each x contributes f(x)=e(7,x)+e(25,x)+5e(35,2x), in addition to the three pair energies among the x. If f(x)>1/40 some term exceeds 1/120. For x relative to 7 or 25 the reduced product is then below 120 for that term. For x relative to 35 the product is below 300 because doubling the odd numerator doubles that product. Testing these candidates leaves 70 possible x with f(x)>1/40, excluding 7 and 25. With at most one such x use the largest f, twice 1/40 and the odd triple energy bound. With two such x,y use the exact mutual energy and test the remaining point at 7x,x/7,7y,y/7 or give its two interactions the bound 2/13. Indeed the only positive reduced product below 13 for distinct odd units is seven. With three such x use the odd triple energy bound when sufficient and exact pair values on the remaining 279 triples. In every case the weighted sum is at most 181/100.

### Additional checks using the archive matrices

The remaining 37 of the earlier profiles comprise the one-unit case 101, two all-unit cases 801 and 802, four quarter-shift cases 303, 505, 606 and 707, and 30 mixed cases. The original and independent branch enumerations agree. For 101 the even common divisor of the seven nonunits leaves every possible normalized seven-entry profile to test, giving 105 rows. For 801 the marking of the pairs with the single odd unit gives 26 rows, and for 802 the lift and marked cases give 25. In the quarter-shift argument the ratio-ten paths record the graph induced on the i+j entries of the lowest three-adic layer of V. Higher-layer edges remain unrestricted by those keys. The 655 expanded quarter-shift cases each select exactly one of 135 rows, and every row is used. For the 30 mixed profiles the 791 outer branches in s8mix and 53 previously checked branches exhaust 844 required keys. The 791 branches expand to 1,666 price tests.

For each test the additional checker observes the actual finite coefficient matrices at return from the existing verifier. It accumulates each matrix entry times its row price into its column with checked integer ranges. For a block with total probability one, the maximum residual over the columns bounds its contribution. Each auxiliary distribution over a finite list contributes the negative minimum of the price sums on its allowed atoms. Add the prices times the prescribed moment bounds and divide by the scale. This second evaluation agrees exactly with each returned rational upper bound.

| System | Tests | Columns with multiplicity | Largest bound |
|---|---:|---:|---:|
| One unit | 105 | 26,507 | 204340751348363/225000000000000 |
| All units | 51 | 552,206 | 11549581894601477/11550000000000000 |
| Quarter shifts | 135 | 881,891 | 1874891783779/1875000000000 |
| Mixed | 1,666 | 4,483,616 | 25899995321/25900000000 |
| Combined | 1,957 | 5,944,220 | 25899995321/25900000000 |

The tightest upper bound in these tests occurs at (8,3,1,2) in cert16. Its slack is 4679/25900000000. Both evaluations give the same rational number with the fixed cfix table. A change of weights would require a fresh check.

The additional arithmetic check shares the original matrix construction and coefficient ordering. It checks the encoded integer systems, including the rescaling of the all-unit objective described in the replay notes. It relies on the analytic identities and on the validity of the original encodings. The separate structural checks and independent scalar computations address parts of those dependencies. The files early/crosswalk.tsv and early/README.md in early8.zip give the complete case map and replay procedure. The 51 later profiles are covered by the separate audit8.zip package. These checks add no profiles to the previous count and do not prove the full conjecture or constitute Lean verification.

## Independent evaluation of the remaining degree-eight laws

This adds a second implementation for the 37 profiles in the shared-matrix check above, for the signed weights in the private draft on [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). It addresses just the degree-eight inequality. No additional profiles are claimed.

There is a correction to the explanation of the odd pair split in the case of two odd units, one even unit and four odd nonunits. In the graph table the cutoff for two odd entries is **1/25**. The value 1/22 applies to an unrestricted pair. The exceptional lists have energy strictly above the cutoff. Thus, in the low odd atom with positive energy greater than 1/37, the primitive product lies in [25,37) and is 1 modulo 6. It is 25 or 31. Coprimality leaves precisely (1,25) or (1,31), so the two branches and the bound on the remainder stay unchanged. This is also the split used in the 213 tests for (8,3,1,2).

For the one-unit case the centered triple estimates can be omitted. Write X for the unit, divide the seven other entries by their gcd and average twice over translations by thirds. In thousandths, before the division by nine, an empty normalized column contributes −3000, a singleton at most 6000 less its pair price with X, and a doubleton at most minus twice its internal pair price. Larger columns contribute at most zero. A singleton nonunit after division has original frequency divisible by nine, so its price is at least 1383. The three possible lower prices for normalized units are 285, 687 and 1359. Each can be used at most once among singleton unit columns since the partner is determined by the reduced ratio and X. The script sets all four triple prices to zero and keeps the stationarity equations, the bounds from DA10 and the odd-even doubling identity. The maximum over 105 normalized profiles is 24947925933001/25000000000000. Keeping the earlier prices also reproduces the earlier maximum 204340751348363/225000000000000.

For the all-unit cases, multiply by 12000 before taking residual maxima, so the observations at quarter steps and the objective have exact integer numerators. The two sets of 26 and 25 tests cover 1,455,161 placements with repetitions. For the four quarter-shift profiles the independent computation rebuilds the overlap kernels and path laws, checks the vanishing of the priced difference of the two kernels, and evaluates the 135 tests. For the mixed cases the scalar implementation constructs the phase counts from individual permutations. It keeps separate prices for each common marginal and checks the conditional laws by summing over compatible tags, including both assignments where the signatures tie. The separate inventory checks the 791 outer keys and all 1,666 price rows. Another 53 keys use the earlier minict5a replay. Details and the order of the checks are in the private scalar8 package.

The independent calculations use the original prices, moment inputs and analytic reductions. They reconstruct the configurations without loading the original coefficient matrices or fitting any prices. The maxima of the new tests agree exactly with those reported for all 37 profiles. The original matrix replay remains a separate check. Together with the preceding audits this gives a second implementation of the numerical bounds for all 148 degree-eight profiles. These are external calculations. No conclusion about the other degrees or the full conjecture follows from this check alone.

## A joint bound for one nonunit in degree nine

The intended inequality for each of the profiles below is that the average signed score h of the hit set is at most one, using the fixed weights of the private draft for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). We use the twelve translates, uniform pair hulls, coarse stationarity relations, centered triple intervals and directed unit edge bound from W3. The following refinement concerns one nonunit N with residue 3 or 6 modulo twelve. Only the excess over 1582 for a pair, or over zero for a triple, is changed. Scores in this argument are in thousandths.

Orient each unit to be 1 modulo three and N to its specified residue. All positive excesses involving N come from the following primitive tuples. If N has order one at three, write N as plus or minus dR where d is 3 or 6 according to its residue and R is 1 modulo three. Then R is odd and its residue modulo twelve is 1 or 7. With d equal to 3 the possible unit coefficients relative to R and the corresponding gains are
~~~
 4         568
−5         528
−8         316
10         568
(1,−5)    1000
(−2,−8)   1000
(1,10)    1000
(4,10)     785
~~~
Take each of the magnitudes with the unique sign giving residue 1 modulo three. When d is 6 double the magnitudes and orient again. The primitive triple (4,5,6) then adds the coefficients (4,−5) with gain 1000. These lists follow by inspection of cfix. With order two at three only the pair (1,9) can have positive excess. In that case the magnitude of the unit must equal that of N divided by nine, and the gain is 431. Higher orders contribute zero.

Consider a fixed residue of R and partition its phase at the endpoints of the twelfth cells for d and for all the listed coefficients. Keep only intervals for which the cell of the signed N agrees with the row, allowing reflection for residue 6. On each translate where N hits, record the multiset of residues and translated cells of the other hits. If this matches a listed pattern at the chosen phase, allow the largest matching gain, otherwise zero. Add over translates, then maximize over all choices of interval and residue. Repeat with N equal up to sign to nine times its oriented unit in the order-two case. The true choice occurs in one such interval outside finitely many endpoints. An upper bound remains valid if it allows repeated use of a pattern. The minimum with the old mixed upper bound is also valid. The unit-only charges are unchanged. For the old bound each eligible partner has its own sum over the translates in which that pair alone hits. Only the largest such sum applies to the same-order-at-two partners of N by the W3 uniqueness argument. The comparison is done before rounding up by the factor 3/2. For any integer S, even when negative, the floor of two thirds of the rounded number recovers S.

### Degree nine, profile (9,8,0,2)

For the 28 residue lists with 54,171,936 configurations the largest bound is 204721121953/204750000000 at zero-based index 4. Type x applies at 0, 1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 20, 21, 22, 23, 24, 25, 26, 27. Type j applies at 5, 19. Type k applies at 17. Here x denotes the mixed partner bound of (9,5,4,4). Type j applies the joint bound to x. Type k uses the joint bound with the separate directed unit graphs and additional energy constraints of type y in (9,8,0,3).

The calculation uses the fixed cfix table on run7n. After extracting w2n802.zip there, run

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 16 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w2n802/cost12.cpp -o w2n802/cost12.dylib
nice -n 16 python3 -B w2n802/fastcheck.py 802
nice -n 16 python3 -B w2n802/audit12.py 802
nice -n 16 python3 -B w2n802/auditenergy.py 802
nice -n 16 python3 -B w2n802/auditbind.py
~~~

The compilation and fast check can also be replaced by python3 -B w2n802/replay12.py 802. Keep assertions enabled. The verifier builds on the W3ba scripts. The additional audit reconstructs the allowed signed coefficients from cfix and checks the simultaneous scenarios on a uniform grid. It compares every individual positive slot and tests both joint scores on sampled configurations from actual frequencies. All full price checks use integers and rational support maxima. This is an external computation.

### Degree nine, profile (9,8,1,6)

For the 12 residue lists with 45,622,752 configurations the largest bound is 90956888377/91000000000 at zero-based index 7. Type x applies at 0, 1, 2, 3, 5, 6, 7, 8, 9. Type j applies at 4. Type k applies at 10, 11. Here x denotes the mixed partner bound of (9,5,4,4). Type j applies the joint bound to x. Type k uses the joint bound with the separate directed unit graphs and additional energy constraints of type y in (9,8,0,3).

The calculation uses the fixed cfix table on run7n. After extracting w2n816.zip there, run

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 16 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w2n816/cost12.cpp -o w2n816/cost12.dylib
nice -n 16 python3 -B w2n816/fastcheck.py 816
nice -n 16 python3 -B w2n816/audit12.py 816
nice -n 16 python3 -B w2n816/auditenergy.py 816
nice -n 16 python3 -B w2n816/auditbind.py
~~~

The compilation and fast check can also be replaced by python3 -B w2n816/replay12.py 816. Keep assertions enabled. The verifier builds on the W3ba scripts. The additional audit reconstructs the allowed signed coefficients from cfix and checks the simultaneous scenarios on a uniform grid. It compares every individual positive slot and tests both joint scores on sampled configurations from actual frequencies. All full price checks use integers and rational support maxima. This is an external computation.


### Eight even units and one odd nonunit in degree nine

The replay of profile (9,8,1,0) uses Python 3.10+, NumPy and assertions. Extract w2n810.zip into a private directory and run in its w2n810 folder.

~~~sh
export OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 17 python3 -B verify.py
~~~

The inputs are cfix and prices.ct. The 24 rational bounds on E h have maximum 2087116061/2100000000 at (k,h)=(3,1). The verifier visits 56,772 states counting repeats. See checked.log. Verification uses integer arithmetic and rational support maxima. The reduction uses the main draft's multiplier table and six-cell pair hull, with no centered triple or energy estimates.

#### The lift

Call the odd nonunit A. Write the eight even frequencies as 2ᴴ times the distinct units U with H maximal, so H≥1 and k of the reduced units are odd for some 1≤k≤8. Set s=2ᴴt modulo one. Conditioned on s, the A hit probability at t is

    p = 1/3 + (−1/2)ᴴ (I−1/3),

where I is the hit bit of A at s. Indeed A is odd and permutes the lifts. At each doubling the two inverse images have hit count one minus the current hit bit. Average over six translates of s by sixths, applying this formula separately on each translate.

In thousandths, when A misses, start with 3000, −3000, 1582, 0 on zero, one, two or more than two U hits, respectively. Add the possible pair and triple excesses on the exact hit set. Use all permutations and relative signs of each primitive pattern in cfix. Require a common multiplier giving the oriented residues modulo six and a joint witness of the observed cells at the starting phase, tested by midpoints on six times the lcm of the magnitudes. This support test covers an actual pattern throughout the six translates, since multiplying the common factor by a phase shift advances all its entries together. A common sign reversal can be absorbed into the phase.

When A hits, start with −3000, 1582 and 0 for zero, one or more than one U hits. By check_gains the only positive corrections use A=3b with odd b prime to three. The other original frequencies are 4b, 8b or 10b for pair gains 568, 316 or 568, or (2b,8b) or (4b,10b) for triple gains 1000 or 785. Signs here denote magnitudes. For H=2 an odd or even reduced singleton thus gains at most 568 or 316 respectively. For H=3 only an odd reduced singleton may gain, at most 316. Higher H has no such gain. For H≥4 the coefficient (−1/2)ᴴ lies between those for H=2,3. Without the mixed gains the conditional score bound is affine in this coefficient for the same U,A. The two endpoint bounds, which allow nonnegative mixed gains, therefore suffice. Use keys h=1,2,3 for H=1 and these two endpoints.

#### Order one

For H=1 the mixed corrections apply only when I=0, with probability 1/2. Choose b with sign making b congruent to 1 modulo six and freely orient A as 3b. The signed candidate reduced units in the common orientation are

    b, −2b, 4b, −5b.

Enumerate the starting cells of these candidates and A from the joint pattern (1,−2,4,−5,3), on the grid of six times the lcm. Require the A hit mask across the six translates to agree. Allow a candidate only when its parity class contains its starting cell. Sum all eligible gains over translates, requiring exactly one U hit with the indicated candidate for the pair gains and exactly two U hits with the two indicated candidates for the triple gains. Use the maximum over patterns or zero. Even if cells coincide or more than one option is counted, each actual gain has been included in the sum at the true pattern.

On the U pairs across odd and even classes the only gain is 568 at ratio ten. Such actual pairs form a matching since the odd member must be the smaller. For each potential pair first add its gain over all eligible translates weighted by the A miss probability (1+I)/2. Replace the sum by the lesser of the sums of maxima at odd endpoints and at even endpoints. This correction is integral on the numerator scale. The score numerator with divisor 18000 is three times the weighted six-translate sum, rounded up. Order one rounds the mixed contribution up separately.

#### Residual check

Orient U to 1 modulo three and use six cells with residues 1,4 for odd and even U and 3 for A. Fix the first odd unit cell at zero by translation, sort within each residue and identify simultaneous reflections and translates. The A cell can be folded separately because its increment is self-opposite. The mixed test uses only its hit mask. All gains and projected statistics are invariant under these operations, with permutations of the terms in each sum allowed.

For m=2,3 match the sum of the coarse histograms over the first m translates to m times the coarse histogram at ms. Both have the same expectation by uniformity. At resolution 6/m the latter cell is the original index modulo 6/m. Use coarse translation and reflection orbits with the original classes and folds. Include the six-cell CRT pair hull of the draft with cutoff 400, both tail directions at 401 and the uniform point. For each residue type multiply the hull by the number of pairs to bound their summed orbit indicators. No independence is needed. The checker subtracts the priced observations at every state and adds the support maxima on the pair hulls. Stationarity terms have mean zero. Prices have denominator 10⁷. The residual arithmetic is bounded explicitly in verify().

### Degree nine, profile (9,8,1,1)

For the 8 residue lists with 12,214,800 configurations the largest bound is 9001470107053/9009000000000 at zero-based index 3. Type k applies at 0, 1, 2, 3, 4, 5, 6, 7. Here x denotes the mixed partner bound of (9,5,4,4). Type j applies the joint bound to x. Type k uses the joint bound with the separate directed unit graphs and additional energy constraints of type y in (9,8,0,3).

The calculation uses the fixed cfix table on run7n. After extracting w2n811.zip there, run

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 16 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w2n811/cost12.cpp -o w2n811/cost12.dylib
nice -n 16 python3 -B w2n811/fastcheck.py 811
nice -n 16 python3 -B w2n811/audit12.py 811
nice -n 16 python3 -B w2n811/auditenergy.py 811
nice -n 16 python3 -B w2n811/auditbind.py
~~~

The compilation and fast check can also be replaced by python3 -B w2n811/replay12.py 811. Keep assertions enabled. The verifier builds on the W3ba scripts. The additional audit reconstructs the allowed signed coefficients from cfix and checks the simultaneous scenarios on a uniform grid. It compares every individual positive slot and tests both joint scores on sampled configurations from actual frequencies. All full price checks use integers and rational support maxima. This is an external computation.


### Degree nine, profile (9,8,0,1)

There are 16 residue lists, numbered from zero. The all-multiples-of-four case apart from the odd unit is list 0. Its separate lift argument below has 79 bounds and 523,340 states with repetitions. The other 15 lists have 12,119,328 twelfth-grid states before splitting list 5. Lists 3 and 7 use the joint bound j. Twelve ordinary price vectors are from W3's s801. The maximum on these 15 lists is 178479262237/178500000000, attained at index 9. The maximum for the profile including list 0 is 44995608023/45000000000. These are external checks.

List 5 has residues (1,4,4,4,4,4,10,10,6). Use the separate unit graphs and energy bounds of type k, and make the following exhaustive split for the one nonunit N.

* At order at least two at three use only the order-two correction of the joint bound. This also bounds the zero excess at higher orders.
* At order one write N as ±6R with R congruent to 1 modulo three. If 10R is absent from the oriented units, delete all patterns involving the unit coefficient 10.
* Otherwise one of the two units of residue 10 equals 10R, since R is 1 or 7 modulo twelve. Keep only intervals where the cell of 10R occurs in this class. The phase partition contains all endpoints of that cell. A state with no such interval is impossible in this branch. Assigning its score numerator −54000 before the residual calculation retains a superset of all feasible residuals. For the two pair laws between residues 6 and 10 take the exact orbit law of (6R,10R) plus one ordinary law from the hull. The exact law follows by counting on the joint six and ten frequency grid with twelve cells. Negating N has no effect because the nonunit cell is folded. No other pair prices change their interpretation.

All three bounds on list 5 use the same 1,022,112 states. Taking the maximum within each block over the three bounds and then over blocks gives 1472005358267/1472625000000. The outer support maxima in each calculation are those of that branch.

Unpack w2n801b.zip on run7n. Both the separate lift check and the twelfth-grid check are needed.

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
(cd w2n801/single && nice -n 17 python3 -B verify.py)
nice -n 16 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w2n801/cost12.cpp -o w2n801/cost12.dylib
nice -n 16 python3 -B w2n801/fastcheck.py 801
nice -n 16 python3 -B w2n801/audit12.py 801
nice -n 16 python3 -B w2n801/auditenergy.py 801
nice -n 16 python3 -B w2n801/auditbind.py
~~~

#### Degree nine, (9,8,0,1), twelfth list 0

This covers only the list (1,4,4,4,4,4,4,4,0) modulo twelve. Run in the single subdirectory with Python 3.10+, NumPy and assertions.

~~~sh
export OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 15 python3 -B verify.py
~~~

The corrected certificate is w2n801b.zip. The first version of form used 2 for a constant that must be 4. Three price vectors have been refitted. For unit hit bits B, C, D over six translates, each bit sums to two. The sum of (3B−1)(3C−1)(3D−1) divided by three therefore equals nine times the triple count minus three times the sum of the pair counts plus 6−2 = 4. The checker compares this identity with direct products for every priced aggregate in all six four-entry cases. All 79 lift bounds pass and the maximizing key is unchanged.

The 79 rational bounds on E h have maximum 44995608023/45000000000, attained at key (0,4,2). The verifier visits 523340 states counting all rows, including repetitions. It uses integer prices at scale 10⁷, 64-bit integer residuals with checked bounds and rational support maxima. The 24 three-entry price vectors came from W3's uk/qrl. The 55 others were fitted here. The replay needs only verify.py, single.ct, DA10 and cfix, and assumes the signed energy and centered moment lemmas of the main draft and the six-cell pair hull as in the degree-eight supplement.

##### Reduction

Let A be the odd unit and write the others as 2ᴴ times seven units U and a nonunit N, taking H maximal. Here H≥2. Set c to N's reduced parity and k to the number of odd reduced units in U, with c+k positive. At s=2ᴴt uniform modulo one, write I for A's hit bit at s. Over its lifts the hit probability of A at t is

    p = 1/3 + (−1/2)ᴴ (I−1/3).

Indeed at each doubling the two inverse images have hit count 1−I, and A permutes the lifts by oddness. The endpoint values at h=2,3 are (1+I)/4 and (3−I)/8. All H≥2 use the same affine score majorant, so these two checks suffice.

If A hits, use −3000, 1582 and zero in thousandths when respectively zero, one or more others hit. No pair above 1582 or positive triple in cfix can include an odd unit with every other member divisible by four, by inspection after dividing out the odd gcd. If A misses, use 3000, −3000, 1582, zero at counts zero, one, two and higher, adding all possible positive corrections for pairs and triples in U,N. Test every order and relative sign of a primitive ratio, requiring a common multiplier giving the residues, and membership in the joint cell support on the exact grid of size six times the lcm of its magnitudes. Common sign reversal is absorbed by negating the phase. A shift by one sixth advances the witnessing phase by the common multiplier divided by six, so the test applies throughout the orbit.

Orient units to one modulo three. Use six-bin indices at s and the six translates by sixths, anchoring A at zero, sorting interchangeable indices and folding N because its increment is zero or three. Negation of N preserves all its residues in use, with odd N tested only for parity modulo four. Simultaneous reflection and translations preserve the retained expressions. The score numerator is three times the six-translate sum after weighting by p and 1−p, rounded up, for denominator 18000. Reductions to this numerator round down.

Use doubling and tripling stationarity on the coarse grids with the A position separate. Use the projected pair hull through product 400 with both tail directions at 401. Ordinary rows permit the coincidence endpoint in the odd unit pair class since A can equal a reduced unit. Use the usual grouped centered triple intervals on U,N and the progression count bound on U, always excluding A. The six translates of a centered triple give six times its moment in expectation. Each price vector bounds the score by the maximum residual over all states plus the support maxima for the pair and moment terms. Stationarity terms have zero mean.

##### Refinements

The keys start with (c,k,h). Of the 30 endpoint cases, 24 pass directly. Split the remaining six by eq indicating whether A equals a reduced unit after orientation. The seven reduced units are distinct. With equality a matching odd index must be zero.

* Six four-entry keys use match. Separate the A versus odd U pair law, allowing exactly eq coincidences in that sum. Apply DA10 and the aggregate triple estimates to odd, even and all U, also adjoining A to odd and all U when eq is zero. On units the only positive pair correction is 568 at ratio 1 to 10. Across odd and even U, each odd has at most one such partner and conversely. For each odd retain only its largest possible gain over even partners, with the count summed across the six translates before maximization. Also take the minimum with the bounds obtained by imposing the analogous restriction on each single even member separately.
* The 49 six-entry keys use more. Mark the first odd U as the coincident entry when eq is one, omitting A from the pair laws then. When eq is zero these rows have just one odd U. The extra key r counts U of order exactly one at two. The final key nv is one for odd N and N modulo four otherwise. Sort separately within even classes and impose the pair laws by the finer groups. Require a common multiplier modulo twelve in the gain tests, checking the sixth residues and the extra even residues modulo four. Only members of the r group can be ten times an odd unit. Keep the largest such gain per odd unit. Finally use equality of the joint histograms of the even indices at s and s+1/4. This shift adds three modulo six precisely on entries of order one at two. It commutes with translation, reflection, the permitted permutations and folding N. Thus the added histogram difference remains valid after normalization.

In both refinements the ten-pair gain is an integer on the numerator scale since 568 is divisible by eight. The verifier checks the partition in rows(), the input hashes of DA10 and cfix, all price dimensions and all strict inequalities. This is an external computation.

### Pair deductions from a positive unit triple

A true positive triple of units has primitive magnitudes (1,4,7) or (2,5,8). For any one translated twelve-cell row let b be the number of translates with precisely this triple hitting. Let q be the number with precisely a specified pair of its members hitting. At the latter translates the score is lower than the pair baseline by the exact deficit for this ratio. For (1,4,7) the three deficits in lexicographic pair order are 509, 16 and 82. For (2,5,8) they are 664, 509 and 420. A fixed actual pair can be extended to at most one triple for each listed pair ratio except ratio four. Ratio four has two possible extensions. Allocate 254 in place of each deficit 509, and use the other deficits in full. No part of the allocation can overdraw the actual deficit. This argument spends deficits only on pure unit triples.

For each potential triple with b positive, test every compatible ordered assignment of either word by the same joint cell support and residue test as for the ordinary gains. Replace its previous allowance by the maximum of zero and the corrected b-fold gain over these assignments, subtracting the three allocated deficits multiplied by their respective q counts. Any true positive triple is among those tested. Its contribution together with the allocated losses is bounded by this maximum. Triples with b zero can be omitted. On a pair where a loss was allocated the true ratio is never ten, so the separate ratio-ten graph still bounds the true positive excesses. Nonunit gains use separate tests. This gives an upper bound on the complete sum before rounding.

For each of the two primitive words separately, fix one of its three roles. For any unit assigned this role the primitive word determines the other two magnitudes. There is at most one actual triple in that role at this unit. Sum the largest nonnegative corrected allowance per unit in this role and take the least sum over the three roles. Add the two word bounds and take the minimum with the preceding per-triple bound.

### A split for one odd nonunit and eight units

Use the bound with separate directed unit graphs, additional unit energies and a common root for the mixed gains, as in type k. Type l makes a coarser stationarity test. For a divided grid of size d equal to six or four, merge frequency residues equal modulo d before sorting, and allow independent reflection on the classes zero and d/2. This is a projection on both sides of the same equality of distributions. Type p adds the pure unit deductions to k.

For the following split, let N be the single nonunit, signed to have residue 3 modulo 12. In case 2 the order of N at three is at least two. Use the joint bound with only the pair of ratio 1 to 9 retained as a possible mixed excess. At order one write N as ±3R where R is 1 modulo three, hence 1 or 7 modulo twelve. Distinguish the absence (−10) and presence (10) of the oriented unit 10R. In its absence remove all joint scenarios' gains requiring that coefficient. To combine cases 2 and −10 with one vector, use the larger of their two scores on every state. This combined case has code −110.

In case 10, the marked unit has residue 10 under both possible orientations of R. The common phase scenario must place it in one of the observed cells of the units with residue 10. A row with no such scenario is impossible. It can be assigned an arbitrary value in the residual calculation, for which the program uses −54000. The mixed upper bound still takes the smaller of the separate and common phase estimates on every possible state. One member of the group of pairs with residues (3,10) has a known projected law, given by the cells of (3t,10t) or (−3t,10t) with t uniform. The mesh of 360 intervals is exact since it refines every endpoint. Replace one copy of the old envelope by this law, taking the maximum over the two signs. This is legitimate as every pair in this group has the same prices and there is exactly one marked unit by distinctness.

Type a uses cases 2, −10 and 10 in that order, applying the pure unit deductions only in case −10. Type b uses them in all three cases. Type c uses cases −110 and 10 and the deductions in both. For each list the state count is before any splits. Each case covers the whole list using its own price vector.

One can subdivide the absence case at order one according to the presence of 4R (104), the presence of −8R (108), or the absence of both. The first two cases may overlap. For 104 and 108 use the corresponding marked coefficient as above and remove the gains requiring 10R. Both choices give a unit of residue 4, so that one (3,4) pair has the projected distribution for slopes (±3,4) or (±3,−8) respectively. In the third case remove the gains requiring any of 4R, −8R and 10R, combining that estimate with case 2 by a pointwise maximum to give case −148.

When 10R occurs, a further split uses 210 when 4R is absent and 204 when it occurs. In 210 pin 10R and remove gains requiring 4R. In 204 pin only 4R in the phase scenarios, then replace one pair law in each of the three affected groups with the projected laws for (±3,4), (±3,10) and (4,10). The two signs can be maximized independently to get an upper bound. Every exact law is compared with a direct count on 1440 equal intervals, since each denominator divides 1440.

Type d uses −148, 104, 108 and 10. Type t uses −148, 104, 108, 210 and 204. Type u uses −110, 210 and 204. These types use the unit deductions in every case. The bound is the largest over the covering cases. No probabilities for these cases are assumed.


### Degree nine, profile (9,8,1,5)

For 12 lists of residues and 63,882,000 configurations before the splits, 15 exact bounds have maximum 23092446731833/23094500000000 on zero-based list 10. Type k applies at 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Type d applies at 10.

The accelerated replay stores orbit labels in unsigned 32-bit integers. For each fixed unit tuple, consecutive rows vary only the last nonunit cell, so the extra statistics on units can be computed once and repeated. The verifier checks the common unit indices before doing this. Its native mixed calculation uses the same joint scenarios as the ordinary replay. It accumulates the score over at most six active translates, with at most 1000 per translate in the joint table. Thus each accumulator fits in signed 16 bits. In the unsplit joint calculation, a single active translate gives the original allowance. In the split calculation every marked condition is tested even when no translate offers a positive excess. On a sample for each list the accelerated and ordinary constructions of all columns agree.


The calculation uses the fixed cfix table on run7n. After extracting w2n815.zip there, run

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 16 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w2n815/cost12.cpp -o w2n815/cost12.dylib
nice -n 16 python3 -B w2n815/fastcheck.py 815
nice -n 16 python3 -B w2n815/audit12.py 815
nice -n 16 python3 -B w2n815/auditenergy.py 815
nice -n 16 python3 -B w2n815/auditbind.py
~~~

The compilation and fast check can also be replaced by python3 -B w2n815/replay12.py 815. Keep assertions enabled. The verifier builds on the W3ba scripts. The additional audit reconstructs the allowed signed coefficients from cfix and checks the simultaneous scenarios on a uniform grid. It compares every individual positive slot and tests both joint scores on sampled configurations from actual frequencies. All full price checks use integers and rational support maxima. This is an external computation. The branch tables are audited on the uniform mesh with the specified partners and omissions. The ordinary calculation builds the unit deductions from its own endpoint enumeration.

Case 304 is the refinement of 204 that enforces the cells of both 4R and 10R in the same phase interval. The code stores the pair of cells (a,b) as 12a+b. Their residue groups are distinct. Types v and w use the same coverage as t and u respectively with 204 replaced by 304.

### Further splits recorded as type r

The program covers.py starts with −110 and 10. It either reads one price for a case or verifies that all the children below it are covered. In this tree −110 can use −148, 104 and 108 as above, and 10 can use 304 and 210.

Each further split distinguishes the presence of −5R, except for the last split on −8R. When −5R is present distinguish R congruent to 1 or 7 modulo twelve. These force N equal to 3R and −3R respectively, since the signed N is 3 modulo twelve. This explains the final digit in each pair of codes below.

* For −148 use 2, 451 and 457. When the order is one and none of 4R, −8R, 10R and −5R occurs, there is no positive mixed gain. The allowance in 2 is nonnegative, so it covers this possibility as well as higher orders. In 451 and 457 mark −5R and retain the exclusions 4R, −8R and 10R.
* For 104 mark 4R and exclude 10R. Case 440 excludes −5R too. In 441 and 447 mark −5R as well as 4R.
* For 108 mark −8R and exclude 10R. Case 480 excludes −5R too. In 481 and 487 mark −5R as well as −8R.
* For 210 mark 10R and exclude 4R. Case 410 excludes −5R too. In 411 and 417 mark −5R as well as 10R.
* For 410 keep the exclusions and the marked 10R. Case 510 excludes −8R too, while 508 additionally marks −8R.

The marked units have distinct residue classes when there are two. Require one common phase realizing all their marked cells. For each of the pairs among the marked units and N, replace one pair in its group by its known projected distribution. In the cases where the sign of N relative to R remains free the maximum over signs for each pair is safe. All primitive slopes here have magnitudes dividing 120, so the check on 1440 intervals still applies. The pure unit deductions are used in every case. A split concerns the frequencies and is fixed for all t. Thus a covering by cases requires a maximum of separately verified bounds on integrals, even if there is overlap.

### Degree nine, profile (9,8,1,2)

For 14 lists of residues and 54,171,936 configurations before the splits, 29 exact bounds have maximum 60050514179/60060000000 on zero-based list 9. Type l applies at 0. Type a applies at 1. Type b applies at 2. Type c applies at 3, 4, 11. Type k applies at 5, 6, 7, 8, 12, 13. Type v applies at 9. Type r applies at 10. List 10 uses cases -110, 304, 410, 411, 417.

The accelerated replay stores orbit labels in unsigned 32-bit integers. For each fixed unit tuple, consecutive rows vary only the last nonunit cell, so the extra statistics on units can be computed once and repeated. The verifier checks the common unit indices before doing this. Its native mixed calculation uses the same joint scenarios as the ordinary replay. It accumulates the score over at most six active translates, with at most 1000 per translate in the joint table. Thus each accumulator fits in signed 16 bits. In the unsplit joint calculation, a single active translate gives the original allowance. In the split calculation every marked condition is tested even when no translate offers a positive excess. On a sample for each list the accelerated and ordinary constructions of all columns agree.


The calculation uses the fixed cfix table on run7n. After extracting w2n812.zip there, run

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 16 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w2n812/cost12.cpp -o w2n812/cost12.dylib
nice -n 16 python3 -B w2n812/fastcheck.py 812
nice -n 16 python3 -B w2n812/audit12.py 812
nice -n 16 python3 -B w2n812/auditenergy.py 812
nice -n 16 python3 -B w2n812/auditbind.py
~~~

The compilation and fast check can also be replaced by python3 -B w2n812/replay12.py 812. Keep assertions enabled. The verifier builds on the W3ba scripts. The additional audit reconstructs the allowed signed coefficients from cfix and checks the simultaneous scenarios on a uniform grid. It compares every individual positive slot and tests both joint scores on sampled configurations from actual frequencies. All full price checks use integers and rational support maxima. This is an external computation. The branch tables are audited on the uniform mesh with the specified partners and omissions. The ordinary calculation builds the unit deductions from its own endpoint enumeration.

### Joint scenarios when the single nonunit is divisible by twelve

Keep the common-phase proof for residue six. For a signed nonunit N of residue zero modulo twelve and order one at three, write N as ±6R with R oriented to 1 modulo three. Now R is even, hence congruent to 4 or 10 modulo twelve. The same list of coefficients as in the residue-six calculation applies. Indeed a positive primitive pattern uses coefficient 3 or 6 on N. In the first case its multiplier has magnitude twice that of R, and in the second it has the magnitude of R. The coefficients on all the units are then fixed by their orientation. For order two take N equal to ±9R, with R now congruent to 4 modulo twelve. Only the pair of ratio 1 to 9 has positive excess. Higher orders allow no positive mixed gain. The choices of sign cover the folding of the cell of N by reflection.

The comparison bound for residue zero applies the separate pair and triple maxima with no restriction to one partner of a specified residue. The common-phase bound uses all twelve translates on which N hits, or the empty sum when N does not hit. The smaller bound is valid pointwise. Use at most twelve slots and signed 16-bit totals bounded by 12000 for the mixed part. This is the only change to the joint estimate when passing from the nonzero residue to zero. The directed unit graphs and the additional energy columns are unchanged.

If using a marked calculation, keep case 2 for order at least two at three. At order one exclude the patterns requiring 10R if this oriented unit is absent (−10). Otherwise require its marked cell in the common phase calculation (10). Both R residues 4 and 10 give 10R congruent to 4 modulo twelve. Replace exactly one projected law of type (0,4) by the law of (±6t,10t) in cells, as follows by uniformity of the phase of R. The two signs agree after the folding, and both are tested. With N of residue six the marked unit instead has residue 10, as in the earlier (8,0,1) profile, and the projected law belongs to the pair (6,10).

### The first list

The residues here are four 1s, four 4s and one 0. We make seven estimates. For order at least two at three use only the possible mixed pair with ratio 1 to 9. At order one use N equal to ±6R as above.

If no mixed triple has positive weight, remove all the individual mixed triple allowances from the separate score and take the smaller of that result and the joint bound at order one. This omission is on the separate side only. The separate calculation does not take a maximum across partners at residue zero, so these individual allowances are additive.

Otherwise fix a positive mixed triple. Inspection of the weight table gives five possibilities for the signed coefficients of the two units relative to R. In order, the pairs are (−2,10), (4,16), (−2,−20), (−8,−20) and (4,−5). All these unit coefficients are congruent to one modulo three. Their frequencies are even, and hence they are among the four units of residue 4. Requiring the last pair only when it is arithmetically possible would be a further refinement. Allowing it in all cases is safe.

In each of the five tests retain states in which some two distinct indices of residue 4 have cells compatible with the selected pair of coefficients and the observed cell of N. Use the union of signs on the coefficient 6 of N. The test enumerates open intervals of the joint cell partition, with an independent comparison on the common mesh of 2880 intervals. All endpoints are null. Use the complete joint score at order one on these states. Other states cannot occur in this case and are assigned the sentinel value before subtracting prices.

In the group of four pairs with residues (0,4), replace two copies of the pair envelope by the exact projected distributions for the two marked pairs. The sign on 6 has no effect since N is folded. In the group of six pairs with residues (4,4), replace one copy by the exact law of the selected pair. Every remaining pair has its ordinary envelope. As all pairs in a group have the same prices, the identities of the two marked indices need not be specified in advance. A frequency configuration with more than one positive mixed triple is covered by any such choice made once for all t. Apply the pure unit deductions throughout the seven cases.

### Pairing one-twenty-fourth of a period apart

This extends worker 1's shift bound to eight units, possibly with repeated anchor residue. Use the residual on each twelfth-grid state, including the prices as in the ordinary calculation. It is invariant under adding a whole translation step, simultaneous reflection and permutations within each residue group. Fold the nonunit separately when its residue is zero or six. All tests of marked cells use the common phase quantifier and are also invariant, with free nonunit signs for residues zero and six. More generally one can define the residual by doing the usual full-state canonicalization first.

Project the nine cell numbers modulo six. Normalize using any residue-one unit as anchor, by subtracting its cell times the residue vector. Among all choices of this anchor and simultaneous reflection (negative cells minus one), sort within classes and keep the smallest code. In residue zero or six replace the last projected cell c by min(c,5−c). Reflection of that one coordinate alone has no effect on this folded value. Keep the maximum residual of all full states projecting to each key.

The phase a twenty-fourth of a period later changes a cell by one of the two nearest integers to half its residue modulo twelve, reducing the result modulo six after halving, taking both floor and ceiling if odd. This follows by taking floors after adding half the actual signed frequency. No knowledge of the residue modulo twenty-four is needed. For every key generate all such successors using the canonical representative, then normalize, sort and fold again. This covers the successors of any representative. Translations and permutations commute with the calculation. Reversing phase exchanges the two directions of this shift, which differ by one full translation step. Independent reflection of the last coordinate in residue zero or six negates an increment of zero or three modulo six, leaving it unchanged. All endpoints are null.

For each key and each successor take half the sum of their two stored maxima. The maximum over those edges bounds the mean residual, by invariance of uniform measure under translation by one twenty-fourth. The support payment for the prices is the same as in the ordinary bound. One price vector must be used on both endpoints of every edge within that case.

### Degree nine, profile (9,8,0,4)

For 30 lists of residues and 104,242,968 configurations before the splits, 38 exact bounds have maximum 341247501289/341250000000 on zero-based list 25. Type h applies at 0. Type k applies at 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 26, 27, 28, 29. Type c applies at 24, 25.

Type h denotes the first list calculation above. Type k uses the joint bound with separate directed unit graphs and additional energies. Type p adds the pure unit deductions. Type b uses the cases 2, −10, 10 with these deductions in all cases. Type c combines 2 and −10 by a pointwise maximum, leaving 10 separate. On list 25 only, the first of the two type c estimates (−110) uses the one-twenty-fourth shift. The program takes the maximum of the exact integer residuals at each projected key and then checks all pairs of neighboring keys. It separately checks 1200 keys and shifts against a direct calculation on doubled cells. The other estimates take the maximum over individual states. The replay uses unsigned 32-bit orbit labels. On every list it compares all columns on a sample with the ordinary computation before maximizing the integer residual.

The calculation uses the fixed cfix table on run7n. After extracting w2n804.zip there, run

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 16 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w2n804/cost12.cpp -o w2n804/cost12.dylib
nice -n 16 python3 -B w2n804/fastcheck.py 804
nice -n 16 python3 -B w2n804/audit12.py 804
nice -n 16 python3 -B w2n804/auditenergy.py 804
nice -n 16 python3 -B w2n804/auditbind.py
~~~

The compilation and fast check can also be replaced by python3 -B w2n804/replay12.py 804. Keep assertions enabled. The verifier builds on the W3ba scripts. The additional audit reconstructs the allowed signed coefficients from cfix and checks the simultaneous scenarios on a uniform grid. It compares every individual positive slot and tests both joint scores on sampled configurations from actual frequencies. All full price checks use integers and rational support maxima. This is an external computation. The branch tables are audited on the uniform mesh with the specified partners and omissions. The ordinary calculation builds the unit deductions from its own endpoint enumeration.

### Removing overlap in case 108

In a type r cover one can use case 408 for the 108 branch. As in 108, mark −8R and exclude 10R. In 408 exclude 4R as well. This suffices because this branch is only requested with a complete cover of 104, which already handles any 4R present in the absence of 10R. The new exclusion only removes the matching gain from the common phase calculation. All the support and pair tests for the marked −8R are unchanged.

If the 408 bound needs a further split use 580, 581 and 587, with the same additional exclusion of 4R. These are 480, 481 and 487 respectively with that exclusion in force.

### Equal odd classes

For an odd nonunit of order one, if the two odd unit classes have equal sizes we can suppose R is 1 modulo twelve. Indeed if it is 7, multiply every frequency by seven and reverse the sign of N. The new R is 7R, the new signed nonunit is 3 times this number, the odd classes interchange and the even unit classes are preserved. The absolute reduced tuples determining the scores do not change. The integral is also unchanged, by the uniform distribution of seven times a uniform phase modulo one and the symmetry of the hit interval up to endpoints. All stationarity and moment arguments apply to the rescaled integers, which need not have gcd one. The zero or higher order gains covered by case 2 require no change.

Thus when the odd classes have the same size, the cover may omit 417, 447, 457, 487 or 587 when the corresponding case ending in 1 is used. The verifier may also substitute 604, 608, 610, 614 or 640 for 104, 408, 210, 304 or 410 respectively. These substitutions restrict the phase scenarios and pair laws to R equal to 1 modulo twelve and the sign of N positive relative to R. All exclusions and marked units are as before. The check for 608, just as for 408, only applies alongside coverage of the 4R case.

### Degree nine, profile (9,8,1,3)

For 12 lists of residues and 63,882,000 configurations before the splits, 28 exact bounds have maximum 45044745451247/45045000000000 on zero-based list 9. Type l applies at 0. Type k applies at 1, 4, 5, 6, 11. Type c applies at 2, 3, 7, 10. Type r applies at 8, 9. List 8 uses cases -148, 104, 408, 304, 410, 411, 417. List 9 uses cases -148, 104, 408, 304, 410, 411, 417. List 8 uses the one-twenty-fourth shift on case 408. List 8 uses the one-twenty-fourth shift on case 410. List 9 uses the one-twenty-fourth shift on case -148. List 9 uses the one-twenty-fourth shift on case 104. List 9 uses the one-twenty-fourth shift on case 408. List 9 uses the one-twenty-fourth shift on case 410. All other cases use the individual state maximum. For each paired case the checker also tests 1200 keys and shifts by direct calculation on doubled cells.

The accelerated replay stores orbit labels in unsigned 32-bit integers. For each fixed unit tuple, consecutive rows vary only the last nonunit cell, so the extra statistics on units can be computed once and repeated. The verifier checks the common unit indices before doing this. Its native mixed calculation uses the same joint scenarios as the ordinary replay. It accumulates the score over at most six active translates, with at most 1000 per translate in the joint table. Thus each accumulator fits in signed 16 bits. In the unsplit joint calculation, a single active translate gives the original allowance. In the split calculation every marked condition is tested even when no translate offers a positive excess. On a sample for each list the accelerated and ordinary constructions of all columns agree.


The calculation uses the fixed cfix table on run7n. After extracting w2n813.zip there, run

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 16 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w2n813/cost12.cpp -o w2n813/cost12.dylib
nice -n 16 python3 -B w2n813/fastcheck.py 813
nice -n 16 python3 -B w2n813/audit12.py 813
nice -n 16 python3 -B w2n813/auditenergy.py 813
nice -n 16 python3 -B w2n813/auditbind.py
~~~

The compilation and fast check can also be replaced by python3 -B w2n813/replay12.py 813. Keep assertions enabled. The verifier builds on the W3ba scripts. The additional audit reconstructs the allowed signed coefficients from cfix and checks the simultaneous scenarios on a uniform grid. It compares every individual positive slot and tests both joint scores on sampled configurations from actual frequencies. All full price checks use integers and rational support maxima. This is an external computation. The branch tables are audited on the uniform mesh with the specified partners and omissions. The ordinary calculation builds the unit deductions from its own endpoint enumeration.


## Seven units, one odd nonunit and five odd units in degree nine

This private computation supports the multiplier argument for [Berger and Mani, On sum-intersecting families of positive integers](https://arxiv.org/abs/2304.14167), Conjecture 1.2. For nine distinct positive frequencies of this profile it bounds the mean of the negative multiplier, with the same cfix and normalization as in the main draft, by one. The analytic estimates, sign conventions and interpretation as a bound for the conjecture are those of the main draft. This is an external rational certificate conditional on those estimates. The profile alone does not settle the conjecture.

Use worker 1's seven-unit proof for the pair law and moments and worker 3's basic twelve-cell calculation. The additional shift test here applies even with several possible anchors. For the exhaustive list, choose signs to put the units in residues 1, 7, 4, 10 modulo twelve, the odd nonunit in 3, and the even nonunit in 0 or 6. Multiplying by seven preserves the time average and interchanges 1 and 7. It sends 3 to 9, so negate the odd nonunit again to restore its signed residue 3. All even classes are unchanged. Thus the number of 7s ranges from zero through two, the number of 10s from zero through two, and there are two choices for the last nonunit. The resulting eighteen lists are in that order, with the last choice varying fastest.

Before testing compatibility, the base calculation uses two immediate restrictions on positive pair gains. Among units the only possible positive excess has primitive absolute ratio 1 to 10. Each entry has at most one incoming and one outgoing edge of that kind, so the sum of edge weights is at most each of the sums of incoming and outgoing maxima. Use the multiplicity of the exact two hits for each edge. For the odd nonunit and odd units the only possibilities are 3 to 5 and 9 to 1, with the nonunit first. They require different orders at three, and each fixes the partner in magnitude. For a nonunit congruent to 6 paired with a unit congruent to 10 these are again the only possibilities. Indeed, for a positive excess of type 3 to 4, 8 or 10 the common factor would be even, forcing the second magnitude to be divisible by four. Thus in each of these two mixed groups take only the largest possible gain. The positive primitive pair list is checked against cfix. Further restrictions come from the compatibility calculation below.

### Additional tests for seven units in degree nine

For list labels below, use the sign and permutation conventions of the twelve-translate argument. In particular, use the anchored unit row with its minimal reflection and take all the allowed sorted nonunit cells. The score is in thousandths, summed over twelve translates, multiplied by three halves and rounded up. The denominator is 18000. Take the minimum with the compatible selection bound of the six-unit case (9,6,3,2), here with all cell sizes twelve. Its calculation uses unrounded sums, then rounds up. Recover the initial unrounded integer sum by multiplying by two thirds and taking the floor, also for negative values. In the twelve-cell application every common root must be compatible modulo twelve, and the support tests cut at all points with denominator twelve times the absolute slope. Joint tests only discard impossible simultaneous gains. In particular the absence of a gain does not assert that a ratio is absent.

**Multiplicity restriction on a pair law.** A fixed ordered signed primitive ratio between two residue classes of sizes a and b occurs at most min(a,b) times, since each member has at most one partner. Inside one class of size a, use the smaller absolute entry first. The directed graph has in-degree and out-degree at most one and strictly increasing magnitudes, hence at most a−1 edges. Swapping the entries in a class preserves the projected pair law.

Write n for the number of pairs and c for this cap. For n greater than c project the deviations from the uniform law onto the pair labels before taking the convex hull. In each signed direction retain the two smallest primitive products through 400, using a repeated tail entry at 401 if necessary. Allow the uniform law and retain both signs of the tail as in the preceding CRT argument. A point from the short list is labelled by its ratio. A repeated point from different ratios, or a point also supplied without a ratio, is unrestricted. Here a direction is the actual projected integer numerator, before division by the product and by 12 cubed.

To bound any linear price choose a maximizing retained point. If this point has no restriction, using it n times suffices. Otherwise every other ratio is bounded by another retained point with a different label or no label. Indeed after removal of the maximizing ratio at least the first remaining inverse product in each direction is still supplied, and the uniform and tail options bound the other possibilities. The bound is therefore the maximum of the price on sums
\[
 kP+(n-k)Q,\qquad k=\max(c,n/2),
\]
where P and Q are retained points and the label of P, if restricted, differs from that of Q. For n at most c keep the previous hull.

**Moments.** For any listed group of units the sum over its unordered pairs of the twelve translated products of centered hit indicators has mean 24 times its signed pair energy. Use the upper energy table in the main argument, or the odd table if all are odd or all are 10 modulo twelve (divide the latter by two). The lower bound is −12 per pair by nonnegativity of the joint hit count. For a listed triple containing at least two units, normalize by its common gcd. For maximum at most 95 enumerate its signed residue triples by all common multipliers prime to three modulo twelve and all relative signs. Integrate on exact endpoints. For larger maxima use the earlier bounds 0.535 and 0.270, testing resonance by all signed residue equations. A nonadditive triple has lower bound −0.45 in this range, by the earlier negative plane estimate. Use the original lower bound if an additive relation is possible. Intersect these bounds with the earlier intervals.


### A shift bound for (9,7,1,5)

Use the twelve-cell sign conventions, ratio compatibility test, multiplicity bound and moment estimates of worker 1's seven-unit argument. On each translate the initial empty, singleton, pair and larger hit sets have scores 3000, −3000, 1582 and zero respectively, in thousandths. For each distinct hit set with positive excess in the table, its genuine ordered signed primitive pattern is permitted by the residue and joint phase tests. Patterns sharing a frequency determine their combined signed slopes up to a common factor. Reject inconsistent shared slopes, repeated magnitudes, incompatible residues or empty joint cell support. Every pair deficit forced by a chosen pattern or two intersecting patterns can be charged once when exactly its two entries hit. Count each distinct hit set with its multiplicity in the twelve translates. Maximizing over the remaining choices, including the choice to claim no excess for a set, bounds the true total because the actual positive patterns give a permissible choice. Take the smaller of this estimate and the usual degree-nine estimate. Both apply pointwise.

The profile has five odd units, two even units, one odd nonunit and one even nonunit. The last two signed residues are 3 and either 0 or 6. In a paired test, project the nine twelfth cells modulo six. Allow simultaneous reflection, which acts by negative cells minus one, and renormalize with each available residue-one unit as anchor. This renormalization subtracts the chosen cell times the entire residue vector. Sort within equal unit classes. For the even nonunit only, identify its projected cell c with 5−c. Choose the smallest resulting code. The two nonunits have different residues and keep their order.

At one twenty-fourth of a turn later, a coordinate of signed residue v modulo twelve has cell increment floor(v/2) or ceil(v/2), reduced modulo six after halving. Test all combinations, then renormalize each successor by the same rules. Thus one first retains the odd nonunit's projected cell with its orientation, allowing increments 1 and 2. For the even nonunit the possible increment is 0 or 3 according to its residue, in either case its own negative modulo six. This proves that folding the even nonunit preserves the successor test. A change of simultaneous orientation exchanges the forward and backward shifts, which differ by one whole twelfth-turn, already identified by normalization. Permutations preserve the set of choices. Endpoints may be discarded since all frequencies are nonzero.

For each key take the largest integer residual over all full states in that key. Every actual pair of times is bounded by the corresponding sum of stored maxima. Half the largest such sum bounds the integrated residual because the shift preserves uniform measure. Pay the price support bound once, using one vector on the whole list. This is the same reasoning as for the eight-unit shift, now with two nonunit coordinates. For the checks without pairing use the maximum of the individual residuals.


### Profile (9,7,1,5) replay

There are 88,554,816 full states in 18 residue lists. Lists 0 through 16 use the individual bound and list 17 uses the paired bound. The largest exact upper bound is 478600397549295667/478603125000000000 on list 17. Integer labels use 32 bits throughout the large state tables. The paired calculation also checks 1200 shifts directly on doubled cells. The sampled checks supplement the exhaustive price comparisons.

Extract w2n715.zip and run the following in its w2n715 directory on macOS with Python 3, NumPy and SciPy and with assertions enabled. The build regenerates the exact small-triple table and requires byte equality. The source files for the scoring, moments and pair laws are adapted from workers 1 and 3. The archive includes cfix, which must agree with the main draft.

~~~sh
. ./setup
sh build.sh
nice -n 18 python3 -B r11/audit715.py
nice -n 18 python3 -B r11/check.py 715 r11/pe715 r11/ph715
~~~


### Additional equal-class subcases for list 12

The same normalization permits 650 and 648 in place of 510 and 508 respectively when the odd classes have equal sizes. Case 650 marks 10R and excludes 4R, −5R and −8R. Case 648 marks −8R and 10R and excludes 4R and −5R. Both require R congruent to 1 modulo twelve.

If necessary split 650 by the presence of R as a unit. In 710 exclude R as well, so the mixed word (1,10) is unavailable. In 711 also mark R, requiring the pair and joint phase checks for the three slopes 1, 3 and 10. Their residues are distinct. These two cases preserve the exclusions 4R, −5R and −8R and require the equal odd class normalization.

### Degree nine, profile (9,8,1,4)

For 15 lists of residues and 104,242,968 configurations before the splits, 32 exact bounds have maximum 11261195425327/11261250000000 on zero-based list 12. Type l applies at 0. Type k applies at 1, 3, 4, 5, 9, 10, 14. Type c applies at 2, 6, 8, 11, 13. Type r applies at 7, 12. List 12 uses cases 2, 451, 604, 608, 614, 710, 711, 648, 411. List 7 uses cases -148, 104, 408, 304, 210. List 7 uses the one-twenty-fourth shift on case 210. List 12 uses the one-twenty-fourth shift on case 2. List 12 uses the one-twenty-fourth shift on case 710. All other cases use the individual state maximum. For each paired case the checker also tests 1200 keys and shifts by direct calculation on doubled cells.

The accelerated replay stores orbit labels in unsigned 32-bit integers. For each fixed unit tuple, consecutive rows vary only the last nonunit cell, so the extra statistics on units can be computed once and repeated. The verifier checks the common unit indices before doing this. Its native mixed calculation uses the same joint scenarios as the ordinary replay. It accumulates the score over at most six active translates, with at most 1000 per translate in the joint table. Thus each accumulator fits in signed 16 bits. In the unsplit joint calculation, a single active translate gives the original allowance. In the split calculation every marked condition is tested even when no translate offers a positive excess. On a sample for each list the accelerated and ordinary constructions of all columns agree.


The calculation uses the fixed cfix table on run7n. After extracting w2n814.zip there, run

~~~sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 16 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w2n814/cost12.cpp -o w2n814/cost12.dylib
nice -n 16 python3 -B w2n814/fastcheck.py 814
nice -n 16 python3 -B w2n814/audit12.py 814
nice -n 16 python3 -B w2n814/auditenergy.py 814
nice -n 16 python3 -B w2n814/auditbind.py
nice -n 16 python3 -B w2n814/cases814.py
~~~

The compilation and fast check can also be replaced by python3 -B w2n814/replay12.py 814. Keep assertions enabled. The verifier builds on the W3ba scripts. The additional audit reconstructs the allowed signed coefficients from cfix and checks the simultaneous scenarios on a uniform grid. It compares every individual positive slot and tests both joint scores on sampled configurations from actual frequencies. All full price checks use integers and rational support maxima. This is an external computation. The branch tables are audited on the uniform mesh with the specified partners and omissions. The ordinary calculation builds the unit deductions from its own endpoint enumeration.

The additional presence check enumerates the two orientations and all 64 subsets of the six relevant unit coefficients on both lists 7 and 12, including combinations that may be impossible. It also checks the marked-pair slopes and that each cover includes a case allowing all higher orders at three.


### Two assigned lists in profile (9,7,1,3)

This private supplement concerns the sufficient multiplier inequality for [Berger and Mani, On sum-intersecting families of positive integers](https://arxiv.org/abs/2304.14167), Conjecture 1.2. Under the estimates of the main draft it bounds the negative mean multiplier by one on lists 14 and 15. The frequencies are nine distinct positive integers, with signs and order chosen for the twelve-cell test. Both lists begin with 1,1,7,4,4,10,10,3 and end respectively in 0 and 6 modulo twelve. These are two of the twenty lists assigned to worker 4. This supplement only covers these two.

On list 14 use the seven-unit shift argument for (9,7,1,5) with three odd units instead of five. Its group tests apply without any prescribed group size. There are two possible anchors and sixteen successor choices, from the three odd units and the odd nonunit. The even nonunit is folded modulo six. The exact paired upper bound on 17,094,240 states is 7038240972606647/7038281250000000.

For list 15 let f and n mean that the odd and even nonunits in this order have absolute primitive ratio 3 to 10 and 1 to 10 respectively. Distinct magnitudes fix the order. In the absence of both events use case fn. For f use case −f and for n use case −n. These conditions concern the frequencies and hold throughout each integral. For fn delete both gains of the nonunit pair. For each of the positive conditions require the corresponding ordered pair pattern in the compatibility calculation even on translates where that pair does not score. It must fit the same original cell state. Include its gain only at translates whose exact hit set is this pair, and only once there. These tests preserve the genuine collection of positive patterns. Any pair deficit inferred more than once in a genuine collection has the same value at every occurrence and is charged at most once. The projected pair law for the two nonunits in each positive case is fixed, since there is only one pair and all compatible signs project to the same distribution. The separate check counts it on 1440 midpoint cells, a refinement of every endpoint grid for the two patterns.

Use the stronger moment bounds in part b of worker 4's argument, adapted from worker 1's calculation for (9,7,1,2). In this list there are six pairs of distinct residue classes among units. Bound their centered pair sums separately, and likewise bound the sums within each parity group, between them and over the seven units together. In each direction order the compatible primitive ratios up to product 150, apply the multiplicity caps, and charge at most 1/151 for each remaining term before multiplying by 24. For a within-group upper bound also use the DA10 estimate, dividing the even group by two before counting odd entries. These are ten columns. The eleventh is the centered triple sum on the four even units. At most two of those triples form three-term progressions, by summing the smaller number of available elements to either side of each potential middle element. Thus the upper mean for the translated sum is at most twelve times twice the sum of 0.715 and 0.310. Use the main draft's individual interval bounds as well.

The energy columns are linear combinations of pair counts and triple columns. The standalone checker combines their integer prices into the original prices before scanning all states. The support terms are still charged separately. The independent sanity check recomputes all eleven columns from the hit indicators on 1200 rows. The full price test in each branch ranges over 17,094,240 states.

Case fn gives 3396420518659261/3412500000000000. Case -f gives 111949332586029559/112612500000000000. Case -n gives 16065975062618719/16087500000000000.
    
For the seven-unit checks in this supplement, multiplication by seven sends the odd nonunit from 3 to 9 modulo twelve. Negate that coordinate again to restore 3. This is the sign convention in the preceding argument as well as in the w2n715 archive.

For list 14 use the w2n715 checker, with w2part713.zip extracted beside it. Use Python 3 with NumPy, SciPy and assertions enabled. In the w2n715 directory run

~~~sh
. ./setup
sh build.sh
nice -n 18 python3 -B r11/check.py 713 ../w2part713/case713_14 --partial
~~~

For list 15 the separate verifier is adapted from worker 4's blend calculation based on worker 1's seven-unit methods. In the w2part713 directory run

~~~sh
export PYTHONPATH="$PWD" TMPDIR="$PWD" OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
sh build.sh
nice -n 18 python3 -B sanity.py
nice -n 18 python3 -B current.py 15 ufn15 u-f15 v-n15
~~~

The listed price vectors use the standalone integer comparison directly. No component savings are needed. These are external rational checks, with the rest of profile 713 handled separately.


The supplementary local check d9/coverage713.py in the worker 2 notes compares the archived price modes with all four truth assignments and checks the four signed nonunit patterns (1,±10) and (3,±10) from cfix. The inherited docstring of current.py mentions 712. The code and price rows use index 15 of the twenty lists for (9,7,1,3).


### Degree nine, profile (9,6,2,3), list 11, branch 3bin

This is one case of the private calculation for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). It belongs to worker 3’s profile 623 and uses the multiplier and moment estimates in the main draft. Count it once, within that profile. For the set T of nine absolute frequencies the required inequality is L(T) = 1 − E h(T∩S) ≥ 0. The calculation bounds E h(T∩S) from above.

Use the oriented residues (1,1,7,4,4,10,3,3,6) modulo 12. Write the last three frequencies as 3m₀, 3m₁, 3m₂. Here m₀ vanishes modulo 3, m₁ is 2 modulo 3, and m₂ is nonzero modulo 3. The branch assumes a tenfold ratio among these three. By parity only the last frequency can be the larger member. The first cannot be the smaller member since 3 divides m₀ and does not divide m₂. Therefore m₂ = ±10m₁, with residue 2 for the plus sign and 1 for the minus sign. Keep the first two odd positions distinguished throughout.

For the positive ratio, if the phase of m₁ times 3 in cell units has integer part a and fractional part u, then the last cell is 10a + floor(10u) modulo 12. For the negative ratio reflect the last cell by b ↦ 11−b, away from null endpoints. This gives 120 equiprobable pairs for each sign under uniform circle measure. The projected pair statistic is invariant under that reflection. Of the two odd-even pairs of type (3,6) take one exact law and the restricted envelope excluding that ratio for the other. The signed tenfold condition is imposed in the compatibility calculation before pricing the excesses, without adding any score solely for imposing it.

The three nonunit cells translate by 4d modulo 12 under a time shift by 1/9, for d equal to (0,2,1) or (0,2,2). Average each class price over the three translates and charge the largest such average. The verifier allows all 72 resulting rows. Direct enumeration gives 60 consistent with the signed tenfold cell condition, so allowing the larger set is conservative. No independence between pairs or between translates is assumed.

The unit cells have 78²·12² multiset words before translation and common reflection. The single residue-7 cell precludes any nonidentity translation from fixing a word. A reflection followed by translation through k steps would need twice the residue-10 cell to be 10k−1 modulo 12, which is impossible. Thus each orbit has size 24. There are 36,504 representatives, each with 12·12·6 marked nonunit words after folding the last cell. The verifier checks all 31,539,456 states. With the lifted prices in pass the exact bound is

    27092683055535919 / 27094567500000000 < 1.

This establishes the finite comparison under the main draft’s analytic bounds. It gives no Lean result and leaves other lists and profiles to their respective checks.

For a standalone replay on macOS with clang++, Python, NumPy and SciPy run sh replay.sh inside w2part623. The checker and native sources come from worker 3’s w3ci and the common run7n base. support.py independently enumerates the group action, residue possibilities, cell support and orbit rows. tables.py compares the regenerated 84 rows to the constants in grid12.py. The direct tests use 384 marked samples, 72 orbit rows and 1,557 restricted pair comparisons. The external optimizer is unnecessary for replay.

### Independent degree-nine orbit and coverage checks for worker 2

The following audit concerns [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). It supplements the exact score comparisons. It uses the same residue lists and price data. All state totals include repetitions across separately priced branches where applicable.

For a class of n interchangeable entries with velocity v on a d-cell grid, take one of the 2d operations

    x ↦ s x − 1_{s<0} + jv (mod d),   s ∈ {1,−1},   0 ≤ j < d.

If the cycles on the cells have lengths l₁,…,lₖ, the number of fixed multisets is the coefficient of \(X^n\) in \(\prod_i(1-X^{l_i})^{-1}\), since the multiplicity must be constant on each cycle. Multiply these coefficients over the retained classes and average over the operations by Burnside's lemma. This calculation also applies when several classes have the same velocity but have to be kept separate.

In the ordinary twelfth-grid enumerations this quotient is taken on the unit entries first. Then append each allowed nonunit word, with independent folding of the even nonunit. On the two six-cell lifts the folded nonunit is part of the quotient itself. For an odd nonunit, translation by an odd number of steps swaps folded cells 0 and 2 and fixes 1. The other actions on the folded cells are trivial. In the 801 equality branch, keep the anchor as a separate singleton class and delete one coincident copy from the odd-unit multiset. Inserting that copy again is inverse to deletion and commutes with the action. The 801 and 810 lift partitions have 79 and 24 keys respectively.

The independent counts match the recorded lengths for the eleven complete profiles and the two assigned lists of 713. Across 332 checks the total with repetitions is 1,272,687,920. The largest reported bound is 11261195425327 / 11261250000000 on 814 list 12. For 801 list 5 the archived log records the maximum of three prices on a common domain, so the count includes its domain three times. The branch audit reconstructs the positive mixed patterns from the multiplier table. It checks 25 subdivided lists by testing all subsets of the possible coefficients for each source residue, or in 804 list zero, the higher-order case, absence of a positive mixed triple and each of the five possible positive mixed triples. The other special splits are the six-cell lifts and 713 list 15. Profile 623 is outside the 332 checks. Its assigned row of 149,564 prices agrees with the corresponding row of the combined archive.

For the seven paired lists we checked the shift operation independently on the projected grid. Use translation to place the first unit at zero, leaving 6⁸ words in each list. The label is invariant under adjacent swaps in the equal classes, including exchange of anchors followed by translation, common reflection followed by translation, and the allowed fold of an even nonunit. These operations generate the entire equivalence on anchored words. The label count agrees with Burnside's count, so there are no additional identifications.

In doubled cells lift each projected coordinate x to 2x or 2x+1, subtract its signed velocity, take the integer part after division by two, and reduce modulo six. The two lifts give the same result for even velocity. This backward shift and the forward shift differ by a whole twelfth translation. Decomposing a signed velocity modulo twelve changes the result only by a multiple of six. Reflection interchanges the two directions, while an independent fold is allowed only when the two increments are equal modulo six. Hence the multiset of successor labels is independent of the representative. On each class the computed backward multiset agrees with the one used in the forward comparison. Over the seven grids there are 11,757,312 anchored words and 12,374,784 successor entries, of which 10,496,412 are distinct directed edges when counted separately by grid.

These checks concern enumeration, case coverage, saved rational results and file consistency. They do not recalculate the price inequalities or prove the analytic inputs. The original certificate replays remain necessary.
