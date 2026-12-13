AI draft, not yet checked by a mathematician

# Quarter shifts for the degree eight and nine multiplier tests

Throughout the twelfth-grid arguments, multiplication by 7 fixes the remaining labels after reorientation. In particular 3 maps to 9, so negate that signed frequency to recover label 3. The score depends only on magnitudes. The individual reflection for a sign change preserves membership in the middle third off a null set. Compute all refined residues after this orientation.

Private supplement to the signed-circle draft on Berger and Mani, [On sum-intersecting families of positive integers](https://arxiv.org/abs/2304.14167), Conjecture 1.2. Use its table cfix and notation. The sufficient inequality here is
\( (-1)^{K+1}\mathbb E h(T\cap S(t))\le1 \).
A profile \((K,m,c,a)\) counts the size, units modulo three, odd nonunits and odd units after removing common powers of two and three. No statement about the whole conjecture or a Lean result follows from this supplement alone.

## Odd units and even nonunits

Take \(m\) odd units and \(n=K-m>0\) even nonunits. Orient the units to be 1 modulo 6. This preserves hit indicators almost everywhere and scores always use absolute frequencies. Up to multiplying the entire list by 7, the number \(d\) of units congruent to 7 modulo 12 is at most \(m/2\). Call the two classes R and S.

For each unit record its twelfth index \(x=\lfloor12\{ut\}\rfloor\). At the current phase, the quarter shift and the double the corresponding sixth indices are respectively
\[
 \lfloor x/2\rfloor,\qquad
 \lfloor ((x+3u)\bmod12)/2\rfloor,\qquad x\bmod6 .
\]
Use the histogram in each class, identifying a common cyclic shift and reflection of all sixth indices. At any phase the nonunit count is unchanged by shifts of a sixth. Uniform averaging over these shifts therefore gives the three third-bin counts of the units and those formed after adding three to each sixth index. Reflection preserves this average. For the pair and triple statistics on any one of R, S or their union, average over **both** such partitions before using the estimates in the main draft. In particular the sum of the two values of twice the energy statistic has mean four times the actual signed energy. Use the same-residue bounds of the eight-odd-unit calculation for R and S, the general odd bound for the union, and the earlier odd triple bounds with at most \(\lfloor(m-1)^2/4\rfloor\) progressions for a group of size m. Use zero triples when its size is below three.

The marginal distributions of (sixth state, nonunit count) agree between the average of the two initial phases and the double by invariance of uniform measure. One may take one R index to be zero before enumerating twelfths. Indeed a shift by k twelfths with k even adds a common sixth shift to the two initial phases and to the double, possibly by different amounts. For k odd it exchanges the two initial phases up to such shifts. A nonunit is divisible by six, so its two initial hit flags are either fixed or exchanged accordingly and its doubled hit flag is unchanged. Sort the remaining indices within each group.

### Pair distributions at resolution twelve

For two oriented frequencies u,v, put \(e=\gcd(u,v)^2/(uv)\) and divide both by a signed gcd chosen to be 1 modulo 6. Let A,B denote the residues modulo 12 of the resulting coprime signed integers a,b. Each residue is 1 or 7. For twelfth indices x,y the joint mass is
\[
 \frac{1+e(12|I_B(x)\cap I_A(y)|-AB)}{144},
 \qquad I_b(x)=\{bx,\ldots,bx+b-1\}\pmod {12}.
\]
For positive a,b, split a uniform phase into \((j+s)/(ab)\) with j uniform modulo ab and s uniform on the unit interval. The two residues of j are independent by CRT. Given \(w=\lfloor12s\rfloor\), the numbers of choices producing x,y are respectively \(\lfloor b/12\rfloor+1_{w\in I_B(x)}\) and \(\lfloor a/12\rfloor+1_{w\in I_A(y)}\). Average their product over w. Negating a reflects x to \(11-x\), replaces A by \(12-A\) and complements its interval after the corresponding reflection of w. Equivalently apply \(w\mapsto11-w\) to the two intervals in the reflected expression. This reverses the sign of the centered kernel, as required by e. The other sign change is identical.

For a same-class pair fold \(y-x\) modulo 12 to its unsigned distance from zero. For an R,S pair fold \(y-7x-3\) instead. For j from 0 to 6, center twelve times the indicator of distance j by subtracting 1 at the endpoints and 2 elsewhere. The expectations divided by e, by the interval count above, are

| A,B | Seven entries in order |
|---|---|
| 1,1 | 11, −2, −2, −2, −2, −2, −1 |
| 7,7 | 35, −50, 22, −2, −26, 46, −25 |
| 1,7 | 5, 10, 10, 10, −14, −14, −7 |
| 7,1 | 5, −14, 10, 10, −14, 10, −7 |

Both possibilities in each category are essential. For each of the three pair groups separately sum the centered indicators over its pairs. Multiply by four and subtract the first applicable row times the doubled-phase statistic of mean four times the group energy. For the cross group take the union statistic minus the two within-group statistics. The expectation of the residual lies in the span of the difference of the two possible rows. Eliminate its first nonzero coordinate and impose zero mean on the resulting six coordinates. These are the extra equality rows of quarter.py.

### Coupling the nonunits

Write the original nonunits as \(2^H3^J V\) for a list V of integers with no further common power of two or three. Both H and J are positive. In V let c' be its odd count and i,j the odd and even numbers of entries prime to three. The cases are \(1\le c'\le n\), \(0\le i\le c'\), \(0\le j\le n-c'\), \(i+j>0\).

At a uniform phase s for V record its initial and half-shift counts with the applicable two-hit or three-hit score bounds, and the doubled count. When H is one, these are precisely the nonunit observations at the two initial phases and the double, up to exchange, taking \(s=2^H3^Jt\). When H exceeds one the initial observations agree. Match their common value and the doubled count to the average of the two choices of initial observation for V and the same double. In both cases allow all compatible matchings with the unit states.

The coarse test uses the two odd counts at the initial phases and their complement in c' at the double. The two even counts at the initial phases agree and their sum with the doubled count, counting only one initial phase, is at most \(n-c'\). Use the usual count stationarity, first moments, pair bounds and scalar doubling identities from the main draft. When refining, apply the V tests of s9mix/odd.py and then if necessary s9mix/extras/mark.py, with the full partition into directed paths of all ratio-ten edges. An edge increases the absolute frequency by a factor of ten, so these components really are paths. A negative length in the data means an odd starting entry. Include the empty collection. The earlier proofs of these V tests are unchanged.

For K=9 an empty nonunit bin receives unit-only scores 3000, −3000, 1582, 0 in thousandths for zero, one, two or more unit hits respectively, with 1582 used at exactly two hits. A single even nonunit receives −3000 on an empty column and at most 1582 on a singleton. No positive triple in cfix consists of two odd units and an even nonunit, or of one unit and two nonunits. With two or three nonunit hits give the V score bound on each empty column and zero on the rest. In the coarse test use 2110 on two odd hits of V, otherwise 2150 on pairs and 1000 on triples. Sum over both initial phases and all six sixth shifts, dividing by 12000. All inequalities use upper scores.

### Four odd units and five even nonunits in degree nine

The coarse test or the two successive refinements just described cover all but two branches. In those branches H=1. Also retain the number of hits from even entries of V in the joint stationary state. This is a fixed subset of the original nonunits, so the same stationarity proof applies. In both cases d=2. One has \((c',i,j)=(2,0,2)\) without a ratio-ten edge, the other \((4,1,1)\) with that edge.

In each of the two probability distributions subtract the integer prices times the pointwise statistics and take the largest residual, then sum those maxima and add the charges for the moment bounds. The score scale is 12000, the price scale is \(10^7\), and all inequalities have nonnegative prices. The replay checks the integer size bounds, including the combined dot products, before computing the rational result. For profile (9,4,0,4) all 233 rows replayed, with maximum \(149905308880903/150000000000000\). This is an external computation.

Unpack w3a.zip inside the combined directory through run7n. From that directory run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3a/replay4.py
~~~

Use the same Python and numerical libraries as for run7n. With price data provided, the verifier makes no optimization calls. The separate auditpairs.py checks the projections on 736 signed pairs by direct grids.

## A smaller system for the quarter shifts

Keep a separate distribution on the twelfth configurations of the units. Impose all the earlier pair constraints and bounds and the full stationary sixth-count law on this distribution. For the joint calculation with the nonunits record only a projection of each sixth state. At level zero, this is the unordered pair of sorted third-bin count triples from the two halves. At level one also keep the sorted count triple after doubling. Level two keeps the whole sixth state. Match the histogram of the three projected states (the first two unordered) to the separate distribution. Apply stationarity to the joint projected state with the nonunit count as before. There are now three probability distributions, so take three residual maxima. None of these matches assumes independence.

### Six odd units and two even nonunits in degree eight

Use the coarse V test throughout. In an empty nonunit bin, an empty column contributes −3000, a singleton 3000, two odd units at most −1500, and any larger set at most zero. With one even nonunit, start from 3000 per empty column and −1582 per singleton. A lower pair cost requires the nonunit to be 6u with u odd. For H above one this is impossible. Otherwise the eligible partners are 5u, u, 7u, giving savings 1297, 223, 82 respectively. Add at most the largest such savings up to the number of singleton columns. With two nonunits charge at least 285 in each empty column. All discarded larger hit sets have nonpositive contribution.

Profile (8,6,0,6) uses all four d values, both common dyadic cases and both possible positive odd counts in V. The 16 rows have exact maximum \(14919908062337/15000000000000\). Unpack w3b.zip inside the combined directory through run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3b/evenrun.py 8 6
~~~

### Three or five odd units and all nonunits even in degree eight

Use the same quarter calculation. Refine the score on two nonunits by their positions in V after removing both common powers. If both are odd in V, charge at least 687, improved to 1500 if both are prime to three. For two lowest-layer entries always charge at least 376. If the only lowest entry is even and the other odd, charge at least 1383. In this last case a cheaper listed ratio would need an odd member divisible by three and an even member prime to three, and inspection of cfix excludes it. Otherwise 285 suffices. For one nonunit the three possible savings at 6u require that this member be odd and of lowest three-adic order in V, so discard those savings when this condition fails.

For the additional rows retain the entire sixth state or a projection as before, jointly with the nonunit count, its even part in V, and, where needed, the two parity counts in its lowest three-adic layer. The same stationarity argument applies to each fixed subgroup. The data file refine.ct has eleven rows in total, including the rows retaining just the count and its even part.

For (8,3,0,3) the maximum over 74 rows is \(24828749426147/25000000000000\). For (8,5,0,5) the maximum over 33 rows is \(1874891783779/1875000000000\). Unpack w3c.zip on the same run7n overlay and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3c/replayc.py
~~~

### Six odd units and all three nonunits even in degree nine

Use the smaller system with the degree-nine scores. Two cases need more information, with \((d,h)=(0,2),(2,1)\), where h is H capped at two. In V there are two odd members, one lowest and one higher, and a lowest even member. A ratio-ten edge forces the list A,10A,Z with A an odd unit and Z an odd multiple of three. Retain the individual hit flags of these three members in the joint stationary state.

Split on \(Z/A=3,3/5,9\) and their complement. The only possible pair scores above 1582 involving Z are for 3 against 10, 3 against 5 or 9 against 1 at the appropriate scale. Indeed 3 against 4 or 8 for the even member would make Z/A have even denominator. A positive triple requires Z=3A. For each of the three special ratios clear denominators and use the exact law at the initial phase, the half shift and the double on six times the least common multiple of the three resulting entries. The removed common scale is odd, so it preserves the half shift. In the complement use the exact law on A and 10A and allow the odd Z to hit in any one of the three phases. The same matching and stationarity arguments apply.

For (9,6,0,6) the 48 rows give maximum \(37499968410161/37500000000000\). Unpack w3d.zip independently inside the run7n overlay and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3d/replayd.py
~~~

### Seven odd units and one even nonunit in degree eight

For d=0 or 1 the coarse test suffices. Otherwise record the single nonunit's hit flags at the phase, quarter shift and double on the twelfth configurations themselves. When H is one, exactly one of the three flags is set because the two initial phases of the divided nonunit differ by half a period. When H exceeds one the first two agree and cannot be set together with the third. Enforce a doubled hit probability of one third and joint stationarity. Use the earlier scores when the nonunit misses, and when H exceeds one.

If the nonunit hits with H=1, let \(b_i\) count how many of the two third partitions put unit i in a singleton column. This number is invariant under the sixth-state symmetries, up to relabeling within R and S. Start from the two-half default of 3000 per empty column and −1582 per singleton. If the absolute ratio 5 to 6 is absent, take the two largest \(b_i\) and give savings 223 and 82 times them, respectively. If it occurs there is a unique designated unit. Split on its membership in R or S. Maximize the sum of 1297 times its count and the previous two savings on the remaining entries, over all possible designations in the specified class. This gives a valid upper bound since a given absolute frequency has the same partner across both halves.

The 12 rows for (8,7,0,7) have maximum \(6219803806019/6250000000000\). Unpack w3e.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3e/replaye.py
~~~

## Four odd units and one odd nonunit in degree nine

Use the previous five-nonunit tests in s9mix/extras/mark.py, including the ratio-ten paths, for each pair i,j of odd and even lowest-layer counts. If the unrestricted test fails, split on the existence of a mixed positive triple. The only possible one has absolute frequencies \(u,3u,5u\), and its presence requires i positive. In that case use the original marked test, fixing the phase law of one such triple. The other branch can use the old no-triple test or the following refinement.

Let X,Y,Z be the canonical unit sixth states at \(t,t+1/4,2t\). At t write f,g for the odd nonunit hit counts at t and \(t+1/2\), and t' for the common even count. At the double write q and l for the odd and even counts. At the double of the other initial phase these become r and l. Thus \(q+r\le c\), where c counts all odd nonunits. These relations also hold within the lowest and higher three-adic layers separately. Where the verifier keeps these counts separately it uses pairs (total, lowest).

Four probability laws suffice. Retain the unit twelfth law and the earlier nonunit law on the three interchangeably sampled columns. A third law couples the unit transition with q,r,l. A fourth couples a single initial unit state with one nonunit column and its two half-period tags, q and l. Both orders of the half-period tags are allowed. For a unit state the two half-period count triples are sorted internally, then ordered lexicographically. When they agree one can sort the corresponding nonunit counts. Match the fourth law to the mean of the two initial states in the third on (state, doubled odd and even counts). Match its (state, two odd counts, even count) to the doubled state Z with counts q,r,l. To determine their order, the first half at Z is the sorted histogram of sixth indices modulo three at X, and the other is the analogous histogram at Y. Sorting X and Y together with these labels preserves their association. The last two marginal matches recover the unit transition and the uniform column from the first two laws. All these matches follow by translating or doubling uniform t. No independence of either list is needed.

Average the score over the six translates at the single initial state. On a sole nonunit hit the degree-nine score starts at −3000 per empty unit column and 1582 per singleton. Only an odd nonunit can improve it, and only on a singleton column. The improvements for the ratios 3 to 5 and 9 to 1 are 528 and 431. They cannot coexist at a fixed nonunit because the units are prime to three. The first requires the lowest layer. Other scores use the previous bounds. The denominator is 6000.

### Exact high-energy refinement

Use this on twelve no-triple rows. Let E be the signed energy of the four odd units. For d=0 take \((p,C)=(67,16/100)\), and for d=2 take \((49,26/100)\). If \(E\le C\), retain only this bound in the refinement. Otherwise connect two units when their contribution to E is positive and the product of the reduced pair is at most p. Within a component list the primitive absolute frequencies by growing a spanning tree and clearing denominators at each step. All reduced ratios used in growth are coprime odd pairs with product 1 modulo 6, strictly between 1 and \(p+1\). A positive cross contribution is at most the reciprocal of the next integer 1 modulo 6 above p. For each partition of four, cap the energy by the exact internal sum plus this bound times the number of cross pairs. Orient the primitive frequencies to 1 modulo 6 and allow either simultaneous twelfth residue multiplier 1 or 7 in each component. Discard incompatible residue counts and upper bounds at most C. Enumeration verifies that at most two components survive.

For a connected list integrate its twelfth law directly. A common scale prime to six preserves uniformity. The primitive entries x may have residues differing from their assigned residues by a common factor 7. Over one twelfth of a period enumerate all breakpoints, identifying just the twelve shifts by multiples of the assigned residue vector. The shifts generated by the primitive residues are exactly the same group. No reflection of the twelfth indices is used here.

For two components use oriented primitive lists x and y. After dividing out a common signed scale write their multipliers as coprime signed integers a,b congruent to 1 modulo 6. The common scale accounts for a possible simultaneous residue swap. Put
\[
 P=12\mathop{\rm lcm}_i |x_i|,\qquad Q=12\mathop{\rm lcm}_j |y_j|.
\]
Fix \(a\bmod Q,b\bmod P\), taking nonnegative representatives A,B. For any cross pair x,y let \(u=\gcd(x,y)\). Its gcd is
\[
 g=u\gcd(A,y/u)\gcd(B,x/u)
\]
by coprimality. Its signed contribution is \(g^2/(xyab)\). For each sign of ab require \(|ab|>p\,\operatorname{sgn}(ab)g^2/(xy)\) for every positive cross contribution. Find the smallest product of absolute representatives in the two arithmetic progressions meeting all these tests, allowing either allocation of signs and relaxing coprimality. The search stops when the first factor times the least second factor cannot improve the best product. Call the resulting signed endpoint z. Thus \(1/(ab)\) lies between zero and \(1/z\). The energy is affine on this interval. A residue branch is unnecessary if both endpoints give at most C.

For the twelfth law consider cells i,j of the P and Q grids in the phases at and bt. Given \(\theta=bat\bmod1\), their inverse branches pair uniformly by the Chinese remainder theorem. For a signed b the conditional probability of the first cell is
\[
 1/P + \big({\bf1}_{I}(\theta)-B/P\big)/b,
 \qquad I=[Bi/P,B(i+1)/P)\pmod1.
\]
This follows by counting integers in the oriented interval with endpoints \(bi/P,b(i+1)/P\), discarding endpoints of measure zero. The other formula uses A,Q,j,a and arc J. Multiplying and integrating gives cell mass
\[
 \frac{1+(PQ|I\cap J|-AB)/(ab)}{PQ}.
\]
Aggregate cells by their unit transition and pair statistics. Therefore the entire joint vector of energy and histogram is an interpolation between the same two endpoints, even if some formal endpoint coordinates are negative.

For each endpoint round \(4E\) up and all histogram entries down in millionths. Add the low-energy vector with \(4C\) and zero histogram. The actual energy statistic has expectation bounded above by the energy coordinate of a convex combination, with actual unit histogram bounded below coordinatewise by its other coordinates. Nonnegative prices for these comparisons cost at most the maximum signed price over the rounded vectors. Add this to the four previous residual maxima and moment charges. All comparisons in the replay are integer or rational.

Profile (9,4,1,4) passes 89 rows with maximum \(74990136760583/75000000000000\). The independent grid program compares 16 connected and 24 two-component examples, including negative multipliers. Unpack w3f.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3f/replayf.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3f/checkcrt.py
~~~

## Four odd units and three odd nonunits in degree nine

Apply the previous four laws with c=3, keeping \(q_{\rm low}+r_{\rm low}\le i\) and \(q_{\rm high}+r_{\rm high}\le c-i\) when the layers are distinguished. Use the preceding unmarked or marked tests when sufficient. With a positive mixed triple d cannot be zero, since u and the oriented partner \(-5u\) have opposite twelfth classes. The energy is at most \(1/7-1/5+8/35\). The pair \(u,5u\) contributes \(-1/5\), each outsider at most \(4/35\) against the pair by the earlier marked calculation, and the remaining pair at most \(1/7\). Between the classes alone use \(-1/5+(d(4-d)-1)/7\).

Extend the high-energy test to \((p,C)=(49,205/1000),(67,190/1000)\). For partition \(2+1+1\) with pair 1 to 7, let q be the next integer 1 modulo 6 above p. Against each outsider the two contributions have the same sign with one seven times the other by comparing orders at seven. Thus the energy is at most \(1/7+23/(7q)\). The connected calculation now uses a vectorized integer endpoint sweep over one twelfth with the common shift chosen to put the first index at zero.

### A marked triple in the twelfth distribution

Mark \(u,5u,3u\). Orient u and if necessary dilate by seven to make it 1 modulo 12. The two marked signed units are \(u,-5u\). The old case d=1 therefore splits into one or three units of class S. Select the representative of the twelve translates satisfying \(\{ut\}<1/12\). Fifteen equal subintervals resolve the twelfth indices of \(-5u\) and \(3u\), since their relative breakpoints have denominators five and three. Require the exact joint histogram of these indices, allowing all placements of the other two units.

At each initial phase and at the double, tag each half-period count triple with −1 if the marked nonunit misses. If it hits, use 528 if \(5u\) is alone in its unit column, 1000 if the column is exactly \(u,5u\), and zero otherwise. This is the full possible gain on a solitary marked nonunit. A sixth shift exchanges halves and permutes columns. A twelfth shift exchanges the two initial states up to sixth shifts, exchanging their corresponding doubled halves. Thus the previous matches apply to the tagged data. A marked hit requires a lowest-layer hit. When both initial halves miss the mark, its double requires a lowest-layer hit.

Normally allow the unrestricted gains for unmarked hits. In one branch split according to whether another mixed triple exists. In its absence cap the other solitary gains at 528 or 431 as before. If two triples occur, their unit pairs are disjoint or form a chain. As in the earlier calculation for five odd nonunits the bounds are \(-2/5+8/35=-6/35\) and \(-9/25+26/175\le-6/35\) respectively. Use the common upper bound and unrestricted unmarked gains.

### Two paths of length two and one higher odd member

The divided nonunit list is \(A,10A,B,10B,Y\), with A,B distinct odd units and Y an odd multiple of three. Assign \(Y/A\) types 1,2,3 for \(3,3/5,9\) respectively and zero otherwise, and similarly for B. Up to exchange the types are
\[
 (0,0),(1,0),(2,0),(3,0),(1,2).
\]
Equal positive types force A=B. Type 3 cannot coexist with 1 or 2 by three-adic order.

Start pairs at 1582. Each path has score 2150. Type 1 also permits 2150 on Y and that path's even member. Types 2 and 3 permit 2110 and 2013 respectively on Y and the odd member. The ratios 3 to 4 and 3 to 8 are impossible as both even entries have exact dyadic order one. By inspecting the seven positive triples with these parities and three-adic layers, the only possibilities are Y with its entire type-1 path, or Y with both odd starts in case (1,2). Both receive 1000.

Record the three hit vectors at the phase, its half shift and the double for each block \((A,10A),(B,10B),(Y)\). A path needs 60 grid cells and the singleton six. Impose joint stationarity on the labeled hit sets. Use the column directly in the four-law test, repeating it three times in the column sum since the divided nonunit time is uniform.

For each pair of blocks use the preceding CRT formula with grid sizes P,Q. Take positive primitive multipliers a,b by removing the common gcd. Both are odd, a is prime to three and b is divisible by three precisely when the second block is Y. For special types use the exact primitive pair. Otherwise fix the residues \(a\bmod Q,b\bmod P\). Use the product of the positive representatives as minimum endpoint unless they violate distinctness or give an excluded type. In that event take the smaller product obtained by increasing either representative by its modulus. This is a lower bound for all possible products. Include independence as the other endpoint. Round each histogram down in millionths. Each true pair marginal dominates a convex combination of its endpoints. Use three additional probability distributions in the price calculation, one per pair of blocks. The final scaled residuals use Python integers.

The 109 rows for (9,4,3,4) give maximum \(74997666821791/75000000000000\). The direct grid test compares 378 primitive pair laws. Unpack w3g.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3g/replayg.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3g/inspectpairs.py
~~~

## Four odd units and two odd nonunits in degree nine

Use the same four laws, marked triples and energy refinement as for three odd nonunits. Add the cutoff \((91,140/1000)\) for d=0. For some rows retain the sorted pair of half-period count triples together with the sorted count triple at the double in place of the complete sixth state. This is the level-one projection described earlier. Its exchange rule uses the doubled half labels as before.

### One more three-adic layer

For seven rows take the entries above the lowest layer in V and divide them by their largest common power of three to form W. This preserves parity, the primitive scores and the uniform joint marginal with the half shift and double. Enumerate every nonempty lowest layer of W and all its ratio-ten paths. Take the disjoint union of their earlier second-layer laws. Within each component require its stationarity and make each moment bound homogeneous by multiplying the right side by that component's mass. The integer conversion multiplies by a positive integer and rounds the right side upward. This accommodates the actual list by putting all mass in its component.

Sample one column of W uniformly, keeping its odd counts and potential scores in the two halves, the common even count, and both counts at the double. Attach this information to the higher part of V with either consistent ordering of halves. In a column where the lowest layer of V misses and two or three higher entries hit, replace the score by the W bound. Retain the other estimates, and match the attached data to the uniform W column. Add the W law as one further probability distribution in the price check.

### Relative placements of the ratio-ten paths

In eight rows V has i=1 or 2 odd lowest entries and three even lowest entries. Its nontrivial path lengths are \((-2),(-3),(2)\) or \((-2,2)\), with negative length for an odd start. Include every singleton as a block as well. In a block of length m write the entries as \(a10^j\), \(0\le j<m\). Orient the common start a to 1 modulo three. For a phase \(\theta=\{at\}\) the columns numbered modulo three at which member j hits at t, its half shift and the double are
\[
 1-\lfloor3f\theta\rfloor,\quad
 1-\lfloor3f(\theta+\epsilon/2)\rfloor,\quad
 2-2\lfloor6f\theta\rfloor,
 \qquad f=10^j,\quad\epsilon=a\bmod2.
\]
The doubled column refers to doubling the translated phase. The grid size \(6\cdot10^{m-1}\) suffices. Enumerate all simultaneous placements, using common column permutations and exchange of halves. The first label can be fixed by translation. A possible higher odd entry hits in exactly one phase across all three columns. Impose stationarity on the labeled sets in columns up to permutation, and match the full distribution of the two half tags and doubled counts to the previous V calculation. The same column score choices are allowed in both, as at most one higher odd entry precludes simultaneous higher odd hits in the two halves.

For each pair of blocks use the CRT law again with their two grid sizes P,Q. Take positive primitive starts a,b and use the grid in reverse order when the corresponding multiplier is 2 modulo three. Any common negative orientation change just reflects the column labels simultaneously. If either actual start is odd the reduced parities are fixed. Otherwise allow every coprime parity choice. In both cases the reduced starts are prime to three. For each residue pair take the minimum product endpoint as before, moving up one modulus in either coordinate when the representatives make two frequencies identical or create a ratio-ten edge between blocks. Add the independence endpoint. Fold by the same column and half permutations and round masses down in units of \(1/4000\). Impose the resulting marginal inequalities separately for every pair, with a normalized convex mixture for each. Use one more residual maximum for the new placement distribution and one for each pair mixture.

The 153 rows for (9,4,2,4) give maximum \(24998836099363/25000000000000\). Direct integration also checked 94 relative placement laws. Unpack w3h.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3h/replayh.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3h/checknew.py
~~~

## Four odd units and four odd nonunits in degree nine

Use the same profile and marked tests. In the additional quarter tests the sole even nonunit belongs to the lowest layer of V. Write h for its dyadic order capped at two. If it lies on a ratio-ten edge then h=1. In the match with each initial unit state retain this even member's hit flag. For h=1 the two initial flags and the doubled flag sum to one. For h=2 the initial flags agree and cannot coexist with the doubled flag. These follow from the half shift of the divided frequency and the disjointness of a hit and its double.

In selected rows with h=1 bound the signed cross energy between the i lowest odd entries and the even one by
\[
 e/10+(i-e)/22
\]
where e is the smaller of i and one plus the number of ratio-ten edges. Indeed a positive reduced product must be 1 modulo three with exact dyadic order one. Its first possibilities are 10 and 22. Product 10 can arise as either 1 against 10 or 5 against 2. The latter can involve just one odd partner of the single even member. This explains the additional allowance of one.

In the last no-triple branch V has two odd lowest entries A,B, the even member \(10A\), and two higher odd entries. Match the relative columns of the path \(A,10A\) and the singleton B by the previous two-block CRT inequalities, retaining the higher layer calculation. For one higher hit with one lower odd and one lower even hit, remove the possible triple gain unless the lower hits form the actual path. In the listed triples the only way to have this parity and three-adic pattern is \(1,3,10\).

### Two marked mixed triples

For a single supporting triple use the earlier tagged test with the 528 or 431 bound on other solitary nonunits. For two supports one may again use the common energy bound. In the remaining cases use the two-mark construction from the earlier calculation with five odd nonunits. Retain the low odd counts and the even flag, as well as the two marked nonunit flags, at each phase. A marked hit requires a lowest odd hit. When just the marked member hits, allow the 528 and 1000 gains only on its corresponding singleton or pair of marked units. Use unrestricted bounds on other solitary hits, since a third support was not excluded.

For a chain, the marked unit factors are \(1,5,25\) and the nonunit factors are \(3,15\). Use their exact phase law on six times their least common multiple, and allow every possible placement of the remaining odd unit. For two disjoint pairs use two copies of the law on \(1,5,3\), allowing arbitrary relative column permutation and exchange of halves and fixing the sum of the two orbit histograms to twice that law.

For i=4 and no ratio-ten edge refine the disjoint calculation. Label a block by the three successive columns for its two units together with the phase in which its odd nonunit hits. Use the two-block CRT argument with both grids of size 90. For coprime primitive starts a,b, column labels in each block are multiplied by its start modulo three. One can remove a simultaneous column reflection, leaving just the relative multiplier \(ab\bmod3\) on the second block. Fold by simultaneous column permutations and exchange of halves. Both starts are odd and prime to three. Equal starts or starts in ratio five contradict disjointness, so in those residue classes raise the lower product endpoint as in the path calculation. Round masses down in units of \(1/4000\), require dominance by an endpoint mixture, and include its additional residual maximum. Direct grid integration compares 54 such block laws.

The 75 rows for (9,4,4,4) give maximum \(5999550469661/6000000000000\). Unpack w3i.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3i/replayi.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3i/checkdouble.py
~~~

## Three even units in degree nine

Write U for the three even units and N for the six multiples of three. As above, remove the common power of three from N to form V. Split by the numbers i and j of odd and even lowest entries in V, and when needed by their ratio-ten paths. We allow every pair from zero to c and zero to 6−c except (0,0). For the coarse rows take the six-entry count test of the main draft. For the path rows use the marked version with its option to adjoin the higher list W as above.

Each unit hits one column in the three translates by thirds. Its half shift has the same column. Match the joint law of U and a single N column with the V distribution by retaining the full count and score tag in each half, the lowest counts, and the doubled counts. The two halves can be sorted together with their tags. The three tags from V have aggregate law three times the single-column law. Impose stationarity from the two halves to twice the doubled law on the sorted U occupancies together with the odd, even and corresponding lowest counts of N. As before all scores are in thousandths and the sum over both halves and three U columns has divisor 6000.

### Exceptional pairs in U

Join pairs with primitive ratios
\[
 (1,2),(1,4),(1,5),(1,7),(1,10),(2,5),(4,5),(5,8).
\]
With no edge use the usual unit count and doubling constraints and cap the energy by \(3/13\). Indeed the only smaller coprime products of distinct units giving positive correlation are 4, 7 and 10 and all such pairs are listed. With two or more edges there is a common vertex of two edges. Choose the ratios in both orientations about this vertex, clear denominators, reduce and multiply by two. There are 90 distinct triples F. Their remaining common factor is prime to three. It merely reparametrizes uniform phase and may simultaneously permute the columns.

For a single edge write the triple, after a common scaling, as \((aF_1,aF_2,2b)\), with F twice an exceptional pair and a,b positive coprime units modulo three. There are eight possible F. Use the earlier CRT calculation on the pair grid \(P=6\operatorname{lcm}(F)\) and lone grid \(Q=12\). The column at phase t of frequency x is
\(x(1-\lfloor3xt\rfloor)\bmod3\), and the doubled column is obtained by replacing x by 2x. Relative to the pair, multiply both lone labels by \(ab\bmod3\). For positive representatives of a modulo Q and b modulo P disallow equality or an additional exceptional ratio with the lone member by advancing the product endpoint in that residue class when necessary. Include the independent endpoint. For a connected triple use the exact grid of size six times the least common multiple. Project the laws to the current and doubled occupancies and the current score bounds. Introduce one normalized distribution on the resulting list of candidate histograms and require domination of its mixture rounded down entrywise in units of 1/4800. This includes the actual law by interpolation. Use the same normalization in the dual calculation.

For no N hit, assign an empty column 3000 and a singleton −3000. Use cfix for a known pair and 1582 for an unlisted pair. A triple can score only 1000 for primitive (1,4,7) or 384 for (2,5,8), each forcing a connected graph. For at least two N hits only empty U columns need the V score. For one N hit use −3000 for an empty U column and 1582 for a singleton, then maximize the sum of gains over a common N frequency. A singleton \(4u,5u,8u,10u\) can earn 568,528,316,568 respectively against \(3u\). A singleton u can earn 431 against \(9u\). Only the last possibility survives for a higher N hit. For a pair with a lowest N hit use the five positive mixed triples from cfix with unit pairs proportional to (1,5), (2,8), (1,10), (4,10), (4,5), their third entries 3,3,3,3,6 and gains 1000,1000,1000,785,1000. Exclude an odd N hit when the candidate frequency still has a factor two after reduction relative to the common integral scale.

An unknown unit outside the edge cannot share a gain. Two singleton partners for one \(3u\) would have an exceptional ratio. Each mixed pair already gives an edge and any additional singleton partner from the list is joined to at least one endpoint, by direct comparison of these five pairs with the four singleton choices. The \(9u\) case has a unique partner and different three-adic valuation. Finally if each half has one odd N hit and no even hits, a fixed even unit can improve in at most one half. The possible odd partners from 3 against 4, 8 or 10 require distinct valuations at two of the unit. The other two possibilities require odd units. Thus a column with one unit earns at most \(2(2150)-568\) across the two halves, with −6000 for zero, 2000 for two and zero for three.

### A phase refinement

For i=1, j=3 in the difficult edge rows separate the connected triple \(F=(2,8,14)\). Write its frequencies as \(A(1,4,7)\) and put \(\theta=At\). Since A is even, the half shift fixes this phase, and doubling sends it to \(2\theta\). Adjoin to the occupancy state the index
\[
 \min(d,2M-1-d),\qquad d=\lfloor6M\theta\rfloor\bmod 2M,\quad M=4.
\]
Integrate the joint transition on a grid of size \(\operatorname{lcm}(12M,3\operatorname{lcm}(F))\), which resolves both folded indices and all unit labels at the two phases.

On both sides of this split also use the full relative path placement calculation of the earlier five-entry V argument, now for the four lowest entries. Match the separate path model to the ordinary one on the entire three-column tag histogram and include both sets of stationarity equations and all pairwise block laws. For c=2 the two remaining entries are one odd and one even. The odd hits once among the two halves and the double. The even flag has the same value on both halves and at most one of the initial and doubled flags is set. Thus the exceptional simultaneous score correction for two higher odd hits cannot arise. The path models use the same score choices, so the true law admits this matching.

For c=1 both higher entries are even. Allow the two counts \(t,l\) at current and double to be nonnegative with \(t+l\le2\). The same compatibility argument applies.

The 118 rows for (9,3,2,0) give maximum \(38853910517/39000000000\). The 92 rows for (9,3,1,0) give maximum \(49924191/50000000\). The direct integration test checks 288 coprime pair and lone laws, the 90 connected triples and the folded phase law. Unpack the corresponding supplement on run7n and run the applicable lines.

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3j/replayj.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3j/checkev.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3k/replayk.py
~~~

### Four odd nonunits

For (9,3,4,0) the same joint placement method applies for every lowest layer used by the refinement. With \(4-i\) higher odd and \(2-j\) higher even members take any nonnegative triple of odd counts summing to \(4-i\) and any nonnegative pair of even counts summing to at most \(2-j\). Match the placement histogram with the full count and score histogram as before. If one higher odd entry hits each half and a lone lowest even entry is present in both with no higher even hit, both placement models use the same simultaneous pair cap. At most one of the odd partners can improve on 1582. For an even lowest entry and an odd higher entry the possibilities for a larger value are 4,8,10 against 3, requiring distinct two-adic orders of the lowest entry. Include both assignments of the reduced score. With both odd hits in one half there is no such adjustment.

All 61 rows pass with maximum \(972728713307849/975000000000000\). The path check integrates 68 additional direct examples for the block types used. Unpack w3l.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3l/replayl.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3l/checkl.py
~~~

### Three odd nonunits

Use the preceding tests also at c=3. The difficult rows require the following additions. The phase refinement uses M=4 or 14, in each case with the full doubled grid.

#### Marking a positive triple in V

Here i=2 and j=2 or 3. There is one higher odd member and at most one higher even member. Any positive triple meeting both layers has precisely two lowest members. This follows by reading the seven positive primitive patterns of cfix. First allow no such triple, removing the triple bonus on a hit meeting both layers. Otherwise mark one, choosing a triple with the higher odd member whenever there is one. In the branch marking an even member, triples meeting the higher odd member are consequently worth zero.

For each possible marked pair of lowest vertices take both orders of each of the five mixed templates listed above and multiply by one or two according to parity. Retain the higher member's parity. An actual triple is an integral multiple of its primitive template with multiplier prime to three. Its parity pattern is among these choices. If a marked vertex belongs to a ratio-ten path, propagate the forced values by multiplying or dividing by ten along the entire path. Clear denominators and divide out the gcd. Reject inconsistent equations, coincident vertices, additional ratio-ten links across distinct paths, and wrong layer or parity assignments. For parity, if any assigned member is odd, the primitive vector must already have the assigned parities. Otherwise use twice the primitive vector. These operations leave a common factor prime to three. Permutations of paths with identical signed lengths preserve the model. To represent a pair it suffices to keep its offsets in the signed paths and whether those paths coincide.

Use the exact phase law of all these forced lowest members together with the higher hit flag. Integrate on six times the least common multiple. Identify a common column permutation and a simultaneous exchange of halves, carrying the higher flag with its half. The common scalar changes uniform phase and may simultaneously permute the columns, so this projection is invariant. Require the projected full placement histogram to dominate a mixture of the possible laws rounded down entrywise in units of 1/4000. Retain also the earlier two-path marginal constraints. Match this enriched placement model to the ordinary V model on the three-column count histogram with its lowest counts and doubled counts. Omit the score fields in this equality, as the enriched model now supplies the scores.

In each column of the enriched model take the minimum of the earlier score bound and the following upper bound. A pair starts at 1582 and a triple at zero. For a subset meeting the lowest layer, try every ordering of every improving primitive pattern on that subset. Its lowest entries must be units and its higher entries multiples of three, since the subset gcd is prime to three. If this proposal and a feasible marked assignment have a common vertex, their relative scale is fixed. Impose that scale, check the shared values and repeat the propagation and consistency tests on their union. Allow the proposed value if a consistent choice survives. For disjoint assignments leave the old bound. This retains the actual score since the actual frequencies witness consistency. A pair wholly in the higher layer keeps its old bound, because its common factor of three can cancel in reduction.

In three rows the higher odd member H is marked and the other higher member B is even. Split according to \(B=10H\). Indeed H has three-adic order one. The improving pair patterns with 3 against 4, 8 or 10 would force B to be a unit after removing the common power of three from N, and the other improving patterns apart from 1 against 10 require two odd entries. Thus in the complementary case 1582 suffices. In the equality case append the hit flag of B to the same exact marked law and include B in the assignment. A regression test uses lowest entries 1,5,2,8 and higher entries 3,30 at phase 3/20. The zeroth column then consists of the higher pair and must allow 2150.

#### The remaining higher layers

For \((i,j,g)=(0,2,())\) in the edgeless U case, and \((2,1,(-2))\) in the distinguished U triple case, split W by its actual numbers of lowest odd and even entries and its own ratio-ten paths. Match the full W count and score histogram to V as in the earlier layered calculation, using the original rational moment bounds for each W model. The two residual rows also impose the relative path constraints of V by the count-only link above.

In the first of these residual rows W has one lowest even entry and three higher odd entries. In the absence of an exceptional U edge, either the sum of the three signed pair energies is at most \(3/20\), or the primitive unit triple is \((1,13,169)\). To check this, with fewer than two positive reduced products at most 40 use \(1/13+2/41<3/20\). Otherwise list the two ratios about their common vertex in both orientations. For reduced pairs \((a,b),(c,d)\) with positive products at most 40 the resulting triple is proportional to \((ac,bc,ad)\). Exclude the listed exceptional edges and coincidences. The finite loop in enhance0 checks that the only excess is \(27/169\) for the stated primitive triple. In this case fix the U occupancy transition law to the exact histogram for twice this triple.

In the second residual row W has two lowest even members without a ratio-ten edge and one higher odd member. A positive W triple must be proportional to (3,2,8) or (3,4,10) in higher-first order. For each impose the exact count histogram at both halves and the double. In their absence remove the triple bonus precisely when all three W members hit without any lowest V hit.

The 212 rows for (9,3,3,0) have maximum \(374974101949/375000000000\). The separate grid calculation checks 62 marked laws, 456 subset bounds and two W laws. Unpack w3m.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3m/replaym.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3m/checkm.py
~~~

## Four even units in degree nine

Use the same exceptional graph as for three even units. For (9,4,5,0) the five nonunits are odd. The normalized V layer has i from one to five odd lowest entries and no even entries. There is no ratio-ten path among them. Use the same count, score and stationarity constraints as above, optionally also adjoining W. As the units are even their column occupancy is unchanged by the half shift. Use precisely the previous score rules, giving zero for four or more hits. When U has no exceptional edge its six pair energies sum to at most \(6/13\), and at most one singleton can gain against any one nonunit.

For a connected component choose twice the primitive list as representative. For two vertices this gives the eight edges, and for three it gives the 90 triples constructed above. A connected four-vertex graph contains a connected triple with one more incident edge. Attach that edge to any of the three vertices, clearing denominators and reducing as before, and discard coincidences. This gives 1197 lists. An independent enumeration using the two shapes of a spanning tree gives the same set.

Compute the column words at phase and double on the grid of size six times the least common multiple, up to simultaneous permutation of the three columns. For the connected case project to the current and doubled occupancies and the current score bounds. Use the earlier domination test with masses rounded down in units of 1/4800. An odd sole nonunit hit above the lowest layer has no possible gain against even units. For a lowest hit, maximize the total gain over a single common candidate as in the three-unit argument.

The remaining component sizes are \(2+1+1,2+2,3+1\). For each list of representatives form all joint placements of the components. Fix the first component's column orientation, allow arbitrary relative permutations for a second component, and allow each isolated member any two distinct labels at current and double. These labels are distinct since the two hits would otherwise require a point of the middle third to remain there after doubling, upon the column identification used in the formula for the labels. More explicitly, \(\lfloor6xt\rfloor=2\lfloor3xt\rfloor+e\) with \(e\in\{0,1\}\), and subtracting the two labels modulo three gives \(x(1-2e)\ne0\).

Use one normalized distribution on these placements. For each nontrivial component require each word mass to dominate the corresponding rounded grid mass times the total probability assigned to that list of representatives. Impose the ordinary unit moment and doubling constraints. Also bound twice the total pair energy on average by twice the internal energies plus a contribution between \(-2/8\) and \(2/13\) for each cross pair. The smallest negative-sign product outside the exceptional list is eight. These bounds are applied using the template probabilities and rounded outwards in units of 1/200. Match the placement law to the unit histogram in the joint score distribution. Some tests group the lists into smaller batches, with full coverage checked on replay.

For two hits across components use 1582. A positive pure triple lies in a single component. All possible simultaneous gains against one lowest nonunit are confined to a single component as well. Indeed, rescale that nonunit to six. Its possible subsets of gaining units are the four singletons at 8,10,16,20 and the five pairs (2,10), (4,16), (2,20), (8,20), (4,5). Any two disjoint subsets on this list have an exceptional edge between them. Take the maximum of the bounds from individual components, always allowing a lone unmarked singleton its full 568. For (9,4,5,0) only the odd partner bound is needed.

All 34 rows for (9,4,5,0) pass with maximum \(9990097976589/10000000000000\). The independent grid calculation checks all 1295 connected component laws. Unpack w3n.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3n/replayn.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3n/checkn.py
~~~

### Two odd nonunits among five

For (9,4,2,0) include all \(0\le i\le2\), \(0\le j\le3\) with positive sum and the corresponding ratio-ten shapes of V. The four-unit graph calculation now retains the even nonunit scores too. Against a solitary even hit above the lowest layer allow 431 over the baseline whenever a unit singleton exists. Against a lowest even hit maximize over all five mixed patterns and all singletons as before. In the disconnected tests use the cross-component exclusion verified for the nine possible supports. Use the five-entry relative path placement constraints and their full score-tag link where required, with the simultaneous cap for two higher odd hits as in the preceding six-entry case.

For seven residual tests of types \(3+1\) and \(2+2\), use the exact relative CRT placement bound in place of the free orientation coupling. The two representatives p and q are twice primitive, with q=(2) for a lone vertex. Remove the common factor two in the phase calculation. The component grids have sizes \(P=3\operatorname{lcm}(p)\), \(Q=3\operatorname{lcm}(q)\) for the respective lists p/2 and q/2. The actual component multipliers a and b can be made coprime and are prime to three. As in the two-block calculation retain \(ab\bmod3\) as the multiplier on both labels of the second block, after a common column permutation. If the least positive residue representatives modulo Q and P would give coincident entries or any cross-component exceptional ratio, raise the product endpoint to the smaller of the two products obtained by advancing one representative by its modulus. This is a lower bound on the admissible product. Interpolate with independence, rounding the masses down in units of 1/4800 after projection to both occupancies and the score bounds. Combine this with the V placement law as before. The direct test uses the actual frequencies on all three translates at the initial and doubled phases.

All 198 rows pass with maximum \(585916425217/585937500000\), and 149 direct integrations agree. Unpack w3o.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3o/replayo.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3o/checko.py
~~~

### One odd nonunit among five

Use exactly the preceding four-unit test with \(0\le i\le1\) and \(0\le j\le4\), omitting (0,0). The higher even counts in the V placement model now sum to at most \(4-j\). In particular in the path model for \(i=0,j=1\) and component sizes \(2+2\), adjoin the four-entry higher W law and divide the 36 unordered pairs of edge representatives into two groups of 18. The remaining batches are reconstructed from their index ranges, including singleton ranges handled by the two-block CRT law. The replay checks that every index in each family is covered.

All 258 rows for (9,4,1,0) pass with maximum \(239979349/240000000\). The independent two-block calculation checks 195 direct integrations. Unpack w3p.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3p/replayp.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3p/checkp.py
~~~

### Partial computation for four odd nonunits

The profile (9,4,4,0) remains open. Use the four-unit graph and the five-nonunit model with \(0\le i\le4\), \(0\le j\le1\), \(i+j>0\). For four residual tests of type \(2+1+1\), project the marked exceptional pair together with each isolated unit in turn. Use the CRT law above for the pair and a lone representative 2, retaining all six current and doubled labels up to a simultaneous column permutation. Both projections lie in the same convex hull of endpoint laws, so their average does too. For endpoint masses rounded down in units of \(1/4800\), the average dominates the corresponding mixture of rounded masses. Thus each of the two projected atoms carries coefficient 2400 on the left of the lower bound after scaling, with multiplicity if they coincide. Also, if \(p\) is the probability that the two isolated units have equal doubled labels, impose
\[
-1/4\le 3p-1\le 2/13.
\]
Indeed, \(3p-1\) is twice the signed energy of that nonexceptional pair.

The 218 verified rows have maximum \(29998871207213/30000000000000\). I replayed 217 together and one additional interval separately, checking that the latter removes precisely indices 45 through 89 in the \((i,j,g)=(3,1,(-2,))\) branch of type \(3+1\). There were 54 direct two-block comparisons and 133 direct projected comparisons. OPEN.txt records the remaining 504 branch and representative combinations across nine families, indexed by \((c,i,j,g,\text{component sizes})\) and zero-based indices into the corresponding list in dvar4.py. These are gaps in the certificate. No violation of the multiplier inequality follows from a failed fit.

Unpack w3q.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3q/replayq.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3q/checkpair.py
~~~

### Completion of the four-odd-nonunit case with four even units

This supplements w3q for the signed multiplier of the private draft on [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). This calculation concerns just (9,4,4,0). Keep the notation and the table cfix above. The file fromq.txt must agree with w3q/OPEN.txt.

For the 495 remaining indices of type \(3+1\), use the same batch and two-block tests as before. Two rows retain the word of the marked triple on both phases, up to common column permutation. Project the full unit law to this word together with the original scores and occupancies. Also project onto the word and the two flags of the even nonunit at the original phase and its double, and separately onto the word and the doubled flag of a uniformly chosen odd nonunit. In the latter projection the masses assigned to hit and miss on each joint atom are \(q/4\) and \(1-q/4\), where q counts odd hits at double.

To verify these projections, work at the uniform phase \(s=2t\). The triple is \(a p/2\) in this phase, with p twice primitive. For an even nonunit m the second block has frequency \(m/2\), for an odd one the doubled test has frequency m. In both cases call this frequency b. Divide a and b through by their gcd. Then \(3\nmid a\), \(3\mid b\), and b is odd in the odd test. On the second grid of size six, cell y has initial flag \(\lfloor y/2\rfloor=1\) and doubled flag \(y\bmod 3=1\). For an odd nonunit use only the first of these flags in s. For the isolated unit use b prime to three, with the column permutation and exclusions of the earlier two-block test. The first grid has size \(P=3\operatorname{lcm}(p)\). Apply the preceding CRT interpolation at residues modulo 6 and P, retaining independent endpoints and rounding down at scale 4800 after projection. Each projected law has its own mixture. The mixed odd law is allowed since the feasible set is convex.

For the nine remaining indices of type \(2+1+1\), keep the partition of four unit positions by equal column labels, modulo exchange of the two isolated positions. Match its joint law with the nonunit counts under doubling as for the sorted occupancies. Where needed, remove the largest common power of two from U alone, and write the resulting list as \((a p/2,b,c')\), now with p twice a primitive pair. Split by the three parities of \((a,b,c')\), with the last two sorted and at least one odd. On the unit marginal, keep the whole word \((x,z)\) of the four current and doubled labels, up to a common permutation. For each odd entry of this divided list replace \(x_j\) by \(3-x_j-z_j\), leaving every other label fixed. Equate the masses of words paired by this involution. Indeed, half-translation in the divided phase has precisely this effect. Passing to the divided list changes all labels by a common permutation and reparametrizes uniform measure. No such symmetry is imposed on the nonunits jointly with the divided units.

In the remaining branches \((i,j)=(2,1)\). The two higher members of V are both odd. Unless their primitive ratio is 3 to 5 or 1 to 9 their pair score is at most 1582. In the exceptional case bound it by 2110 and use that the probability of both hitting at the double is \(1/9\), by zero signed energy. These score adjustments apply only to precisely those two hits in V, hence only to the empty unit columns.

For the last three branches first suppose that no positive triple in V contains exactly one higher member. Set the corresponding triple scores to zero. Otherwise such a triple is \((d,3d,5d)\) or \((d,3d,10d)\). Indeed the other positive mixed triples require two even lowest members or an even higher member. Here d is odd and prime to three. The second triple requires a ratio-ten edge in the lowest list. The other higher member must be \(27d\) or \(9d/5\), since the alternatives \(5d\) and \(d/3\) are excluded by order at three. Thus, up to scale, take \((d,w)=(1,27)\) or \((5,9)\) for d and the remaining higher member w. Integrate the four known members on the grid of size six times their lcm, keeping their exact subsets at both halves and the double. The common multiplier is odd and prime to three, so the labels of the layers and the half shift are preserved. Add the fifth, lowest member in any of its possible positions. If odd it hits once across the three phases. If even its two initial flags agree, and an initial hit excludes a doubled one. Match the resulting count law to the original joint model, keeping the odd totals and lowest odd counts together in each half and the double, with the even flags. Each of the known four-member atom masses is bounded above by its grid probability. Normalization forces equality.

The 420 further rows of type \(3+1\) have maximum \(24992426729347/25000000000000\), and the 49 of type \(2+1+1\) have maximum \(129975798978971/130000000000000\). The additional direct tests compare 258 ordinary two-block laws, 197 enriched unit laws, 112 even and 76 odd nonunit laws, and the four marked supports. Together with w3q there are 687 checked rows. Unpack w3q and w3r alongside one another on run7n. Run the w3q checks above, then

~~~
cmp w3q/OPEN.txt w3r/fromq.txt
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3r/replay31.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3r/replay211.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3r/checkr.py
~~~

## Three units, two of them odd, by eighteen translates

This is a further external check of the signed multiplier for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). The implementation adapts the degree-seven run8n r8u calculation and worker 2's degree-eight d8 and fast routines to upper bounds on the odd-degree score. The notation here agrees with the main draft.

After removing common powers of two and three, orient signs to give each unit residue 1 modulo three and each nonunit residue 3, 9, 12 or 0 modulo 18. Sign changes preserve hits almost everywhere. Multiply the whole list by 1, 7 or 13 to minimize the sorted unit residues, sorting the odd units before the even ones. This preserves the expectation and fixes the nonunit residues. With an odd unit the first residue can always be 1. Enumerate all sorted residue lists up to this operation, with repetition, including all splits by the numbers of residues 3 and 12.

For each unit use 18 cells and for each nonunit use six. Write \(d_i\) for these resolutions, \(w_i\) for the signed frequency divided by \(18/d_i\) modulo \(d_i\), and \(x_i\) for the current cell. Translation by one eighteenth adds w. Use a translation to put the first unit at cell zero. Retain the least unit word under translation, common reflection and sorting within residue groups. In computing that least word it suffices to test each candidate anchor of residue 1. Enumerate the nonunit cells independently in sorted order within groups. For residues 0 and 9, fold the indices under reflection since the opposite frequency has the same residue. These symmetries preserve the summed costs and the statistics used below. The orbit calculation on the coarser grids uses the corresponding reflections.

Over the 18 translates sum 3000 for no hit, −3000 for one hit, 1582 for two and zero otherwise. Add the largest possible excess for each pair or triple occurring as the whole hit set on a translate. For this test try each cfix row with positive excess, all assignments and relative signs of the primitive frequencies, and every common multiplier modulo 18 giving the specified residues. An overall sign can be absorbed in that multiplier. Require also simultaneous occurrence of the original cells somewhere on the signed primitive phase curve, using the grid of resolution the lcm of the products of the absolute primitive entries with their cell counts. The true phase times the common signed multiplier witnesses this requirement whenever an excess is earned. Thus independent maxima are valid upper bounds even when they come from incompatible ratios. The bit masks in core.py simply count the translates on which each particular subset is exactly the hit set.

Use the two dilation identities. For \(r=2,3\), the coarser grid has resolutions \(D_i=d_i/r\). Subtract r times the price of the class of \(x\bmod D\) from the sum of the prices of the classes of
\[
 \left\lfloor ((x+kw)\bmod d)/r\right\rfloor,\quad 0\le k<r.
\]
The expressions have mean zero since each translated phase and the dilated phase are uniform. Take classes modulo common translation and reflection, independent folds at 0 and 9, and permutations within each residue. Under fine translation the r summands cycle, with an extra coarse translation on wrapping around. The first fine cell is zero, so its coarser index is zero throughout the lookup.

Where required, retain the 36 pair positions using the pair CRT envelopes of the main draft, projected to the same two-coordinate classes and summed by residue pair. Include its centered triple intervals by residue type, omitting triples with just one unit. Each statistic sums products of three centered indicators over the translates and divides by three. The interval for a single triple therefore acquires a factor six. For three units or three residues in \(\{3,12\}\), use the upper bound .715, reduced to .310 if no progression congruence holds, or .616 and .180 respectively when all are odd. The latter residue group is treated by division by three, so lack of a progression modulo 18 before division still rules out a progression. For other triples use 1.2. Use the main draft's lower bounds −.280 for odd triples in a common lowest layer, −.500 for other odd triples, −.600 when a signed sum zero is impossible, and −1.5 in general. For the sum on m units use at most \(\lfloor(m-1)^2/4\rfloor\) progressions, with .715 on those and .310 elsewhere.

Prices are integers in units of \(10^{-7}\). From the score divided by 18000 subtract the priced statistics, take the maximum on all retained states, then add each maximum linear price over its pair envelope or triple interval. The verifier checks the integer ranges and computes the final bound rationally. The optimizer, including any trial on a subset of states, is unnecessary for replay.

For (9,3,1,2), 64 lists used only the dilation identities, eight used the further statistics. The 72 lists account for 8,756,748 states. The largest upper bound is \(44993909/45000000\). The audit checks coverage of all 216 unnormalized residue lists and compares 2880 sampled states against direct counts, including an independent construction of 118 ordered pair and triple excess tables. Run on run7n with w3s.zip extracted alongside its files.

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3s/replay9.py 312
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3s/audit9.py 312
~~~

### Three units and two odd nonunits in degree nine

For (9,3,2,2) use the same eighteen translates as for (9,3,1,2). Two lists with unit residues (1,7,10) need one extra split. Put \(t=x_0+x_1+x_2\pmod {18}\) for the unit cells. If the three signed frequencies sum to zero, their three fractional cell remainders have integral sum, hence 1 or 2 off the boundaries. Retain t equal to 17 or 16.

Otherwise the sum of their phases is uniform on the circle. In cell units the center sum has circular distance \(D+1/2\) from zero where \(D=\min((t+2)\bmod18,(-t-1)\bmod18)\). The actual distance differs by at most 3/2. Thus for k from 0 through 7 the probability of \(D\le k\) lies between \(\max(0,2k-2)/18\) and \(\min(18,2k+4)/18\). The test is invariant under common translation and reflection. Reversing one sign in the sum cannot give zero modulo three. No entry can be the middle of an arithmetic progression modulo 18 in this list. The interval for the centered product is therefore [−.600,.310] by the bounds of the main draft.

There are 43 lists using only stationarity, 45 using the additional statistics, and two with the split, giving 92 checks over 16,839,900 original states. The largest upper bound is \(3599723/3600000\). The independent checks cover 270 unnormalized lists, 3600 sampled states and 142 ordered gain tables. Unpack w3t.zip alongside the run7n files and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3t/replay322.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3t/audit9.py 322
~~~

### Three units and five odd nonunits in degree nine

For (9,3,5,2) use the same eighteen translates. The two lists needing a split have unit residues (1,7,4). Write a,b,c for the signed unit frequencies and put \(t=x_0+x_1-2x_2\pmod {18}\). Any progression after signing the magnitudes must have the even term in the middle. Its signs must agree with the orientation up to common reversal by reduction modulo three.

If \(a+b\ne2c\), the linear form on the phases is uniform. Its circular distance from zero in cell units differs from \(D=|t|_{18}\) by less than two. For k from 0 through 6 the probability of \(D\le k\) is therefore between \(\max(0,2k-2)/18\) and \((2k+4)/18\), using integrality of D for the lower estimate. Use .310 as the upper centered triple bound and delete the pure triple gain. The only positive pure triple with this parity is (1,4,7), which is a progression.

If \(a+b=2c\), keep \(t=0,\pm1\), since the cell remainders contribute strictly less than two in absolute value. Separate the primitive magnitude lists (1,4,7) and (1,2,5). After a common signed scaling, the oriented triples are respectively (1,7,4) and (−5,1,−2), by reducing the oriented endpoints modulo 18. For either fixed triple impose its exact law on the three unit cells modulo common translation and reflection. This comes from the uniform phase grid with denominator 18 times the least common multiple of the magnitudes. Remove unsupported states and use the exact costs for unit pairs. The only positive mixed triple containing both odd units is (1,3,5). An endpoint ratio of 1 to 5 forces opposite signs by reduction modulo three and hence the (1,2,5) case. Remove this bonus everywhere else. Outside both exceptions also delete the pure unit triple bonus.

In this last branch divide a,b,c by their common gcd. The resulting entries are pairwise coprime by the progression identity and oddness of both endpoints. By the pair formula the sum over three pairs and 18 translates of products of centered indicators has expectation
\[
36\left(\frac1{ab}+\frac1{ac}+\frac1{bc}\right)=\frac{108}{ab}.
\]
The signs in the formula follow from the common residue modulo three. For opposite signs the absolute product is at least 11 after removing the 1 to 5 ratio. For equal signs it is at least 13 after removing 1 to 7, since distinct odd factors have product prime to six and congruent to one modulo three. Thus use the interval \([-108/11,108/13]\) when needed.

Only the list with nonunit residues (3,9,9,9,9,12) needs a further split, and only for (1,4,7). Write the units as \(g(1,7,4)\), where \(g\equiv1\pmod {18}\). Either there is no positive pair excess between a unit and a member of residue 3 or 12, or such a member has signed ratio to g in
\[
 \{-21/5,-3/5,3\}\quad\text{or}\quad\{-12/5,6/5\}
\]
respectively. Indeed for each positive pair row (p,q) and each unit coefficient x try \(\pm xq/p\) and the reverse. A reduced denominator must be prime to six, and the residue is determined by modular inversion. In the first branch delete all these pair excesses. In each other branch choose one witness. For ratio n/d impose also the exact orbit histogram on the four marked cells using frequencies \((d,7d,4d,n)\) and resolutions (18,18,18,6). Use exact pair costs between the witness and units, leaving any other possible bonuses bounded as before.

There are 66 stationarity lists, four further unsplit lists, and 13 checks for the last two lists, over 8,756,748 original states. The maximum is \(9999263/10000000\). Direct checks cover 216 raw lists, 2880 sampled states and 118 ordered gain tables. A separate interval partition reconstructs all seven marked histograms with 113 classes. Unpack w3u.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3u/replay352.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3u/audit9.py 352
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3u/auditprog.py
~~~

### Three units and three odd nonunits in degree nine

For (9,3,3,2) take 59 lists with only the two dilation identities and 31 more with the pair and centered triple bounds. Of the remaining six, use the same additive split as for (9,3,2,2) on one list with unit residues (1,1,16) and two with (1,7,10). In both patterns the sum is 18 and no residue r satisfies \(3r=0\pmod {18}\). Exchanging two equal residues preserves the sum. Use the progression split of (9,3,5,2) on the three with (1,7,4). For two lists, keeping the three permissible values of the cell difference in the progression case already suffices. The other requires the two exceptional primitive lists and the energy bound on the complement. No marked nonunit is needed.

The 96 lists cover 20,582,100 original states. All 104 upper bounds are at most \(15748659221/15750000000\). Direct checks cover 288 unnormalized lists, 3840 sampled states and 146 ordered gain tables. Unpack w3v.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3v/replay3.py 332
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3v/audit9.py 332
~~~

### Three units and four odd nonunits in degree nine

For (9,3,4,2) take 59 lists with only the dilation identities and 20 more with the further statistics. Use the additive split on two lists each with unit residues (1,1,16) and (1,7,10). Use the progression split on six with (1,7,4) and one with (1,1,10). The latter again has two odd endpoints, with the unique possible even middle. The progression expression is symmetric in the two endpoint cells. In each progression case the restriction to the three permissible values of the cell difference suffices.

The 90 lists cover 16,839,900 original states. All 101 bounds are at most \(9996309/10000000\). Direct checks cover 270 unnormalized lists, 3600 sampled states and 142 ordered gain tables. Unpack w3w.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3w/replay3.py 342
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3w/audit9.py 342
~~~

## Twelve translates for degree nine

For the next checks we use the degree-seven and degree-eight twelve-translate idea for the upper bound on the odd-degree score. Orient unit signs to give residues 1 and 7 for odd units and 4 and 10 for even units modulo 12. Orient each odd nonunit to residue 3. Even nonunits have residues 0 and 6. Multiplication by seven exchanges the two odd unit residues, preserves the other unit residues and preserves the nonunit residues after reorientation. Thus enumerate all multiplicities with at least as many 1s as 7s. The profiles here have an odd unit, so the first entry is 1 modulo 12.

Use twelve equal cells on every coordinate. Translate by a twelfth to put a unit of residue 1 in cell zero. Sort within residue classes. Among the possible choices of anchor and common reflection take the least unit word. To see the test, reflection sends a cell x to −1−x modulo 12. After this or the identity, subtract the new anchor cell times the residue vector. These are precisely the comparisons made in cells. Enumerate all nonunit cells independently, folding the indices at 0 and 6 by reflection. This last operation corresponds to changing an individual sign without changing the residue. All cost and law tests are invariant under these operations.

Compute a sum Y of upper scores over twelve translates by the same positive-excess compatibility test as with eighteen translates, using modulus and cell count twelve throughout. Convert to an upper numerator at denominator 18000 by rounding \(3Y/2\) upwards. Apply both dilation identities for 2 and 3 to the grids with six and four cells, respectively. A price can either retain all residue groups (letters b and s in the verifier) or depend only on the residue groups modulo the coarse cell count (g and f), with independent folds at self-opposite residues in that modulus. In either case the projected orbit label is invariant under the original symmetries. The lookup table first normalizes the leading cell by translation. It ranks the sorted, possibly folded cell values separately in each group and then identifies common translates and reflections. The first coordinate is already zero in every such lookup because for \(0\le k<r\) its shifted cell k has quotient zero on division by r.

For s and f add the pair CRT envelopes with modulus twelve, product cutoff 400 and tail endpoint 401. Project onto the pair orbits using the original residues. As before, for a residue pair with multiplicity h the mean of the sum of its h incidence vectors belongs to h times the convex hull of a single pair law. Use the centered triple product sums over twelve shifts, with the preceding intervals multiplied by twelve and by multiplicity. Here the special bounds for a common lowest layer are used only for triples of units. Progression and signed sum exclusions test congruences modulo twelve. Include the same aggregate progression bound for all units. As in the eighteen-translate check the integer dual is evaluated against every state, with exact rational contributions from the envelopes. One may partition the states into blocks since prices and envelope charges are common to all blocks.

For (9,4,0,1) and (9,4,0,3) there are 24 lists and 5,678,400 states each. The respective maxima are \(109347633/109375000\) and \(272939440727/273000000000\). The audit enumerates 48 raw lists per profile and checks 1536 states each against direct translation, sorting, hit, moment and gain calculations. It also checks the CRT formula against 1768 direct primitive grid comparisons. Unpack w3x.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3x/replay12.py 401 403
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3x/audit12.py 401 403
~~~

### Four units, two of them odd, with five even nonunits

For (9,4,0,2) all 36 lists use the same twelve-translate test with the original residue groups and full pair and triple statistics. There are 12,684,672 states. The maximum is \(818083135931/819000000000\). The direct audit checks 54 raw lists, 2304 sampled states, 64 ordered gain tables and 1768 primitive pair laws. Unpack w3y.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3y/replay12.py 402
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3y/audit12.py 402
~~~

### Five units, four of them odd, with four even nonunits

For (9,5,0,4) the twelve-translate test with the original residue groups and full pair and triple statistics gives 30 bounds over 16,212,105 states. The maximum is \(1962255653/1968750000\). The audit covers 50 raw lists, 1920 sampled states, 57 ordered gain tables and 1768 primitive pair laws. Unpack w3z.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3z/replay12.py 504
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3z/audit12.py 504
~~~

### Four units, one odd, and five odd nonunits

For (9,4,5,1) use the eighteen-translate test of (9,3,1,2) with four unit coordinates. There are four unit triples, with at most two progressions. Each dilation lookup first sorts and folds the groups of the coarser cells, as in the twelve-translate test, keeping the original residue classes and folding only the original residues 0 and 9. The original mixed grid of 18 and six cells permits both dilations. In particular the shift is 1 on residue 3 and 3 on residue 9.

The maximum over 60 lists and 17,837,820 states is \(1731886050319/1732500000000\). The audit covers 180 raw lists, 2400 sampled states and 70 ordered gain tables. Unpack w3aa.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3aa/replay9.py 451
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3aa/audit9.py 451
~~~

### Four units, three odd, and five odd nonunits

For (9,4,5,3) use the same eighteen-translate test as for (9,4,5,1). The maximum over 60 lists and 17,837,820 states is \(8993084183/9000000000\). The audit covers 180 raw lists, 2400 sampled states and 90 ordered gain tables. Unpack w3ab.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ab/replay9.py 453
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ab/audit9.py 453
~~~

### Five units, three of them odd, with four even nonunits

For (9,5,0,3) the twelve-translate test with the original residue groups and full pair and triple statistics gives 30 bounds over 22,304,100 states. The maximum is \(271700668333/273000000000\). The audit covers 60 raw lists, 1920 sampled states, 66 ordered gain tables and 1768 primitive pair laws. Unpack w3ac.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ac/replay12.py 503
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ac/audit12.py 503
~~~

### Five units, two of them odd, with four even nonunits

For (9,5,0,2) the twelve-translate test with the original residue groups and full pair and triple statistics gives 40 bounds over 33,715,500 states. The maximum is \(29244282253/29250000000\). The audit covers 60 raw lists, 2560 sampled states, 68 ordered gain tables and 1768 primitive pair laws. Unpack w3ad.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ad/replay12.py 502
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ad/audit12.py 502
~~~

### Five units, just one odd, with four even nonunits

Take (9,5,0,1) and denote the odd unit by A. Use the twelve-translate calculation directly for 23 of the 25 lists. Two lists require the following refinements.

#### A marked odd triple

The unit residues are (1,4,4,4,4) and the nonunit residues are (6,6,6,0). Inspection of the positive excess table shows that no pair involving A has positive excess and the only possible positive triple involving A has primitive magnitudes (4,5,6). Indeed the single odd unit in such a triple can be 5, but (2,5,8) would require an even unit with residue 10. In (4,5,6) the other members have residues 4 and 6. Their oriented coefficients in order starting with A are (5,−4,6) up to a common scalar and a sign on the folded last entry. For fixed A these magnitudes are unique.

First exclude every bonus involving A. Otherwise mark this triple. Retain every possible placement of the mark among cells with the specified residues whose three-cell orbit occurs on the signed primitive grid. For a true marked list an assignment always exists after sorting and folding. Impose the exact histogram of the marked orbit by the uniform grid calculation. Restore the triple bonus only for this assignment, and use the actual three pair values 1500, 285 and 1500 in lexicographic order on the marked positions. Round each correction upwards after multiplying by 3/2.

#### Removing the common power of two from eight entries

The unit residues are again (1,4,4,4,4), and now the nonunit residues are all zero. Write the other eight magnitudes as \(2^k b_i\), with \(k\ge2\) maximal. The b's are distinct, with four units and at least one odd entry. Given \(y=2^kt\pmod1\), their hits are fixed. Write I for the hit of A at y. The conditional probability of a hit of A at the original phase t is
\[
 p=\frac13+(-1/2)^k(I-1/3).
\]
For one doubling the two lifts give complementary half-turns at A because A is odd. Their average hit is \((1-I)/2\), by splitting the circle into thirds. Iteration gives the displayed formula. For all \(k\ge2\) the coefficient lies between −1/8 and 1/4, so it suffices to check the two endpoints on the same reduced list.

For the contribution when A misses use the usual upper score on the hit b's. Common scaling leaves every reduced ratio unchanged. When A hits, use −3000, 1582 and zero according as none, one or more of the b's hit. No mixed pair can exceed 1582 by the table, since A is a unit and the other magnitude is divisible by four. No mixed positive triple has an odd unit with the other two entries divisible by four. These upper scores hold uniformly in k, which is essential for the interpolation. Average the two scores with probabilities \(1-p,p\).

Use six translates on \((A,b_1,\ldots,b_8)\), orienting the units to 1 or 4 modulo six and folding residues 0 and 3. Keep A separate from every other group in the price identities. Compute gains only on the b's. Use pair laws at modulus six with the same cutoff and include the diagonal orbit as a possible law for pairs of residue 1, since A may coincide in magnitude with a b. The centered triple bounds and aggregate progression count use only the b's. Multiply the conditional score sum by three and round upwards.

Enumerate the numbers c and a of odd nonunits and odd units among the b's independently from zero to four, excluding (0,0). For the endpoint k equal to two and counts (0,4) or (3,1) split on whether A coincides with an odd unit. For the pairs between A and the odd units, use either a copies of the distinct-pair envelope or one diagonal plus a−1 copies of that envelope. All other pairs of odd units use the distinct-pair envelope. In the coincidence case one odd unit must have A's cell, zero after normalization.

For the coincidence with counts (3,1) refine to twelve translates. The first two entries now coincide and have residue 1 after a common multiplication by seven if necessary. The three other units have residues 4 or 10. There are three nonunits of residue 3 and one of residue 0 or 6. This gives eight lists. Require the two leading cells to coincide, use their diagonal pair law and compute triples on the last eight entries only. Any interchange of the equal entries is harmless. Use the same uniform conditional bounds, including 1582 for an odd hit with one other hit.

All 82 bounds are at most \(327485994349/327600000000\). The audit checks 50 raw lists, 1600 sample states, 44 ordered gain tables, 1768 pair laws, 108 lift counts and 2120 conditional scores. The marked grid has six orbits. Unpack w3ae.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ae/replay501.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ae/audit12.py 501
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ae/checkextra.py
~~~

### Four units, three odd, and one odd nonunit

For (9,4,1,3) use the same eighteen-translate calculation as for (9,4,5,1). The maximum over 100 lists and 61,746,300 states is \(128680597781/128700000000\). The audit covers 300 raw lists, 4000 sampled states and 162 ordered gain tables. A separate C++ kernel computed the same maximum on all states, checking its integer arrays against the Python calculation on samples of every residue list. It uses the same orbit labels and envelope data. Unpack w3af.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3af/replay9.py 413
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3af/audit9.py 413
~~~

Optional accelerated replay on macOS uses the following commands in that directory.

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3af/cost18.cpp -o w3af/cost18.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3af/fastcheck.py 413
~~~

### Four units, two odd, and five odd nonunits

For (9,4,5,2) use the same eighteen-translate calculation as for (9,4,5,1). The maximum over 72 lists and 26,965,224 states is \(7157569124809/7158060000000\). The audit covers 216 raw lists, 2880 sampled states and 92 ordered gain tables. Unpack w3ag.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ag/replay9.py 452
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ag/audit9.py 452
~~~

### Six units, five of them odd, with three even nonunits

For (9,6,0,5) use the twelve-translate test with original residue groups and full pair and triple statistics. There are 24 checks over 17,886,960 states, with maximum \(544448896109/546000000000\). The audit covers 48 raw lists, 1536 sampled states, 57 ordered gain tables and 1768 primitive pair laws. Unpack w3ah.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ah/replay12.py 605
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ah/audit12.py 605
~~~

### Four units, three odd, and four odd nonunits

For (9,4,4,3) use the same eighteen-translate test as for (9,4,1,3). The maximum over 100 lists and 61,746,300 states is \(1448762876717/1449000000000\). This uses the accelerated integer comparison of all states. On each list it checks the scores, class indices, centered moments and final bound on a sample with the Python version. The separate audit covers 300 raw lists, 4000 sampled states and 162 ordered gain tables. Unpack w3ai.zip on run7n and run on macOS

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ai/cost18.cpp -o w3ai/cost18.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ai/fastcheck.py 443
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ai/audit9.py 443
~~~

The portable alternative to the first two commands is python3 -B w3ai/replay9.py 443.

### Six units, one odd, with three even nonunits

For (9,6,0,1) use the twelve-translate test directly on 22 lists. With unit residues (1,4,4,4,4,4) and nonunit residues (6,6,6), apply the marked odd triple calculation of (9,5,0,1). The only possible odd excess is again (5,−4,6) up to the folded sign. Try all five placements of the second member and all three placements of the last. If instead the nonunit residues are (0,0,0), use the same common-power-of-two argument. This time the reduced eight entries have five units and three nonunits. Enumerate a from zero to five and c from zero to three, excluding the joint zero case. The basic six-translate test allowing a diagonal in the odd unit pair envelope suffices at both endpoints for all 23 choices.

The 70 upper bounds have maximum \(818344426933/819000000000\). The audit covers 48 raw lists, 1536 sample states, 44 ordered gain tables, 1768 pair laws, 108 lift counts and 1510 conditional scores. The marked grid has six orbits. Unpack w3aj.zip on run7n and run

~~~
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3aj/replay601.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3aj/audit12.py 601
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3aj/checkextra.py
~~~

### Twelve translates for (9,8,0,7)

For (9,8,0,7) the twelve-translate bounds on 16 lists and 12,214,800 states have maximum \(2497359/2500000\) at zero-based index 5. The direct comparison checks 32 raw lists, 1024 sampled states, 39 ordered gain tables and 1768 pair laws. Four lists use g, two use f and ten use s. For s and f the accelerated verifier constructs the integer score, labels and centered moments, finds the largest integer residual in each block, and evaluates that row with the rational Python verifier. The common charges are independent of the row. The code checks the 64-bit bounds before the comparison and tests each of these lists on a sample against the Python construction. The g lists use the original integer verifier directly. Unpack w3ak.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ak/cost12.cpp -o w3ak/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ak/fastcheck.py 807
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ak/audit12.py 807
~~~

One can replace the first two commands by python3 -B w3ak/replay12.py 807.

### Twelve translates for (9,7,0,6)

For (9,7,0,6) the twelve-translate bounds on 24 lists and 23,707,320 states have maximum \(272819601259/273000000000\) at zero-based index 7. The direct comparison checks 42 raw lists, 1536 sampled states, 54 ordered gain tables and 1768 pair laws. All lists use s with the same accelerated integer verification as for (9,8,0,7). Unpack w3al.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3al/cost12.cpp -o w3al/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3al/fastcheck.py 706
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3al/audit12.py 706
~~~

One can replace the first two commands by python3 -B w3al/replay12.py 706.

### Twelve translates for (9,8,1,7)

For (9,8,1,7) the twelve-translate bounds on 8 lists and 12,214,800 states have maximum \(68036945423/68250000000\) at zero-based index 5. The direct comparison checks 16 raw lists, 512 sampled states, 28 ordered gain tables and 1768 pair laws. All lists use s with the same accelerated integer verification as for (9,8,0,7). Unpack w3am.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3am/cost12.cpp -o w3am/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3am/fastcheck.py 817
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3am/audit12.py 817
~~~

One can replace the first two commands by python3 -B w3am/replay12.py 817.

### Twelve translates for (9,8,0,6)

For (9,8,0,6) the twelve-translate bounds on 24 lists and 45,622,752 states have maximum \(204670713707/204750000000\) at zero-based index 9. The direct comparison checks 42 raw lists, 1536 sampled states, 54 ordered gain tables and 1768 pair laws. All lists use s and the same accelerated integer verification as (9,8,0,7). Here the unit cells are generated in blocks. Expand the integer rank of a word in mixed radix, with one digit per residue class and radix equal to its number of sorted choices. The comparisons with all other anchors and reflected words act separately on each row, so discarding a row as soon as a smaller word appears preserves the enumeration. Unpack w3an.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3an/cost12.cpp -o w3an/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3an/fastcheck.py 806
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3an/audit12.py 806
~~~

One can replace the first two commands by python3 -B w3an/replay12.py 806.

### Four odd units among six with three even nonunits

For (9,6,0,4), the twelve-translate test works directly on 35 of the 36 lists. At zero-based index 10 the oriented residues are (1,1,1,1,10,10,6,6,0). A positive pair means a pair with table value strictly above 1582 in thousandths. Consider the residue types (1,10), (6,10), (6,6) and (0,6). For each type price a separate case in which it contains no positive pair. Delete every pair excess for that type, retaining all triple gains. The rounding is safe because we subtract the floor of a nonnegative correction from an upper integer.

It remains to treat simultaneous presence in all four types. In each type at least one placement must have cells compatible with some positive ratio. Retain only such states. If a type has h placements, replace the old h-fold envelope by the convex hull of q + (h−1)p. Here q ranges over the exact projected pair histograms for all ratios above threshold compatible with the residues, with either sign, and p ranges over the ordinary pair envelope vertices. Indeed, select one true positive pair before averaging. Its histogram is q and the others contribute an average in the ordinary hull. The choice of a pair may depend on the frequencies, which are fixed for this calculation.

The nonunits of residue 6 form a positive pair, and one of them forms a positive pair with the residue 0 entry. Use absolute frequencies since both residues are self-opposite. With reduced ordered ratios x to y for the first pair and a to b for the second, writing the shared entry first in both, their three magnitudes are proportional to (xa,ya,xb). Divide out the gcd, require distinct entries and a common multiplier giving (6,6,0) modulo twelve, and sort the first two magnitudes. This gives 16 possibilities. Every coordinate in a primitive word is at most 100 because the factors in positive pairs are at most ten. A separate enumeration checks the ratios directly on all primitive triples up to that bound.

For each word take the distribution of its three cells at a uniform phase. The common integer scale preserves uniform measure. Project onto labels invariant under common translation and reflection, the two equal-residue permutations and the individual sign changes. Require the label to occur and add each label indicator with its exact mean, computed on equal subintervals cut at a common multiple of the three grid denominators. The independent check instead partitions at the union of actual breakpoints and compares the entire histogram. It also checks all 216 folded cell triples, which give 72 labels.

All 55 bounds are at most \(181981044639/182000000000\). The direct tests cover 60 raw lists, 2304 sample states, 72 gain tables and 1768 primitive pair laws, in addition to the word checks. Unpack w3ao.zip on run7n and run on macOS

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ao/cost12.cpp -o w3ao/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ao/replayplus.py --fast
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ao/audit12.py 604
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ao/auditn.py
~~~

Omit compilation and the --fast option for the Python version. The special list uses Python in either case.

### Three odd units among six with three even nonunits

For (9,6,0,3), 28 of the 32 lists are handled directly by the twelve-translate test. Use zero-based indices in the order of j12. For the other four use the absence and presence tests of (9,6,0,4). All branches can be checked on successive blocks of unit words with the same prices. A block containing no compatible row contributes no candidate to the maximum.

At index 2, (1,1,1,4,4,4,6,6,0), check absence of each of the positive pair types (4,4), (4,6), (0,4) and (0,6). Given presence of all four, check absence of (6,6) with their four improved envelopes and support tests. Otherwise require all five and use the 16 exact nonunit word histograms of the previous case.

At index 23, (1,1,7,4,4,10,6,6,6), check absence separately for (1,10) and (7,10). By the table each would require the magnitude of the unique residue 10 entry to be ten times that of its odd unit partner. Two such partners would coincide in magnitude, contrary to distinctness. Thus at least one absence test applies.

At indices 11 and 27 the last six entries are (4,10,10,6,6,6), with all other entries odd units. Check absence separately for (4,10) and (4,6). Suppose both positive pairs occur. The unique residue 4 entry is ten times a residue 10 entry in magnitude. In particular its 2-adic valuation is exactly two. With a residue 6 entry, the possible reduced magnitude ratios in that order are 4 to 3, 8 to 3 or 10 to 3. The second entry has valuation one, so only 10 to 3 works. Therefore the three marked magnitudes in order of residues (4,10,6) are proportional to (10,1,3). The signs of the first two agree since multiplying 10 by 10 gives 4 modulo twelve. The last sign is folded.

Require a compatible placement of this triple. In each of its three pair types replace the envelope by the known projected pair law plus the ordinary envelope for the other placements. When only the marked second and third entries hit, the true pair score is 687. Subtract the old pair score minus 687 for these hits, using the floor after scaling by 3/2. Take the smallest correction among compatible placements. The actual marked placement is among them, so this gives an upper bound. The placements used in this pointwise maximum need not be the same at different phases.

All 57 checks give at most \(49137720924277/49140000000000\). The independent comparisons cover 64 raw lists, 2048 sample states, 70 gain tables, 1768 pair laws and all 16 nonunit word laws. Unpack w3ap.zip on run7n and run on macOS

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ap/cost12.cpp -o w3ap/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ap/replayplus.py --fast
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ap/audit12.py 603
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ap/auditn.py
~~~

Omit compilation and the --fast option for the Python version.

### Twelve translates for (9,9,0,6)

For (9,9,0,6) the twelve-translate bounds on 16 lists and 32,926,852 states have maximum \(2319673249807/2320500000000\) at zero-based index 2. The direct comparison checks 28 raw lists, 1024 sampled states, 30 ordered gain tables and 1768 pair laws. The strengthening used on the lists marked m is as follows. Among unit pairs only the reduced ratio 1 to 10 has a positive excess. With signed units oriented to 1 modulo three, the relation in this order must have positive sign. For a directed edge from i to j the residue of j must equal ten times that of i modulo twelve. If i is in cell x, its partner must be in a cell congruent to 10x plus an integer from zero through nine. This follows by writing the phase of i as (x+u)/12 with 0≤u<1. The edge test in the code uses the same condition by sampling the uniform grid of 120 intervals.

On a given row, weight each compatible directed edge by the number of translates on which precisely that pair hits. At any fixed vertex there is at most one true outgoing edge and at most one true incoming edge, since the magnitudes are distinct. The total true weight is at most the sum over vertices of their largest outgoing weights. The analogous incoming sum is also an upper bound. Take the minimum of both sums and the original sum over compatible unordered pairs. Subtract the decrease times 852 from the numerator at denominator 18000, since each removed excess was 568 in the sum before scaling by 3/2. This correction commutes with rounding. Every triple term and every pair term involving a nonunit is unchanged. The separate audit reconstructs the directed weights one translate at a time from raw hit sets and the cell congruence. 
   
Unpack w3aq.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3aq/cost12.cpp -o w3aq/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3aq/fastcheck.py 906
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3aq/audit12.py 906
~~~

One can replace the first two commands by python3 -B w3aq/replay12.py 906.

### Twelve translates for (9,9,0,5)

For (9,9,0,5) the twelve-translate bounds on 15 lists and 35,938,266 states have maximum \(68215211269/68250000000\) at zero-based index 2. The direct comparison checks 30 raw lists, 960 sampled states, 29 ordered gain tables and 1768 pair laws. Seven lists use the directed 1 to 10 pair bound of (9,9,0,6) and the others use s. The fast replay also accelerates the enumeration of unit words. Generate nondecreasing cells within each residue class, with first cell zero, in the order in which the classes occur in the residue list. Test each possible residue-1 anchor and reflection as before, skipping repeated choices with the same anchor cell. To compare two sorted cell lists of equal length within one class, form a base-16 number whose digits in decreasing order of significance are the multiplicities of cells zero through eleven. A larger number corresponds to a lexicographically smaller sorted list. All digits are at most nine and the numbers fit in 48 bits. The verifier compares this enumeration with the original mixed-radix enumeration on five test lists. Ordinary Python replay retains the latter throughout. Unpack w3ar.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ar/cost12.cpp -o w3ar/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ar/fastcheck.py 905
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ar/audit12.py 905
~~~

One can replace the first two commands by python3 -B w3ar/replay12.py 905.

### Twelve translates for (9,9,0,3)

For (9,9,0,3) the twelve-translate bounds on 14 lists and 25,732,992 states have maximum \(11372912613/11375000000\) at zero-based index 8. The direct comparison checks 28 raw lists, 896 sampled states, 25 ordered gain tables and 1768 pair laws. Index 2 uses e, and the remaining lists use the directed pair bound m. The native enumeration is the one for (9,9,0,5).

The lists marked e refine the directed pair estimate and add moment constraints. First take the minimum of the original, incoming and outgoing sums separately by target residue 4 or 10 and then add. Every unit edge has exactly one of these target residues. If a pair allows both directions the two entries have residue 4, so both directions remain in one group.

For pairs also consider the sum of (3I−1)(3I′−1) over the twelve shifts, within a group or across two disjoint groups. Here I and I′ are hit indicators. The groups used are equal-residue classes and the classes of odd and even units. By the pair formula the contribution in expectation from a pair of reduced positive magnitudes p and q is 24χ(pq)/(pq). For a fixed ordered ratio between disjoint groups there are at most as many such pairs as the size of the smaller group, by distinctness. Within a group orient the ratio with p smaller. At most the group size minus one pairs are possible, since the largest magnitude cannot be the smaller partner.

For an upper bound retain positive contributions. For a lower bound sum the magnitudes of the negative contributions and negate the resulting upper bound. Enumerate coprime products from 2 to 150, keeping a ratio only if some common factor modulo twelve and relative sign place it in the required residue groups. Fill the number of available pairs with the largest contributions first, using the preceding capacity for each ratio, and bound any remaining contribution in absolute value by 24/151. This gives both endpoints, including when some of the hypothetical pairings cannot coexist. The within-group sum in the code subtracts 24 per diagonal term and divides by two, since every unit hits on four of the twelve shifts.

Finally restrict the sum of centered triple products separately among odd units and among even units. Apply the progression count to the signed, ordered frequencies of each part. With n entries this allows at most floor((n−1)²/4) progressions. Use the earlier .616 and .180 bounds for an odd part, and .715 and .310 for a general part. When the even residues are all 10, division by two gives odd units and preserves the mean, so the odd bounds apply there too. The general lower bound −1.5 per triple suffices.

For an independent check of the extra pair bounds, auditenergy.py generates the whole list of capacities by testing products against each position pair and then sorting the resulting multiset. It also compares the extra pair and triple columns with direct products at 100 sample states. Run it from the same directory as the other tests.

Unpack w3as.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3as/cost12.cpp -o w3as/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3as/fastcheck.py 903
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3as/audit12.py 903
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3as/auditenergy.py 903
~~~

One can replace the first two commands by python3 -B w3as/replay12.py 903.

### Twelve translates for (9,9,0,4)

For (9,9,0,4) the twelve-translate bounds on 18 lists and 48,625,731 states have maximum \(6820296827/6825000000\) at zero-based index 15. The direct comparison checks 30 raw lists, 1152 sampled states, 29 ordered gain tables and 1768 pair laws. Indices 0 and 14 use e. All other lists use the directed bound m. The additional energy and directed pair bounds are those for (9,9,0,3), and the native enumeration is that for (9,9,0,5). Unpack w3at.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3at/cost12.cpp -o w3at/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3at/fastcheck.py 904
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3at/audit12.py 904
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3at/auditenergy.py 904
~~~

One can replace the first two commands by python3 -B w3at/replay12.py 904.

### Twelve translates for (9,7,0,5)

For (9,7,0,5) the twelve-translate bounds on 27 lists and 47,967,192 states have maximum \(36385343867/36400000000\) at zero-based index 13. The direct comparison checks 54 raw lists, 1728 sampled states, 68 ordered gain tables and 1768 pair laws. All lists use the directed 1 to 10 unit pair bound m from (9,9,0,6). The code uses the native enumeration of (9,9,0,5). For the directed edges the hit count includes all nine entries. Only pairs of units enter the graph. Unpack w3au.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3au/cost12.cpp -o w3au/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3au/fastcheck.py 705
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3au/audit12.py 705
~~~

One can replace the first two commands by python3 -B w3au/replay12.py 705.

### Twelve translates for (9,7,1,6)

For (9,7,1,6) the twelve-translate bounds on 16 lists and 43,767,360 states have maximum \(51156803921/51187500000\) at zero-based index 7. The direct comparison checks 28 raw lists, 1024 sampled states, 60 ordered gain tables and 1768 pair laws. All lists use the directed 1 to 10 unit pair bound m from (9,9,0,6). The code uses the native enumeration of (9,9,0,5). For the directed edges the hit count includes all nine entries. Only pairs of units enter the graph. Unpack w3av.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3av/cost12.cpp -o w3av/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3av/fastcheck.py 716
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3av/audit12.py 716
~~~

One can replace the first two commands by python3 -B w3av/replay12.py 716.

### Twelve translates for (9,7,2,6)

For (9,7,2,6) the twelve-translate bounds on 8 lists and 23,707,320 states have maximum \(562968817519/563062500000\) at zero-based index 5. The direct comparison checks 14 raw lists, 512 sampled states, 33 ordered gain tables and 1768 pair laws. The native enumeration is as in (9,9,0,5). e occurs at 7. m occurs at 0, 1, 2, 3, 4, 5, 6. Use the directed edge estimate for m, and its refinement with extra moment bounds from (9,9,0,3) for e. Apply every extra pair and triple estimate only to units. The parity groups consist of the odd units and the even units. Other entries still count toward the number of hits and all original score and moment terms remain in the test. Unpack w3aw.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3aw/cost12.cpp -o w3aw/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3aw/fastcheck.py 726
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3aw/audit12.py 726
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3aw/auditenergy.py 726
~~~

One can replace the first two commands by python3 -B w3aw/replay12.py 726.

### Twelve translates for (9,8,0,5)

For (9,8,0,5) the twelve-translate bounds on 24 lists and 63,882,000 states have maximum \(8528048183/8531250000\) at zero-based index 1. The direct comparison checks 48 raw lists, 1536 sampled states, 57 ordered gain tables and 1768 pair laws. All lists use the directed 1 to 10 unit pair bound m from (9,9,0,6). The code uses the native enumeration of (9,9,0,5). For the directed edges the hit count includes all nine entries. Only pairs of units enter the graph. Unpack w3ax.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ax/cost12.cpp -o w3ax/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ax/fastcheck.py 805
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ax/audit12.py 805
~~~

One can replace the first two commands by python3 -B w3ax/replay12.py 805.

### Twelve translates for (9,5,4,4)

For (9,5,4,4) the twelve-translate bounds on 6 lists and 16,212,105 states have maximum \(9006684149641/9009000000000\) at zero-based index 2. The direct comparison checks 10 raw lists, 384 sampled states, 33 ordered gain tables and 1768 pair laws. Index 0 uses m. All other lists use x. Native enumeration and the directed unit graph are as for (9,9,0,5). 

The x lists use one further bound in addition to the unit graph. Consider an odd nonunit n together with odd units, or a nonunit of residue 6 together with units of residue 10. In the former case the frequencies are odd. In the latter all have exactly one factor of two. In either case a reduced pair ratio is odd on both sides. The only positive mixed pair excesses in the table with this property come from ratios 1 to 9 and 3 to 5. In the first case the nonunit is nine times a unit and has 3-adic valuation two. In the second case the nonunit is three times a number prime to three and has valuation one. They cannot both occur for this n. Within each case n determines the partner uniquely in magnitude. Thus among the indicated partners use the largest single compatible pair gain summed over the twelve shifts, in place of the sum of all such gains.

For an integer sum S in thousandths, the numerator Y after upward rounding is ceil(3S/2), hence S is floor(2Y/3), also for negative S. Recover this sum after the integer correction for the unit graph, apply the mixed-pair estimate to the sum, then round upwards again. The audit separately buckets actual two-hit translates by both indices and takes the column maxima for these mixed terms.

Unpack w3ay.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ay/cost12.cpp -o w3ay/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ay/fastcheck.py 544
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ay/audit12.py 544
~~~

One can replace the first two commands by python3 -B w3ay/replay12.py 544.

### Twelve translates for (9,6,1,5)

For (9,6,1,5) the twelve-translate bounds on 18 lists and 45,995,040 states have maximum \(204566710633/204750000000\) at zero-based index 12. The direct comparison checks 36 raw lists, 1152 sampled states, 77 ordered gain tables and 1768 pair laws. The native enumeration is as in (9,9,0,5). All lists use x. Use the directed unit graph and mixed partner bound x of (9,5,4,4). Unpack w3az.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3az/cost12.cpp -o w3az/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3az/fastcheck.py 615
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3az/audit12.py 615
~~~

One can replace the first two commands by python3 -B w3az/replay12.py 615.

### Twelve translates for (9,8,0,3)

For (9,8,0,3) the twelve-translate bounds on 24 lists and 63,882,000 states have maximum \(2046580703989/2047500000000\) at zero-based index 19. The direct comparison checks 48 raw lists, 1536 sampled states, 51 ordered gain tables and 1768 pair laws. The native enumeration is as in (9,9,0,5). x occurs at 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 20, 21, 22, 23. y occurs at 17. Use the directed unit graph and mixed partner bound x of (9,5,4,4). For y combine this mixed estimate with the separate unit graphs by target residue and the extra moment bounds e from (9,7,2,6). Only the units enter these graphs and extra moments. All entries contribute to the hit counts. Unpack w3ba.zip on run7n. On macOS the commands are

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ba/cost12.cpp -o w3ba/cost12.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ba/fastcheck.py 803
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ba/audit12.py 803
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3ba/auditenergy.py 803
~~~

One can replace the first two commands by python3 -B w3ba/replay12.py 803.

### Four units, one odd, and one odd nonunit

For (9,4,1,1) the maximum on the 100 lists and 61,746,300 states is \(6397703981/6398437500\) at zero-based index 98. The ordinary audit covers 300 raw lists, 4000 sampled states and 122 ordered gain tables. A separate implementation checks the 24 ordered tables in the refinement below by partitioning at exact breakpoints, then tests the total correction on 1152 sampled states.

Use the eighteen-translate test from (9,4,1,3). For zero-based lists 39, 49, 59, 64, 68, 69, 79 and 89 we make the following additional estimate. It concerns only positive pair excesses above 1582 and positive triple scores in thousandths, on subsets with exactly one nonunit whose signed residue is 3 or 12 modulo 18. Keep all other terms of the test.

Fix this signed nonunit \(n=3k\). Then \(3\nmid k\). In any actual positive reduced tuple \(F\) contributing here, the common factor is prime to 3 since the other entries are units. Thus \(F\) has exactly one multiple of 3, and its coefficient belongs to the nonunit. Once \(n\) and \(F\) are specified, all partner magnitudes are determined. Since the original frequencies are distinct in magnitude, there is at most one actual subset for each such tuple at this nonunit.

At the base point \(t\) fix jointly the residue of \(k\) and \(b=\lfloor18kt\rfloor\bmod18\). Reducing \(b\) modulo 6 gives the known nonunit cell \(\lfloor6nt\rfloor\bmod6\). For each candidate subset put the nonunit first. Enumerate the permutations and relative signs \(p\) of the reduced tuple with \(p_0>0\), and signed common factor residues \(g\) with \(gp\equiv V_G\pmod{18}\). The implied residue of \(k\) is \(gp_0/3\bmod18\), where the division is on the integer coefficient before reduction. For the phase of the common factor, enumerate the cells of the signed slopes \((p,p_0/3)\) at resolutions \((6,18,\ldots,18,18)\). The last cell is \(b\). Equal subintervals with denominator the least common multiple of the absolute slopes times their respective resolutions suffice, since every breakpoint lies on this mesh. Endpoints have measure zero.

For a fixed joint choice, multiply the gain by the number of translates with exactly that subset of hits. Take the largest such product over compatible subsets for each \(F\), using zero for an empty maximum. Sum over tuples and then maximize over the joint choices. This is an upper bound because the true choice works simultaneously for all the actual gains and each tuple has at most one subset. The independent per-subset envelope is also an upper bound, so keep the smaller of the two at this nonunit. Different nonunits account for disjoint gains. This reasoning also applies after choosing a translated or reflected representative for the base point and sorting equal-residue entries, since the true joint choice at that representative is included. Entries of residue 0 or 9 do not occur in the refined subsets.

Unpack w3bb.zip on run7n. On macOS run

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bb/cost18.cpp -o w3bb/cost18.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bb/fastcheck.py 411
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bb/audit9.py 411
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bb/auditlink.py
~~~

The slower Python alternative to the first two commands is python3 -B w3bb/replay9.py 411.

### Degree nine with four units, one odd unit and four odd nonunits

On profile \((9,4,4,1)\), the largest certified upper bound among 100 residue lists and 61,746,300 states is \(255911215459/255937500000\) at zero-based index 86. The weights are the unchanged run7n `cfix`. The ordinary audit checks the 300 raw lists, 4000 sample states and 122 ordered gain tables. The same audit independently enumerates the anchored unit cells and all nonunit cells before applying the symmetries to check the ten unit and ten nonunit state sets. The additional scalar audit checks 24 ordered tables of joint phase constraints and the resulting corrections on 720 states.

#### Reduction to the state space

Orient each frequency by a sign so its residue modulo 18 lies in \(\{1,7,13\}\) for odd units, \(\{4,10,16\}\) for even units, \(\{3,9\}\) for odd nonunits, and \(\{12,0\}\) for the even nonunit. Here unit means prime to three. Multiplying the whole list by one of \(1,7,13\) makes the unique odd unit have residue 1 and preserves the expectation and the nonunit residues. Within the remaining three groups, enumerate residue multisets. This gives \(10\cdot5\cdot2=100\) lists.

Use the eighteen-translate test of W3s. For signed frequency \(n_i\), write \(d_i=18\) on units and \(d_i=6\) otherwise, \(w_i=n_id_i/18\bmod d_i\), and \(x_i=\lfloor d_in_it\rfloor\bmod d_i\). Take the 18 translates by \(1/18\), adding \(w\) to the cells each time. A hit is in the middle third. Translate to \(x_0=0\) and take the lesser unit word after common reflection and reanchoring, sorting within residue groups. The nonunit cells range independently in sorted order within each residue, with indices folded under reflection at residues 0 and 9 since the frequency sign is free there. These operations preserve the hit sums and the priced statistics. Cell boundaries have measure zero.

Sum the scores 3000, −3000 and 1582 for zero, one and two hits respectively, with zero base score otherwise. For whole hit sets of size two or three, add an upper bound on any positive excess from the fixed table. Enumerate positive excess rows, all permutations, relative signs and common multipliers modulo 18 giving the required residues. Require the observed cells to occur simultaneously along the signed primitive phase curve. The uniform mesh of denominator the least common multiple of the absolute primitive slopes times their respective resolutions contains every breakpoint. The actual multiplier phase witnesses feasibility. The ordinary estimate takes the largest compatible excess separately for each subset, multiplied by its number of occurrences.

#### Joint estimate

On zero-based lists 37, 39, 49, 59 and 67, refine this estimate for subsets having a single nonunit of residue 3 or 12 and only unit partners. Keep all other terms unchanged. Fix such a signed nonunit \(n=3k\). For any contributing primitive tuple \(F\), the common multiplier is prime to three because the partners are units. Thus \(F\) has exactly one coefficient divisible by three, which belongs to \(n\). Given \(F\) and \(n\), every partner magnitude is determined. Distinctness in magnitude implies that at most one subset at \(n\) contributes for this \(F\).

Hold fixed the joint choice \((k\bmod18,b)\) where \(b=\lfloor18kt\rfloor\bmod18\). The observed nonunit cell is \(b\bmod6\). Place the nonunit first and take its primitive coefficient \(p_0\) positive by absorbing a sign into the common multiplier. For each permutation and relative sign choice \(p\) and multiplier residue \(g\) realizing the prescribed residues, the predicted first component is \(g(p_0/3)\bmod18\). Include the additional slope \(p_0/3\) at resolution 18 in the primitive phase mesh to read off \(b\).

For this choice and each \(F\), take the largest compatible excess times occurrence count over subsets, allowing zero. Sum over \(F\), then maximize over joint choices. The true choice witnesses all actual contributions simultaneously, including after selecting the representative state. Take the smaller of this bound and the ordinary one at each fixed nonunit. Different nonunits concern disjoint subsets.

#### Integer verification

Apply the pair CRT envelopes and centered triple intervals of the main draft. Each of the 36 pairs is projected onto its two-coordinate translation, reflection and residue class, with common prices for pairs of the same residue type. For each triple except those with exactly one unit, sum the product of the centered indicators \(3\mathbf{1}_{\mathrm{hit}}-1\) over the translates and divide by three. Hence the interval for the mean acquires a factor six. When all entries are units or all are in residues \(3,12\), use upper bound .715 if a progression is possible modulo 18, and .310 otherwise. On all-odd triples in those layers use .616 and .180 respectively. Dividing the latter layer by three preserves any actual progression. Other triples use 1.2. The lower bound for odd triples is −.280 in a common lowest layer and −.500 otherwise. For other triples use −.600 if a signed sum of zero is excluded by the residues, and −1.5 in general. Sum these intervals within residue types. In the sum over the four unit triples there are at most two progressions since either inner element of four sorted distinct signed units can be the midpoint of at most one pair.

For each \(r=2,3\) and \(D=d/r\), take a price on classes of the coarser grid under translations by \(w\), common reflection, permutations within the original residue groups, and folds for 0 and 9. Use the sum of prices at
\[
\left\lfloor ((x+jw)\bmod d)/r\right\rfloor,\qquad 0\le j<r,
\]
minus \(r\) times the price at \(x\bmod D\). This has zero mean by uniformity of translated and dilated phases. A fine translation cycles the first terms up to coarse translation. Common reflection reverses their order up to coarse translation and reflection.

Prices are integers in units of \(10^{-7}\). From the score divided by 18000 subtract the priced statistics. Take the maximum over all states, then add the separate maxima of the prices over the pair envelopes and moment intervals. The verifier bounds integer ranges and evaluates the resulting rational number exactly. The accelerated comparison checks its sampled state data and bounds against Python for every list.

#### Private replay

Extract `w3be.zip` on run7n and run from that directory on macOS.

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3be/cost18.cpp -o w3be/cost18.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3be/fastcheck.py 441
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3be/audit9.py 441
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3be/auditlink.py
~~~

For portable replay replace the first two commands by `python3 -B w3be/replay9.py 441`.

### Six units, five odd units and two odd nonunits

For (9,6,2,5) use the twelve translates and unchanged weight table of the main draft on [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). We need the mean of the signed weight to be at most one. Use x from (9,5,4,4) on lists 0 through 6, 8 and 10. Use the separate unit graphs, the extra unit moment inequalities of (9,7,2,6) and the joint estimate below on lists 7, 9 and 11. All indices are zero-based. Scores are in thousandths before the final rescaling.

As in (9,4,1,1), consider entire hit sets of size two or three containing exactly one nonunit. Fix that signed nonunit n = 3k. A primitive tuple F contributing positive excess has exactly one coefficient divisible by three, since the common factor is prime to three. Fixing F and n therefore determines all partner magnitudes, giving at most one actual subset by distinctness.

Keep the same choice of k modulo 12 and b = floor(36kt) modulo 36 across these gains at n. The nonunit cell is b modulo 12. Order the nonunit first and take signed primitive coefficients p with the first coefficient positive by absorbing a sign in the common multiplier. For every compatible multiplier residue g, the implied residue of k is g times the first coefficient divided by three, with the division before reduction. Append that coefficient divided by three at resolution 36 to the primitive slopes at resolution 12. The mesh whose denominator is the least common multiple of the absolute slopes times their respective resolutions captures every possible cell combination away from null endpoints.

For each joint choice take the maximum excess times occurrence count among compatible subsets for each F, allowing zero. Sum over F and maximize over the common choices. The actual choice witnesses all true gains. Take the smaller of this bound and the independent subset bound at each nonunit. The subsets for different nonunits are disjoint. Translation, common reflection and sorting preserve feasibility of the true choice. When folding a cell of residue 0 or 6 use the corresponding sign for the nonunit. The calculation rounds the integer score times three halves upwards and divides by 18000. Taking two thirds of that rounded integer and rounding down recovers the original score, even for negative scores.

#### Last list

The residues are (1,1,1,7,7,10,3,3,6). The only positive pair excess between units is for (1,10). Its even member must be the sole even unit. Distinctness gives at most one predecessor. With both units oriented to 1 modulo three, their signed ratio is positive. The predecessor can have residue 1 or 7 since both give 10 after multiplication by 10 modulo 12.

If there is no such pair, delete the unit pair excesses and omit the tuple (1,3,10) from the joint mixed estimate. Its occurrence there would force precisely such a pair. All gains involving only nonunits are retained.

Otherwise fix the predecessor residue r to 1 or 7 in separate tests. In each representative state require some unit of that residue to have cell x with (y − 10x) modulo 12 less than 10, where y is the even unit cell. Indeed the ten equal subdivisions of cell x give precisely these ten possibilities. Keep only the largest occurrence count times 568 among such unit pairs. In the group of pairs of type (r,10) use one exact distribution obtained by projecting the 120 equally likely pairs of cells (floor(j/10), j modulo 12) for 0 ≤ j < 120. The other pairs of that type retain the usual envelope. This works without naming a predecessor index because all pairs in the group share prices. Sorting preserves the sum and the projected labels are invariant under translation and common reflection.

#### Verification

The 14 checks on 12 lists cover 58,953,960 states counting the last list separately in each branch. The largest bound is 519470879963083/519626250000000 on list 7. The direct audit covers 24 raw lists, 768 sample states, 66 gain tables and 1768 pair comparisons. It also checks 7120 branch states, including the two exact pair law replacements. The total on the final program line counts only the 11 unsplit lists. The three branch sizes appear immediately above it.

Unpack w3bc.zip on run7n and run on macOS with assertions enabled.

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bc/cost12.cpp -o w3bc/cost12.dylib
nice -n 10 python3 -B w3bc/fastcheck.py 625
nice -n 10 python3 -B w3bc/audit12.py 625
nice -n 10 python3 -B w3bc/auditenergy.py 625
nice -n 10 python3 -B w3bc/auditbranch.py
~~~

For portable replay use python3 -B w3bc/replay12.py 625 in place of compilation and fastcheck.

## Four units, two odd, and one odd nonunit

This private external verification concerns only the degree-nine profile \((4,1,2)\). It keeps the fixed weights in `cfix`. The analytic assumptions on pair CRT envelopes and centered triple intervals are those of the main draft.

### Ordinary estimate

Orient the frequencies so that units are 1 modulo three and the nonunits have residues 3, 9, 12 or 0 modulo 18. Multiplication of all frequencies by 7 or 13 preserves the mean, fixes the possible nonunit residues and allows a least sorted unit list with first entry 1. Odd units come first. Let \(d_i\) be 18 for units and 6 for nonunits. For signed frequencies \(f_i\) the cells are \(x_i=\lfloor d_i f_i t\rfloor\bmod d_i\), and the shifts per eighteenth are \(w_i=d_i f_i/18\) modulo \(d_i\). The hit condition is that the shifted cell lies in the middle third. Discard endpoints of measure zero. Sort within equal residues, take a least unit word up to translation and simultaneous reflection with first cell zero, and allow independent reflections at residues 0 and 9. These preserve the statistics summed over a full translation orbit.

Over the 18 translates score 3000 for no hits, −3000 for one, 1582 for two and zero otherwise. For pairs or triples add the largest possible positive excess above this baseline, multiplied by the number of times that subset alone is hit. For each reduced tuple of magnitudes in the table, test permutations, relative signs, common factor residues modulo 18 and simultaneous occurrence of its cells on the signed phase curve. A uniform mesh of denominator \(\operatorname{lcm}_i(d_i |p_i|)\) contains every breakpoint for signed coefficients \(p_i\). The actual common factor times the phase witnesses each actual gain.

Use both dilation identities of the eighteen-translate test. For \(r=2,3\) and \(D_i=d_i/r\) the sum of prices on the coarse classes of \(\lfloor((x+jw)\bmod d)/r\rfloor\), \(0\le j<r\), minus \(r\) times the price on the class of \(x\bmod D\) has mean zero by uniformity of translated and dilated phase. Take classes under the same symmetries. Use all 36 pair positions with the pair CRT envelopes summed by residue group, and the centered triple intervals by residue type except for triples with one unit. Each triple statistic is the sum over the translates of the products of the centered indicators \(3\mathbf1_{\rm hit}-1\), divided by three. Thus the interval for its expectation scales by six. At most two of the four unit triples are progressions. The replay subtracts all priced statistics from the score divided by 18000, maximizes over retained states, and adds the maximal expected price on each envelope or interval. Prices are integers scaled by \(10^{-7}\). The last comparison uses rational arithmetic.

### Joint gains on one nonunit

Apply this refinement at zero-based indices 34, 38, 39, 79, 89, 109 and 119. Fix a signed nonunit \(n=3k\) of residue 3 or 12 modulo 18. Consider positive excesses on subsets comprising this entry and one or two units. The reduced tuple \(F\) then has just one multiple of three, since the common factor is prime to three. This determines which coefficient belongs to \(n\). Once \(F\) and \(n\) are fixed, every partner magnitude is determined. Distinct magnitudes ensure at most one such subset.

Keep one common choice of \(k\bmod18\) and \(b=\lfloor18kt\rfloor\bmod18\). Here \(b\bmod6\) is the observed cell of \(n\). Put the nonunit first in each subset. For each signed coefficient tuple \(p\) with \(p_0>0\) and compatible signed common factor residue \(g\), the implied residue of \(k\) is \(g(p_0/3)\bmod18\). Add the slope \(p_0/3\) at resolution 18 to the phase curve test to check the cell \(b\). For each joint choice take the greatest gain times hit count over compatible subsets for each \(F\), counting zero if empty. Sum over \(F\) and maximize over the joint choices. The actual choice works simultaneously for all actual gains. Keep the smaller of this upper bound and the independent sum at the nonunit. Different nonunits affect disjoint terms.

### Unit pairs and the two case divisions

The only positive excess for a pair of units is 568 at ratio ten. Orient the edge \(i\to j\) by \(f_j=10f_i\). The relative sign is forced since both signed frequencies are 1 modulo three. Hence \((x_j-10x_i)\bmod18<10\) is necessary. Give each allowed edge weight equal to its count of sole pair hits and each forbidden edge weight zero. Each actual vertex has at most one predecessor and one successor, and cycles are impossible.

At 34 the unit residues are \((1,1,10,10)\). Write \(a,b,c,d,e,f\) for the edge weights in order \(02,03,12,13,23,32\) with zero-based indices. Replace the independent unit excess divided by 568, namely \(a+b+c+d+\max(e,f)\), by
\[
 \max\{a+d,b+c,\max(a,c)+e,\max(b,d)+f\}.
\]
The first two terms cover disjoint assignments. The last two allow a chain through one of the even units. Since weights are nonnegative, this also covers a single edge or no edges.

At 39 and 109 split according to whether there exists an actual ratio-ten edge from a unit of residue 1 to a unit of residue 10. On absence drop the corresponding pair gains. On presence select one actual edge. Its pair label law \(q\) follows by integrating the slopes \((1,10)\) over 180 equal subintervals. For a group of \(m\) positions replace the usual aggregate pair envelope \(mP\) by \(q+(m-1)P\) for each original extreme law \(P\). This suffices for any linear price by convexity. The selected pair can be fixed before integration since sorting within a residue class preserves the sum of pair prices.

The target of the selected edge is ten times an odd integer, so its two-adic valuation is one. In the joint gain test at each nonunit, the possible positive pair ratios with this target are reduced further. The only candidates have nonunit coefficient 3 and unit coefficient in \(\{4,5,8,10\}\), since coefficient 9 cannot yield nonunit residue 3 or 12. For residue 3 the common factor is odd and only coefficient 10 works. For residue 12 the factor is even and only coefficient 5 works. The verifier discards incompatible pair excesses in the joint bound and leaves the triple candidates unchanged.

At 39 the unit list is again \((1,1,10,10)\), with four positions in the selected pair group. Try every compatible choice of source and target. Once \(i\to j\) is selected, the only further edge can go to the other even unit from either the other odd unit or \(j\). Add the larger of these two weights to the selected weight. Combine this unit estimate with the joint estimate restricted at \(j\), then maximize over compatible choices, discarding a state if none exist. In the code an incompatible choice gives a score at most \(54000-568000\), whereas a compatible choice has score at least \(-54000\). The threshold \(-100000\) separates them.

At 109 the unit list is \((1,7,10,16)\). There is just one pair of residues 1 and 10. Presence requires the edge \(0\to2\), so keep only compatible unit states and apply the valuation restriction at vertex 2. In both cases leave the potential edge from 7 to 16 unchanged.

### Replay

Unpack `w3bd.zip` over the run7n base. On macOS use

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bd/cost18.cpp -o w3bd/cost18.dylib
nice -n 10 python3 -B w3bd/fastcheck.py 412
nice -n 10 python3 -B w3bd/audit9.py 412
nice -n 10 python3 -B w3bd/auditlink.py
~~~

A slower Python alternative to compilation and `fastcheck.py` is `nice -n 10 python3 -B w3bd/replay9.py 412`.

### Results

The accelerated verifier checked 120 residue lists and 93,341,160 states before the two case divisions. With both divisions included it checked 122 bounds and 95,185,800 states, with maximum \(818925450983/819000000000\) at zero-based index 97. It compared the integer arrays and maximal priced residual against Python on samples from every case. The ordinary audit covered 360 raw lists, 4800 sampled states and 160 ordered gain tables. The scalar audit checked 36 joint-support tables using breakpoint partitions and 1008 examples of the joint correction. It also verified the two marked pair laws and compared 1631 further sampled inputs with direct enumeration of admissible unit edges and valuation restrictions, including 21 discarded states in the presence case at index 39.

### Degree nine with four units, 3 odd units and 2 odd nonunits

For (9,4,2,3) use the eighteen translates and the same pair, triple and stationarity prices as in (9,4,4,1), retaining the original table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). The claim is the upper bound one on the mean score in this profile. Apply the joint bound at every list, for each nonunit of residue 3 or 12. In particular, keeping the common residue and phase cell of the nonunit divided by three across its positive mixed corrections is valid independently of the number of odd units. Once the nonunit and primitive tuple are fixed, the partner magnitudes are still uniquely determined.

To enumerate the lists, orient and sort the odd and even units separately. Retain the lexicographically first unit list under multiplication by 1, 7 or 13 modulo 18. At least one odd unit exists, and some such multiplication puts it in residue 1, so the first entry of a retained list is 1. All residue-1 anchors must now be considered. For every such anchor and either common sign, translate its cell to zero and sort within the residue groups. Retain the least unit word among these possibilities. The nonunit words are enumerated independently, sorting within residue groups and folding at 0 and 9 as in (9,4,4,1). This includes a representative of every state. The joint corrections use the signed frequencies of that representative.

All 120 lists passed exact verification over 102,910,500 states. The largest upper bound is 691510915477/691600000000 at zero-based index 91. The ordinary audit checks 360 raw lists, 4800 sampled states and 189 ordered gain tables. It independently enumerates both parts of the state space before taking the Cartesian products. The joint audit checks 38 ordered tables and 5760 sampled states. In the accelerated replay the mixed contributions are grouped by nonunit, then by primitive tuple and the common residue and cell. Every list includes a comparison against the Python calculation on a sample.

Unpack w3bg.zip on run7n. On macOS run

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bg/cost18.cpp -o w3bg/cost18.dylib
nice -n 10 python3 -B w3bg/fastcheck.py 423
nice -n 10 python3 -B w3bg/audit9.py 423
nice -n 10 python3 -B w3bg/auditlink.py
~~~

The portable alternative to compilation and fastcheck is python3 -B w3bg/replay9.py 423. Keep assertions enabled.

### Degree nine with four units, 3 odd units and 3 odd nonunits

For (9,4,3,3) use the eighteen translates and the same pair, triple and stationarity prices as in (9,4,4,1), retaining the original table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). The claim is the upper bound one on the mean score in this profile. Apply the joint bound at every list, for each nonunit of residue 3 or 12. In particular, keeping the common residue and phase cell of the nonunit divided by three across its positive mixed corrections is valid independently of the number of odd units. Once the nonunit and primitive tuple are fixed, the partner magnitudes are still uniquely determined.

To enumerate the lists, orient and sort the odd and even units separately. Retain the lexicographically first unit list under multiplication by 1, 7 or 13 modulo 18. At least one odd unit exists, and some such multiplication puts it in residue 1, so the first entry of a retained list is 1. All residue-1 anchors must now be considered. For every such anchor and either common sign, translate its cell to zero and sort within the residue groups. Retain the least unit word among these possibilities. The nonunit words are enumerated independently, sorting within residue groups and folding at 0 and 9 as in (9,4,4,1). This includes a representative of every state. The joint corrections use the signed frequencies of that representative.

All 120 lists passed exact verification over 102,910,500 states. The largest upper bound is 1944688980277/1945125000000 at zero-based index 77. The ordinary audit checks 360 raw lists, 4800 sampled states and 189 ordered gain tables. It independently enumerates both parts of the state space before taking the Cartesian products. The joint audit checks 38 ordered tables and 5760 sampled states. In the accelerated replay the mixed contributions are grouped by nonunit, then by primitive tuple and the common residue and cell. Every list includes a comparison against the Python calculation on a sample.

Unpack w3bk.zip on run7n. On macOS run

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bk/cost18.cpp -o w3bk/cost18.dylib
nice -n 10 python3 -B w3bk/fastcheck.py 433
nice -n 10 python3 -B w3bk/audit9.py 433
nice -n 10 python3 -B w3bk/auditlink.py
~~~

The portable alternative to compilation and fastcheck is python3 -B w3bk/replay9.py 433. Keep assertions enabled.

### Degree nine with four units, one odd unit and two odd nonunits

For \((9,4,2,1)\), the largest upper bound is \(31497043373/31500000000\) at zero-based residue list 84. This computation uses the unchanged run7n `cfix`. It covers 120 lists and 102,910,500 states. Its analytic inputs are the pair CRT envelopes and centered triple bounds in the main draft.

#### Residue and cell counts

A unit is a frequency prime to three. Choose signs so that the odd unit has residue in \(\{1,7,13\}\) modulo 18 and the three even units have residues in \(\{4,10,16\}\). Orient the two odd nonunits into \(\{3,9\}\) and the three even nonunits into \(\{12,0\}\). The signs preserve hits in the middle third almost everywhere. A common multiplier in \(\{1,7,13\}\) makes the odd unit have residue 1, fixes the nonunit residues, and preserves the mean by uniformity. Sorting within each of the four groups leaves \(10\cdot3\cdot4=120\) residue lists.

Let \(n_i\) be the signed frequencies. Use \(d_i=18\) cells for units and \(d_i=6\) for nonunits, and put
\[
 x_i=\lfloor d_i n_i t\rfloor\bmod d_i,
 \qquad w_i=n_i d_i/18\bmod d_i .
\]
The 18 translates are \(x+jw\) modulo \(d\) for \(0\le j<18\). Use translation to set the first cell to zero. Sort cells within each residue, folding the cells for 0 and 9 by taking the lesser of \(x_i\) and \(5-x_i\) since the opposite sign has the same residue. Keep the lexicographically smaller sorted unit word between the original and its reanchored reflection \(w-1-x\). Enumerate sorted nonunit cells independently. This includes a representative of every full state. Boundaries have measure zero.

#### Scoring

Sum 3000 for each translate with no hit, −3000 for one and 1582 for two. Use zero for larger hit sets. For each subset occurring as the whole hit set and having size two or three, bound the positive excess over this base score using `cfix`. Try every positive excess row, permutation and relative sign, and each common multiplier residue modulo 18 giving the prescribed residues. Require the observed cells on the subset to occur simultaneously on the signed primitive phase curve. The least common multiple of the absolute primitive coefficients times their respective resolutions gives a mesh containing every breakpoint. The phase of the true common multiplier witnesses compatibility. Multiply the largest compatible excess by the occurrence count of that subset, allowing zero.

Of the 120 lists, 61 use the joint estimate of W3bb. They are specified by `LINK` in `replay9.py`. Consider only subsets consisting of one nonunit \(n=3k\) of residue 3 or 12 and unit partners. Every primitive row \(F\) contributing here has exactly one coefficient divisible by three because a unit partner forces the common multiplier to be prime to three. With \(n\) fixed, \(F\) determines the multiplier in absolute value and therefore each partner magnitude. Distinct magnitudes allow at most one such subset per row at \(n\).

For each fixed \(n\), require a common choice of \(k\bmod18\) and \(b=\lfloor18kt\rfloor\bmod18\). Its cell is \(b\bmod6\). With the nonunit first, write its primitive coefficient as \(p_0>0\) by absorbing the overall sign into the common multiplier. If that multiplier has residue \(g\), the implied residue of \(k\) is \(g(p_0/3)\bmod18\). Append the slope \(p_0/3\) at resolution 18 to the mesh to read off \(b\). For each joint choice, take the largest compatible excess times occurrence count over candidate subsets for each \(F\), allowing zero. Sum over \(F\) and then maximize over the choice. The true choice works for every actual contribution at once, even after choosing the representative. Keep the smaller of this estimate and the independent estimate for this nonunit. Distinct nonunits affect disjoint terms.

#### Five checks at index 79

The exceptional residue list is \((1,10,10,10,3,9,12,12,12)\). Let \(u\) be the signed unit of residue 1 and \(n\) the signed nonunit of residue 3. The only possible positive excess involving both in a pair is the signed pattern \((5,-3)\) on \((u,n)\). For a triple involving these two and another unit, the only positive pattern on \((u,n,v)\) is \((1,3,10)\). This follows from the fixed table by trying all permutations, relative signs and common multiplier residues. The audit checks the possibilities directly.

The first two branches are \(5n=-3u\) and \(n=3u\). In each case keep only the indicated pattern in the joint bound at \(n\) for subsets containing \(u\). In the second case the pair score for \(u,n\) is exactly 687, so subtract 895 per sole pair occurrence after deleting its possible positive excess. For both branches use the exact two-cell law in the unique pair group \((1,3)\) and retain only states with supported pair labels. Indeed the signed pair is an integer multiple of \((5,-3)\) or \((1,3)\). Integrate these two slopes at resolutions 18 and 6 and project onto the same two-coordinate classes. The common integer factor preserves uniform phase.

In the remaining case drop both patterns in the joint bound at \(n\). For the five nonunits use three further branches.

* If no pair of residues \((3,9)\) earns a positive excess from its reduced row, drop that pair excess.
* If no pair of residues \((12,12)\) earns a positive excess, drop the excesses for this pair type.
* Otherwise both pair types have positive rows. Drop all triple excesses of types \((3,9,12)\) and \((12,12,12)\).

To verify the last step, the magnitudes in the unique \((3,9)\) pair have ratio \(5:3\) or \(1:9\) by enumeration. A positive triple of type \((3,9,12)\) would require \(1:3\) on that pair. A positive pair among the three entries of residue 12 has ratio \(1:10\), whereas the two possible positive primitive triples on these entries are \((1,4,7)\) and \((2,5,8)\), neither containing that ratio. These exclusions affect only pure nonunit subsets and hence are disjoint from the joint corrections.

These five checks replace the single check at 79. The exact pair branches retain 478,800 and 95,760 states. The other three each retain 574,560 states. The full comparison comprises 124 bounds on 104,634,180 states counting the branches separately.

#### Prices and exact comparison

For \(r=2,3\) put \(D=d/r\). Assign prices to coarse cells modulo common translation by \(w\), common reflection, sorting within original residues and independent reflection at residues 0 and 9. Use the sum of prices at
\[
 \left\lfloor((x+jw)\bmod d)/r\right\rfloor,
 \qquad 0\le j<r,
\]
minus \(r\) times the price at \(x\bmod D\). This has mean zero by uniformity of the translated and dilated phases. Fine translation cycles the terms up to coarse translation. Reflection reverses them up to coarse translation and reflection.

Project each of the 36 pair envelopes onto the corresponding two-coordinate classes, adding the statistics by residue pair. For triples other than those with exactly one unit, sum products of the centered indicators \(3\mathbf 1_{\rm hit}-1\) over translates and divide by three. This scales the mean intervals by six. On triples of units or triples in residues 3 and 12, the upper endpoint before scaling is .715 when the residues allow a progression and .310 otherwise. Use .616 and .180 respectively for all-odd triples in these layers. Division by three in the latter layer preserves a progression. The oriented frequencies in each layer are congruent modulo three after that division where needed, so any signed progression must use their orientations up to simultaneous reversal. Other triples have upper endpoint 1.2. For all-odd triples the lower endpoint is −.280 in a common lowest layer and −.500 otherwise. For the remaining triples use −.600 when a signed sum of zero is excluded and −1.5 otherwise. Add the intervals by residue type. The four unit triples include at most two progressions since each inner element in sorted order is the midpoint of at most one pair.

From the score divided by 18000 subtract the priced statistics using prices in units of \(10^{-7}\). Take the maximum over all states and add the separate maxima of the price functionals over the pair envelopes and moment intervals. The verifier compares integer residuals, checks the integer ranges and uses rational arithmetic for the final bounds. The native implementation also checks sampled arrays and bounds against Python on every list, covering 144,522 sample states in all.

#### Private replay

The ordinary audit checks all 360 raw lists, 4800 sample states and 143 ordered gain tables. It independently reduces the unsorted cells to verify the ten unit and twelve nonunit state sets. The joint audit reconstructs 26 ordered tables using the actual phase breakpoints and checks 8,784 corrections by scalar enumeration. It also tests both exact pair laws and all five branches at index 79 on 768 additional sample states, covering 3072 retained branch states.

Extract `w3bf.zip` over run7n. From the directory containing `cfix` on macOS run

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bf/cost18.cpp -o w3bf/cost18.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bf/fastcheck.py 421
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bf/audit9.py 421
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bf/auditlink.py
~~~

For portable Python replay replace the first two commands by `python3 -B w3bf/replay9.py 421`.

### Degree nine with four units, one odd unit and three odd nonunits

On profile \((9,4,3,1)\), the largest certified upper bound among 120 residue lists and 102,910,500 states is \(3002752181467/3003000000000\) at zero-based index 59. The weights are the unchanged run7n `cfix`. The ordinary audit checks the 360 raw lists, 4800 sample states and 143 ordered gain tables. The same audit independently enumerates the anchored unit cells and all nonunit cells before applying the symmetries to check the ten unit and twelve nonunit state sets. The additional scalar audit checks 26 ordered tables of joint phase constraints and the resulting corrections on 17,280 states.

#### Reduction to the state space

Orient each frequency by a sign so its residue modulo 18 lies in \(\{1,7,13\}\) for odd units, \(\{4,10,16\}\) for even units, \(\{3,9\}\) for odd nonunits, and \(\{12,0\}\) for even nonunits. Here unit means prime to three. Multiplying the whole list by one of \(1,7,13\) makes the unique odd unit have residue 1 and preserves the expectation and the nonunit residues. Within the remaining three groups, enumerate residue multisets. This gives \(10\cdot4\cdot3=120\) lists.

Use the eighteen-translate test of W3s. For signed frequency \(n_i\), write \(d_i=18\) on units and \(d_i=6\) otherwise, \(w_i=n_id_i/18\bmod d_i\), and \(x_i=\lfloor d_in_it\rfloor\bmod d_i\). Take the 18 translates by \(1/18\), adding \(w\) to the cells each time. A hit is in the middle third. Translate to \(x_0=0\) and take the lesser unit word after common reflection and reanchoring, sorting within residue groups. The nonunit cells range independently in sorted order within each residue, with indices folded under reflection at residues 0 and 9 since the frequency sign is free there. These operations preserve the hit sums and the priced statistics. Cell boundaries have measure zero.

Sum the scores 3000, −3000 and 1582 for zero, one and two hits respectively, with zero base score otherwise. For whole hit sets of size two or three, add an upper bound on any positive excess from the fixed table. Enumerate positive excess rows, all permutations, relative signs and common multipliers modulo 18 giving the required residues. Require the observed cells to occur simultaneously along the signed primitive phase curve. The uniform mesh of denominator the least common multiple of the absolute primitive slopes times their respective resolutions contains every breakpoint. The actual multiplier phase witnesses feasibility. The ordinary estimate takes the largest compatible excess separately for each subset, multiplied by its number of occurrences.

#### Joint estimate

On all 120 lists, refine this estimate for subsets having a single nonunit of residue 3 or 12 and only unit partners. Keep all other terms unchanged. Fix such a signed nonunit \(n=3k\). For any contributing primitive tuple \(F\), the common multiplier is prime to three because the partners are units. Thus \(F\) has exactly one coefficient divisible by three, which belongs to \(n\). Given \(F\) and \(n\), every partner magnitude is determined. Distinctness in magnitude implies that at most one subset at \(n\) contributes for this \(F\).

Hold fixed the joint choice \((k\bmod18,b)\) where \(b=\lfloor18kt\rfloor\bmod18\). The observed nonunit cell is \(b\bmod6\). Place the nonunit first and take its primitive coefficient \(p_0\) positive by absorbing a sign into the common multiplier. For each permutation and relative sign choice \(p\) and multiplier residue \(g\) realizing the prescribed residues, the predicted first component is \(g(p_0/3)\bmod18\). Include the additional slope \(p_0/3\) at resolution 18 in the primitive phase mesh to read off \(b\).

For this choice and each \(F\), take the largest compatible excess times occurrence count over subsets, allowing zero. Sum over \(F\), then maximize over joint choices. The true choice witnesses all actual contributions simultaneously, including after selecting the representative state. Take the smaller of this bound and the ordinary one at each fixed nonunit. Different nonunits concern disjoint subsets.

#### An extra estimate at index 80

For \(V=(1,10,10,10,3,3,9,12,12)\), also group all pure nonunit pairs and triples containing the unique entry \(n\) of residue 9. Every other member has residue 3 or 12, so its exact power of three is 3. The common multiplier has that same power, and \(n\) is divisible by 9. Consequently the coefficient of \(n\) in the reduced tuple is its only multiple of three. This again determines all partner magnitudes once \(n\) and the tuple are given.

Apply the same joint choice \(((n/3)\bmod18,\lfloor18(n/3)t\rfloor\bmod18)\) here. This time all original slopes use resolution six. Use resolution 18 for the added slope \(p_0/3\) as before. Folding the cell of \(n\) simply chooses the sign of that frequency, leaving residue 9 unchanged. The actual signed multiplier, with either sign available, still witnesses a simultaneous choice. As before take the smaller of this bound and the ordinary estimate on this group. These subsets are disjoint from the mixed subsets already refined. The scalar audit checks 5 ordered tables against a separate enumeration of the exact breakpoints and compares the resulting corrections on 1440 samples.

#### Integer verification

Apply the pair CRT envelopes and centered triple intervals of the main draft. Each of the 36 pairs is projected onto its two-coordinate translation, reflection and residue class, with common prices for pairs of the same residue type. For each triple except those with exactly one unit, sum the product of the centered indicators \(3\mathbf{1}_{\mathrm{hit}}-1\) over the translates and divide by three. Hence the interval for the mean acquires a factor six. When all entries are units or all are in residues \(3,12\), use upper bound .715 if a progression is possible modulo 18, and .310 otherwise. On all-odd triples in those layers use .616 and .180 respectively. Dividing the latter layer by three preserves any actual progression. Other triples use 1.2. The lower bound for odd triples is −.280 in a common lowest layer and −.500 otherwise. For other triples use −.600 if a signed sum of zero is excluded by the residues, and −1.5 in general. Sum these intervals within residue types. In the sum over the four unit triples there are at most two progressions since either inner element of four sorted distinct signed units can be the midpoint of at most one pair.

For each \(r=2,3\) and \(D=d/r\), take a price on classes of the coarser grid under translations by \(w\), common reflection, permutations within the original residue groups, and folds for 0 and 9. Use the sum of prices at
\[
\left\lfloor ((x+jw)\bmod d)/r\right\rfloor,\qquad 0\le j<r,
\]
minus \(r\) times the price at \(x\bmod D\). This has zero mean by uniformity of translated and dilated phases. A fine translation cycles the first terms up to coarse translation. Common reflection reverses their order up to coarse translation and reflection.

Prices are integers in units of \(10^{-7}\). From the score divided by 18000 subtract the priced statistics. Take the maximum over all states, then add the separate maxima of the prices over the pair envelopes and moment intervals. The verifier bounds integer ranges and evaluates the resulting rational number exactly. The accelerated comparison checks its sampled state data, joint corrections and bounds against Python for every list. The native correction scans the exact hit masks by nonunit position, keeping three possible lifts of the known nonunit cell for each tuple and residue of the quotient. It checks that at most 128 such keys occur per position. The replay uses the original integer arrays. Compression used to fit the prices is unnecessary for the verification.

#### Private replay

Extract `w3bh.zip` on run7n and run from that directory on macOS.

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bh/cost18.cpp -o w3bh/cost18.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bh/fastcheck.py 431
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bh/audit9.py 431
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bh/auditlink.py
~~~

For portable replay replace the first two commands by `python3 -B w3bh/replay9.py 431`.

### Degree nine with four even units and three odd nonunits

This is the (9,4,3,0) case of the fixed multiplier estimate for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). The target is an upper bound of one for the mean score in units of 1000. The weights are exactly run7n cfix. We use the earlier CRT envelopes with cutoff 400, centered triple intervals and bound on the sum over unit triples. The new ingredients here are the treatment of marked unit paths and a compatibility check for nonunit subsets.

#### Reduction of the grids

Take signs to put the four units in residues 4, 10 or 16 modulo 18, the three odd nonunits in 3 or 9 and the two even nonunits in 12 or 0. Common multiplication by 1, 7 or 13 preserves their mean score and fixes the nonunit residues. Keeping the least sorted unit word gives five possibilities, all beginning in residue 4. The nonunit choices give twelve possibilities, hence 60 lists indexed from zero.

Use the eighteen translates by multiples of 1/18. For signed frequency n the cell at t is floor(dnt) modulo d, where d is 18 on units and 6 on nonunits. A translate advances the cell by w = dn/18 modulo d. A hit means the cell is in the middle third. We can disregard the finitely many boundary points. As in W4a, choose a unit of residue 4, reflect all cells if its cell is odd and solve 4h equal to the negative of its resulting cell modulo 18. The solution is unique modulo 9. Translate by h. In an unmarked case sort within each residue and take the least unit word over these anchor choices. Translation by nine more steps fixes the even units and adds three cells to each odd nonunit. Take the least nonunit word over these two choices, sorting within each residue and folding x to min(x,5−x) at 0 and 9, where individual sign changes preserve residue. The unmarked products contain 28,220,850 states.

Stationarity uses resolutions d/r with r equal to 2 and 3. Sum the orbit prices on the first r translates divided into the coarser cells, and subtract r times the orbit price on the original indices reduced modulo d/r. The orbit is under common translation, common reflection and allowed permutations and sign folds on the coarse grid. Translating by r fine steps adds one coarse step, so the sum of the first r prices is invariant under any initial translate. The reduced indices describe the coarse cells at rt. Both contributions thus have the same expectation by uniformity, and both are invariant under our choice of representative. To index these orbits one may send the first coarse cell to zero by reflection if needed and translation, since 4 generates all residues modulo 9 and all even residues modulo 6. The pair prices use translation and reflection orbits on the corresponding two coordinates and are invariant under the same representative choices. Grouping a sum of pair laws over interchangeable positions is valid by convexity, with no independence required. The signed stationarity identities and the pair and triple expectations are used only within cases fixed by arithmetic relations of the frequencies, independent of t.

#### Unit paths

Use the score 3000 for zero hits, −3000 for one, 1582 for two and zero otherwise. Bound excesses on hit sets of size two and three by the earlier primitive tuple support test. For a nonunit n of residue 3 or 12 with only unit partners use the joint estimate of W3bb throughout. It enforces a common residue of n/3 and a common cell of n/3 on the 18 grid, taking the largest compatible contribution per primitive tuple. An isolated pair of a unit with a nonunit of residue 0 can have positive excess only in ratio 1 to 9. Thus for each such nonunit one may retain only the largest of these pair contributions.

Two units can have positive pair excess only at ratio 1 to 10. Orienting each unit to 1 modulo three makes this a signed relation v = 10u. Since the units here are even it forces equal residue modulo 18. For distinct magnitudes every vertex has at most one successor and one predecessor, and magnitudes increase strictly on directed edges. Consequently a class of s equal residues has at most s−1 edges. In ordinary lists keep at most the s−1 largest nonnegative pair excesses times their occurrence counts within this class. At indices 12 and 38 instead split by the actual edge counts in the two classes. For class sizes 3 and 1 this gives three cases, for 2 and 2 it gives four. For count k retain at most the k largest contributions. In the aggregate pair law use k copies of the exact law at slopes 1 and 10 plus the usual envelope for the remaining pairs. The pair orbit for equal residues allows reversal, so orientation is immaterial here.

At indices 0 through 11 all unit residues are 4. The path lengths in vertices must partition four as 1111, 211, 31, 22 or 4. Use the zero-edge rule for 1111. Otherwise order the paths as displayed, in directed order within each, and fix the source of the first path as the anchor. Its cell can be made zero by the same reflection and translation. On every edge the next cell must be 10 times the current one plus a digit from 0 through 9 modulo 18, by taking floors. Other path roots are free. Only the two singletons in 211 are sorted among the units. The nonunit part is unchanged. At the coarse grids we keep the positions of all nonsingleton path members distinct and use only the same permitted permutations in the pair sums. Within each marked path use the exact projected pair law with slopes 1 and 10 to the power of the distance, from a uniform common phase at the earlier member. Everywhere away from consecutive path vertices erase the positive unit pair excess. Other positive corrections still use upper bounds, even when they might be incompatible with a path.

#### Compatibility on the five nonunits

Use the following further bound at 44, 47, 56 and 59, and in 1111 and 211 at 8. Only the scores for whole hit sets consisting entirely of nonunits are changed. For a fixed translate j modulo 6 the five nonunit hit indicators are constant over j, j+6, j+12. Let e(j) count those of the three translates having no unit hit. Each unit hits exactly once among the three because adding six steps rotates its phase by a third or two thirds, so e(j) is 0, 1 or 2. Since all units are even, adding nine steps fixes their phases, giving e(j+3) = e(j). Thus the number of occurrences of a nonunit set G alone is the sum of e(j) over the six columns where G is the entire nonunit hit set.

For each distinct such G of size two or three, either skip it or choose a positive excess row with ordered signs compatible with the residues and cells on G. Include every such combination. Each chosen row specifies signed ratios. Merge intersecting rows by scaling to agree at a shared index, rejecting any inconsistent ratio or repeated absolute value within a component. Normalize by the gcd and a common sign. For the resulting primitive vector p on a component require a common multiplier residue modulo 18 giving all its signed residues. Require also a phase with the specified cells at slopes p and resolution 6 by testing the mesh with denominator lcm of the numbers 6 times the absolute slopes. For denominators over 18000 the implementation can omit this last rejection. This enlarges the feasible set.

For each surviving combination score every G internal to a component by its actual primitive ratio, looking up cfix after taking absolute values, sorting and dividing out the gcd. Use the default score if absent from the table. Allow negative as well as positive excesses internally. Give every other G zero excess, and maximize the weighted sum over combinations. To see the bound, select exactly those G giving true positive excess and their true ratios. The true frequencies restrict to integral multiples of the normalized component vectors by primitivity, and witness every residue and cell test. Every internal excess is then correct. Any set not internal to a component must have nonpositive excess. The resulting upper bound therefore holds without any independence assumption. It replaces the separate nonunit excesses, leaving mixed subsets and the pure unit bounds disjoint.

#### Result and private replay

All 113 bounds on 53,068,050 states counted with their branch multiplicities passed. The maximum is 313403414327/313500000000 at index 7, branch 31. The scale of the integer prices is 10 to the seventh. The residual numerator is the eighteen-step score times that scale less 18000 times the signed incidences dotted with the stored prices. The verifier checks conservative signed 64-bit bounds before the native scan. It adds the maxima on each projected pair or moment envelope in rational arithmetic. The native and Python data and bounds are compared on samples within every branch.

The ordinary audit checks all 180 raw lists, 2400 sampled states, 98 ordered gain tables and the 5 by 12 sets of representatives. The mixed audit checks 2880 states and 16 ordered joint tables. The additional audit classifies the directed graphs, independently checks the unit words and 2688 stationarity samples, and verifies all empty-column keys used in the correction. It independently enumerates signed ratios by propagating rational values along the edges, using actual phase breakpoints. It checks the two nonunit types on 34,587 combinations of nonunit words and empty-column counts.

Unpack w3bi.zip over run7n. On macOS run

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bi/cost18.cpp -o w3bi/cost18.dylib
nice -n 10 python3 -B w3bi/check430.py --fast
nice -n 10 python3 -B w3bi/audit9.py 430
nice -n 10 python3 -B w3bi/auditlink.py
nice -n 10 python3 -B w3bi/audit430.py
~~~

For portable replay omit the compilation and omit --fast. The main verifier is check430.py. The files fastcheck.py and replay9.py supply library functions.

### Degree nine for the five-unit profile (5,4,0)

For (9,5,4,0) the claim is that the mean multiplier score, in units of 1000, is at most one with the fixed run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the eighteen translates, the stationarity identities at divisors 2 and 3, the CRT pair envelopes with cutoff 400 and the centered triple bounds of the preceding argument. Among the ten triples of units there are at most four arithmetic progressions. Indeed, in order of magnitude the possible middle terms have at most 0, 1, 2, 1 and 0 choices of symmetric pairs. Thus one may also use the aggregate upper bound from four progression and six other triple estimates.

Orient the units to 4, 10 or 16 modulo 18, the odd nonunits to 3 or 9 and the even nonunits to 12 or 0. The least sorted unit word under multiplication by 1, 7 or 13 begins in 4. This common multiplication leaves the nonunit residues alone and preserves the score expectation. Choose a residue-4 unit as anchor, reflect all cells when the anchor cell is odd, then solve 4h equal to the negative of its resulting even index modulo 18. Translate by this h, unique modulo 9. Take the least unit word over these anchor choices and sort within each class. Translation by another nine steps fixes the units, so take the lesser nonunit word under this translation, folding at residues 0 and 9 by individual reflection and sorting within classes. This gives the unmarked construction of (9,4,3,0) with five units. The coarse grid anchor, with resolutions divided by 2 or 3, works for the same reason. The subgroup generated by 4 is the whole group modulo 9 and consists of the even residues modulo 6, for which the choice of reflection supplies the required parity.

Apply the joint estimate of W3bb at every list. For each nonunit n of residue 3 or 12, group all positive excesses involving it and otherwise only units. The common multiplier in such a pattern is prime to three. The unique primitive coefficient divisible by three therefore belongs to n. The magnitude of n fixes the common multiplier in absolute value and hence the other magnitudes for that row. A row can occur on at most one such subset because all magnitudes are distinct. Among candidate partners take the largest compatible gain times occurrence count per row, allowing zero. Sum these while fixing a common residue and a common eighteenth-cell index of n/3, then maximize over those two data. The actual phase witnesses this bound even after choosing the grid representative. The mesh appended to each pattern uses the slope for n divided by three, and the new cell reduces to the cell of n modulo six. The minimum of this estimate and the ordinary separate gains at this nonunit remains valid. No terms are shared between the groups for different nonunits.

All 35 lists passed exact verification over 21,637,770 states. The largest upper bound is 125636712269/126000000000 at zero-based index 16. The ordinary audit checks 105 raw lists, 1400 sampled states and 47 ordered gain tables. It independently enumerates both parts of the state space before taking the Cartesian products. The joint audit checks 9 ordered tables and 1680 sampled states. In the accelerated replay the mixed contributions are grouped by nonunit, then by primitive tuple and the common residue and cell. Every list includes a comparison against the Python calculation on a sample.

Unpack w3bo.zip on run7n. On macOS run

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bo/cost18.cpp -o w3bo/cost18.dylib
nice -n 10 python3 -B w3bo/fastcheck.py 540
nice -n 10 python3 -B w3bo/audit9.py 540
nice -n 10 python3 -B w3bo/auditlink.py
~~~

The portable alternative to compilation and fastcheck is python3 -B w3bo/replay9.py 540. Keep assertions enabled.

### Degree nine for the five-unit profile (5,4,1)

For (9,5,4,1) the claim is that the mean multiplier score, in units of 1000, is at most one with the fixed run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the eighteen translates, the stationarity identities at divisors 2 and 3, the CRT pair envelopes with cutoff 400 and the centered triple bounds of the preceding argument. Among the ten triples of units there are at most four arithmetic progressions. Indeed, in order of magnitude the possible middle terms have at most 0, 1, 2, 1 and 0 choices of symmetric pairs. Thus one may also use the aggregate upper bound from four progression and six other triple estimates.

Orient and sort the odd and even units separately. Retain the lexicographically first unit list under multiplication by 1, 7 or 13 modulo 18. The nonunit residues are unchanged, and this operation on the frequencies preserves the expectation. Some multiplication puts an odd unit in residue 1, so the first entry is 1. For each such anchor and both common signs translate its cell to zero and sort within classes. Retain the least unit word among these possibilities. The nonunit words are enumerated independently, sorting within residue groups and folding at 0 and 9 by individual reflection. This includes a representative of every state.

Apply the joint estimate of W3bb at every list. For each nonunit n of residue 3 or 12, group all positive excesses involving it and otherwise only units. The common multiplier in such a pattern is prime to three. The unique primitive coefficient divisible by three therefore belongs to n. The magnitude of n fixes the common multiplier in absolute value and hence the other magnitudes for that row. A row can occur on at most one such subset because all magnitudes are distinct. Among candidate partners take the largest compatible gain times occurrence count per row, allowing zero. Sum these while fixing a common residue and a common eighteenth-cell index of n/3, then maximize over those two data. The actual phase witnesses this bound even after choosing the grid representative. The mesh appended to each pattern uses the slope for n divided by three, and the new cell reduces to the cell of n modulo six. The minimum of this estimate and the ordinary separate gains at this nonunit remains valid. No terms are shared between the groups for different nonunits.

All 75 lists passed exact verification over 97,858,530 states. The largest upper bound is 31490072069/31500000000 at zero-based index 48. The ordinary audit checks 225 raw lists, 3000 sampled states and 70 ordered gain tables. It independently enumerates both parts of the state space before taking the Cartesian products. The joint audit checks 13 ordered tables and 3600 sampled states. In the accelerated replay the mixed contributions are grouped by nonunit, then by primitive tuple and the common residue and cell. Every list includes a comparison against the Python calculation on a sample.

Unpack w3bn.zip on run7n. On macOS run

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bn/cost18.cpp -o w3bn/cost18.dylib
nice -n 10 python3 -B w3bn/fastcheck.py 541
nice -n 10 python3 -B w3bn/audit9.py 541
nice -n 10 python3 -B w3bn/auditlink.py
~~~

The portable alternative to compilation and fastcheck is python3 -B w3bn/replay9.py 541. Keep assertions enabled.

### Degree nine for the five-unit profile (5,1,0)

For (9,5,1,0) the claim is that the mean multiplier score, in units of 1000, is at most one with the fixed run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the eighteen translates, the stationarity identities at divisors 2 and 3, the CRT pair envelopes with cutoff 400 and the centered triple bounds of the preceding argument. Among the ten triples of units there are at most four arithmetic progressions. Indeed, in order of magnitude the possible middle terms have at most 0, 1, 2, 1 and 0 choices of symmetric pairs. Thus one may also use the aggregate upper bound from four progression and six other triple estimates.

Orient the units to 4, 10 or 16 modulo 18, the odd nonunits to 3 or 9 and the even nonunits to 12 or 0. The least sorted unit word under multiplication by 1, 7 or 13 begins in 4. This common multiplication leaves the nonunit residues alone and preserves the score expectation. Choose a residue-4 unit as anchor, reflect all cells when the anchor cell is odd, then solve 4h equal to the negative of its resulting even index modulo 18. Translate by this h, unique modulo 9. Take the least unit word over these anchor choices and sort within each class. Translation by another nine steps fixes the units, so take the lesser nonunit word under this translation, folding at residues 0 and 9 by individual reflection and sorting within classes. This gives the unmarked construction of (9,4,3,0) with five units. The coarse grid anchor, with resolutions divided by 2 or 3, works for the same reason. The subgroup generated by 4 is the whole group modulo 9 and consists of the even residues modulo 6, for which the choice of reflection supplies the required parity.

Apply the joint estimate of W3bb at every list. For each nonunit n of residue 3 or 12, group all positive excesses involving it and otherwise only units. The common multiplier in such a pattern is prime to three. The unique primitive coefficient divisible by three therefore belongs to n. The magnitude of n fixes the common multiplier in absolute value and hence the other magnitudes for that row. A row can occur on at most one such subset because all magnitudes are distinct. Among candidate partners take the largest compatible gain times occurrence count per row, allowing zero. Sum these while fixing a common residue and a common eighteenth-cell index of n/3, then maximize over those two data. The actual phase witnesses this bound even after choosing the grid representative. The mesh appended to each pattern uses the slope for n divided by three, and the new cell reduces to the cell of n modulo six. The minimum of this estimate and the ordinary separate gains at this nonunit remains valid. No terms are shared between the groups for different nonunits.

All 56 lists passed exact verification over 70,004,550 states. The largest upper bound is 28970100503/29250000000 at zero-based index 45. The ordinary audit checks 168 raw lists, 2240 sampled states and 87 ordered gain tables. It independently enumerates both parts of the state space before taking the Cartesian products. The joint audit checks 18 ordered tables and 2688 sampled states. In the accelerated replay the mixed contributions are grouped by nonunit, then by primitive tuple and the common residue and cell. Every list includes a comparison against the Python calculation on a sample.

Unpack w3bp.zip on run7n. On macOS run

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bp/cost18.cpp -o w3bp/cost18.dylib
nice -n 10 python3 -B w3bp/fastcheck.py 510
nice -n 10 python3 -B w3bp/audit9.py 510
nice -n 10 python3 -B w3bp/auditlink.py
~~~

The portable alternative to compilation and fastcheck is python3 -B w3bp/replay9.py 510. Keep assertions enabled.

### Degree nine for the five-unit profile (5,3,0)

For (9,5,3,0) the claim is that the mean multiplier score, in units of 1000, is at most one with the fixed run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the eighteen translates, the stationarity identities at divisors 2 and 3, the CRT pair envelopes with cutoff 400 and the centered triple bounds of the preceding argument. Among the ten triples of units there are at most four arithmetic progressions. Indeed, in order of magnitude the possible middle terms have at most 0, 1, 2, 1 and 0 choices of symmetric pairs. Thus one may also use the aggregate upper bound from four progression and six other triple estimates.

Orient the units to 4, 10 or 16 modulo 18, the odd nonunits to 3 or 9 and the even nonunits to 12 or 0. The least sorted unit word under multiplication by 1, 7 or 13 begins in 4. This common multiplication leaves the nonunit residues alone and preserves the score expectation. Choose a residue-4 unit as anchor, reflect all cells when the anchor cell is odd, then solve 4h equal to the negative of its resulting even index modulo 18. Translate by this h, unique modulo 9. Take the least unit word over these anchor choices and sort within each class. Translation by another nine steps fixes the units, so take the lesser nonunit word under this translation, folding at residues 0 and 9 by individual reflection and sorting within classes. This gives the unmarked construction of (9,4,3,0) with five units. The coarse grid anchor, with resolutions divided by 2 or 3, works for the same reason. The subgroup generated by 4 is the whole group modulo 9 and consists of the even residues modulo 6, for which the choice of reflection supplies the required parity.

Apply the joint estimate of W3bb at every list. For each nonunit n of residue 3 or 12, group all positive excesses involving it and otherwise only units. The common multiplier in such a pattern is prime to three. The unique primitive coefficient divisible by three therefore belongs to n. The magnitude of n fixes the common multiplier in absolute value and hence the other magnitudes for that row. A row can occur on at most one such subset because all magnitudes are distinct. Among candidate partners take the largest compatible gain times occurrence count per row, allowing zero. Sum these while fixing a common residue and a common eighteenth-cell index of n/3, then maximize over those two data. The actual phase witnesses this bound even after choosing the grid representative. The mesh appended to each pattern uses the slope for n divided by three, and the new cell reduces to the cell of n modulo six. The minimum of this estimate and the ordinary separate gains at this nonunit remains valid. No terms are shared between the groups for different nonunits.

All 56 lists passed exact verification over 64,913,310 states. The largest upper bound is 2221709147893/2223000000000 at zero-based index 29. The ordinary audit checks 168 raw lists, 2240 sampled states and 87 ordered gain tables. It independently enumerates both parts of the state space before taking the Cartesian products. The joint audit checks 18 ordered tables and 2688 sampled states. In the accelerated replay the mixed contributions are grouped by nonunit, then by primitive tuple and the common residue and cell. Every list includes a comparison against the Python calculation on a sample.

Unpack w3bq.zip on run7n. On macOS run

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bq/cost18.cpp -o w3bq/cost18.dylib
nice -n 10 python3 -B w3bq/fastcheck.py 530
nice -n 10 python3 -B w3bq/audit9.py 530
nice -n 10 python3 -B w3bq/auditlink.py
~~~

The portable alternative to compilation and fastcheck is python3 -B w3bq/replay9.py 530. Keep assertions enabled.

### Degree nine for the five-unit profile (5,4,3) on twelfths

For (9,5,4,3) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. The earlier x estimate from (9,5,4,4) is used at zero-based indices 0. All remaining indices use q.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

All 6 lists passed the exact checks over 22,304,100 states. The maximum is 408641698567/409500000000 at index 4. The audit used 12 raw lists, 384 sample states, 40 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 110,565 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3bs.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bs/cost12.cpp -o w3bs/cost12.dylib
nice -n 10 python3 -B w3bs/fastcheck.py 543
nice -n 10 python3 -B w3bs/audit12.py 543
nice -n 10 python3 -B w3bs/auditenergy.py 543
nice -n 10 python3 -B w3bs/auditgraph.py 543
~~~

For portable checking, replace the first two commands following the export by python3 -B w3bs/replay12.py 543. Keep assertions enabled.

### Degree nine with four units, two odd units and four odd nonunits

On profile \((9,4,4,2)\), the largest certified upper bound among 120 residue lists and 93,341,160 states is \(1501364719273/1501500000000\) at zero-based index 113. Counting repeated states at index 30 gives 122 exact bounds and 93,397,860 state checks. The weights are the unchanged run7n `cfix`. The ordinary audit checks the 360 raw lists, 4800 sample states and 160 ordered gain tables. The same audit independently enumerates the anchored unit cells and all nonunit cells before applying the symmetries to check the twelve unit and ten nonunit state sets. The additional scalar audit checks 38 ordered tables of joint phase constraints and the resulting corrections on 17,280 states.

#### Reduction to the state space

Orient each frequency by a sign so its residue modulo 18 lies in \(\{1,7,13\}\) for odd units, \(\{4,10,16\}\) for even units, \(\{3,9\}\) for odd nonunits, and \(\{12,0\}\) for the even nonunit. Here unit means prime to three. Multiply the whole list by one of \(1,7,13\), preserving the expectation and nonunit residues. Sort the odd and even unit residues separately and retain the lexicographically least unit word. Each odd unit can be made to have residue 1, so the first entry is 1. The possible odd groups are \((1,1)\) and \((1,7)\), each allowing all six multisets of two even unit residues. The choices of four odd and one even nonunit residue multisets give ten possibilities, hence \(12\cdot10=120\) lists.

Use the eighteen-translate test of W3s. For signed frequency \(n_i\), write \(d_i=18\) on units and \(d_i=6\) otherwise, \(w_i=n_id_i/18\bmod d_i\), and \(x_i=\lfloor d_in_it\rfloor\bmod d_i\). Take the 18 translates by \(1/18\), adding \(w\) to the cells each time. A hit is in the middle third. For every anchor of residue 1 and each of the two signs of the common reflection, translate the anchor cell to zero and sort within each unit residue group. Retain the least resulting unit word. The nonunit cells range independently in sorted order within each residue, with indices folded under reflection at residues 0 and 9 since the frequency sign is free there. These operations preserve the hit sums and the priced statistics. Cell boundaries have measure zero.

Sum the scores 3000, −3000 and 1582 for zero, one and two hits respectively, with zero base score otherwise. For whole hit sets of size two or three, add an upper bound on any positive excess from the fixed table. Enumerate positive excess rows, all permutations, relative signs and common multipliers modulo 18 giving the required residues. Require the observed cells to occur simultaneously along the signed primitive phase curve. The uniform mesh of denominator the least common multiple of the absolute primitive slopes times their respective resolutions contains every breakpoint. The actual multiplier phase witnesses feasibility. The ordinary estimate takes the largest compatible excess separately for each subset, multiplied by its number of occurrences.

#### Joint estimate

On all 120 lists, refine this estimate for subsets having a single nonunit of residue 3 or 12 and only unit partners. Keep all other terms unchanged. Fix such a signed nonunit \(n=3k\). For any contributing primitive tuple \(F\), the common multiplier is prime to three because the partners are units. Thus \(F\) has exactly one coefficient divisible by three, which belongs to \(n\). Given \(F\) and \(n\), every partner magnitude is determined. Distinctness in magnitude implies that at most one subset at \(n\) contributes for this \(F\).

Hold fixed the joint choice \((k\bmod18,b)\) where \(b=\lfloor18kt\rfloor\bmod18\). The observed nonunit cell is \(b\bmod6\). Place the nonunit first and take its primitive coefficient \(p_0\) positive by absorbing a sign into the common multiplier. For each permutation and relative sign choice \(p\) and multiplier residue \(g\) realizing the prescribed residues, the predicted first component is \(g(p_0/3)\bmod18\). Include the additional slope \(p_0/3\) at resolution 18 in the primitive phase mesh to read off \(b\).

For this choice and each \(F\), take the largest compatible excess times occurrence count over subsets, allowing zero. Sum over \(F\), then maximize over joint choices. The true choice witnesses all actual contributions simultaneously, including after selecting the representative state. Take the smaller of this bound and the ordinary one at each fixed nonunit. Different nonunits concern disjoint subsets.

#### Additional restrictions

At indices 30 and 103, consider a pair formed by a unit and a nonunit of residue 9 or 0. From the positive pair rows, only the absolute ratio \(1:9\) with the nonunit larger is possible, since the other positive rows have no coefficient divisible by nine. The contributing pairs form a matching by distinctness of magnitudes. Replace their independent total by the smaller of the two sums of incident maxima, one sum on each side. This is independent of the earlier estimate at nonunits of residues 3 and 12.

At 37 and 39 there is exactly one nonunit of residue 12. Among positive rows with just this nonunit and one or two others of residue 3, the only possibilities are \((1,10)\) and \((1,7,4)\), with the 12 last and the first two triple positions interchangeable. In the pair case the frequency of residue 12 has exactly one factor of two, since the multiplier is odd. In the triple case it has exactly two. Thus they cannot occur together. Within either pattern the fixed frequency of residue 12 determines all other magnitudes. Retain the largest single contribution over these subsets, with zero allowed.

At 30 and 39 the four unit residues are \((1,1,10,10)\). Their only possible positive pair excess is 568 from the primitive ratio \(1:10\). Since all signed units are congruent to 1 modulo three, their oriented ratio must be positive. Draw an edge from the smaller magnitude to the larger for each such ratio. Each vertex has at most one predecessor and one successor. Edges point to vertices of residue 10, so there can be at most two edges, and no directed cycles. Test every possible set of edges with those restrictions. An edge from \(a\) to \(b\) requires \((x_b-10x_a)\bmod18\in\{0,\ldots,9\}\). Sum the corresponding pair excesses times their whole-hit counts and maximize among compatible edge sets.

At 30 split by the number \(q=0,1,2\) of edges from residue 1 to residue 10. It is fixed by the frequencies. Restrict the preceding maximum to this count and discard a state if no such set exists. Each of those \(q\) pairs has the same exact law after projection onto its two-coordinate class. The primitive slopes \((1,10)\) give the 180 equally likely ordered cells \((\lfloor s/10\rfloor,s\bmod18)\) for \(0\le s<180\). The common integer factor preserves uniformity. Replace the envelope for the group of four cross pairs by \(q\) copies of this projected law plus \(4-q\) copies of the original single-pair envelope, using the same prices throughout that group. The actual sum of the remaining laws lies in the scaled convex hull. The three checks use 40,500, 36,900 and 19,800 states respectively.

Each restriction concerns a different family of subsets and holds after choosing the signed and sorted representative. The extra scalar audit enumerates the eligible table patterns and cuts the permutations of the four units into paths. It checks eligibility, pointwise corrections and the aggregate pair laws on 3600 sampled states across these four lists.

#### Integer verification

Apply the pair CRT envelopes and centered triple intervals of the main draft. Each of the 36 pairs is projected onto its two-coordinate translation, reflection and residue class, with common prices for pairs of the same residue type. For each triple except those with exactly one unit, sum the product of the centered indicators \(3\mathbf{1}_{\mathrm{hit}}-1\) over the translates and divide by three. Hence the interval for the mean acquires a factor six. When all entries are units or all are in residues \(3,12\), use upper bound .715 if a progression is possible modulo 18, and .310 otherwise. On all-odd triples in those layers use .616 and .180 respectively. Dividing the latter layer by three preserves any actual progression. Other triples use 1.2. The lower bound for odd triples is −.280 in a common lowest layer and −.500 otherwise. For other triples use −.600 if a signed sum of zero is excluded by the residues, and −1.5 in general. Sum these intervals within residue types. In the sum over the four unit triples there are at most two progressions since either inner element of four sorted distinct signed units can be the midpoint of at most one pair.

For each \(r=2,3\) and \(D=d/r\), take a price on classes of the coarser grid under translations by \(w\), common reflection, permutations within the original residue groups, and folds for 0 and 9. Use the sum of prices at
\[
\left\lfloor ((x+jw)\bmod d)/r\right\rfloor,\qquad 0\le j<r,
\]
minus \(r\) times the price at \(x\bmod D\). This has zero mean by uniformity of translated and dilated phases. A fine translation cycles the first terms up to coarse translation. Common reflection reverses their order up to coarse translation and reflection.

Prices are integers in units of \(10^{-7}\). From the score divided by 18000 subtract the priced statistics. Take the maximum over all states, then add the separate maxima of the prices over the pair envelopes and moment intervals. The verifier bounds integer ranges and evaluates the resulting rational number exactly. The accelerated comparison checks its sampled state data, joint corrections and bounds against Python for every list. The native correction scans the exact hit masks by nonunit position, keeping three possible lifts of the known nonunit cell for each tuple and residue of the quotient. It checks that at most 128 such keys occur per position. The replay uses the original integer arrays. Compression used to fit the prices is unnecessary for the verification.

#### Private replay

Extract `w3bl.zip` on run7n and run from that directory on macOS.

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bl/cost18.cpp -o w3bl/cost18.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bl/fastcheck.py 442
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bl/audit9.py 442
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bl/auditlink.py
~~~

For portable replay replace the first two commands by `python3 -B w3bl/replay9.py 442`.

## Four units, two odd, and two odd nonunits

This private external verification concerns only the degree-nine profile \((4,2,2)\). It keeps the fixed weights in `cfix`. The analytic assumptions on pair CRT envelopes and centered triple intervals are those of the main draft.

### Ordinary estimate

Orient the frequencies so that units are 1 modulo three and the nonunits have residues 3, 9, 12 or 0 modulo 18. Multiplication of all frequencies by 7 or 13 preserves the mean, fixes the possible nonunit residues and allows a least sorted unit list with first entry 1. Odd units come first. Let \(d_i\) be 18 for units and 6 for nonunits. For signed frequencies \(f_i\) the cells are \(x_i=\lfloor d_i f_i t\rfloor\bmod d_i\), and the shifts per eighteenth are \(w_i=d_i f_i/18\) modulo \(d_i\). The hit condition is that the shifted cell lies in the middle third. Discard endpoints of measure zero. Sort within equal residues, take a least unit word up to translation and simultaneous reflection with first cell zero, and allow independent reflections at residues 0 and 9. These preserve the statistics summed over a full translation orbit.

Over the 18 translates score 3000 for no hits, −3000 for one, 1582 for two and zero otherwise. For pairs or triples add the largest possible positive excess above this baseline, multiplied by the number of times that subset alone is hit. For each reduced tuple of magnitudes in the table, test permutations, relative signs, common factor residues modulo 18 and simultaneous occurrence of its cells on the signed phase curve. A uniform mesh of denominator \(\operatorname{lcm}_i(d_i |p_i|)\) contains every breakpoint for signed coefficients \(p_i\). The actual common factor times the phase witnesses each actual gain.

Use both dilation identities of the eighteen-translate test. For \(r=2,3\) and \(D_i=d_i/r\) the sum of prices on the coarse classes of \(\lfloor((x+jw)\bmod d)/r\rfloor\), \(0\le j<r\), minus \(r\) times the price on the class of \(x\bmod D\) has mean zero by uniformity of translated and dilated phase. Take classes under the same symmetries. Use all 36 pair positions with the pair CRT envelopes summed by residue group, and the centered triple intervals by residue type except for triples with one unit. Each triple statistic is the sum over the translates of the products of the centered indicators \(3\mathbf1_{\rm hit}-1\), divided by three. Thus the interval for its expectation scales by six. At most two of the four unit triples are progressions. The replay subtracts all priced statistics from the score divided by 18000, maximizes over retained states, and adds the maximal expected price on each envelope or interval. Prices are integers scaled by \(10^{-7}\). The last comparison uses rational arithmetic.

### Joint gains on one nonunit

Apply this refinement on all lists. Fix a signed nonunit \(n=3k\) of residue 3 or 12 modulo 18. Consider positive excesses on subsets comprising this entry and one or two units. The reduced tuple \(F\) then has just one multiple of three, since the common factor is prime to three. This determines which coefficient belongs to \(n\). Once \(F\) and \(n\) are fixed, every partner magnitude is determined. Distinct magnitudes ensure at most one such subset.

Keep one common choice of \(k\bmod18\) and \(b=\lfloor18kt\rfloor\bmod18\). Here \(b\bmod6\) is the observed cell of \(n\). Put the nonunit first in each subset. For each signed coefficient tuple \(p\) with \(p_0>0\) and compatible signed common factor residue \(g\), the implied residue of \(k\) is \(g(p_0/3)\bmod18\). Add the slope \(p_0/3\) at resolution 18 to the phase curve test to check the cell \(b\). For each joint choice take the greatest gain times hit count over compatible subsets for each \(F\), counting zero if empty. Sum over \(F\) and maximize over the joint choices. The actual choice works simultaneously for all actual gains. Keep the smaller of this upper bound and the independent sum at the nonunit. Different nonunits affect disjoint terms.

### Exceptional lists

Indexing starts at zero. The six exceptional lists require the further arguments below. All cases are specified by the actual frequencies independently of the phase. This is important when using the stationarity identities and pair laws.

* At indices 36, 43, 46 and 47 the unit word is \((1,1,10,10)\). For every nonunit of residue 0 or 9 the only possible positive pair excess with a unit is 431 at ratio nine, with the nonunit nine times the unit in magnitude. Each such nonunit and each unit has at most one partner. Among compatible parities, sum the largest sole-pair occurrence count at each nonunit. Separately sum the largest count at each unit. The smaller sum times 431 bounds the total. This concerns disjoint terms from the joint estimate above.
* At 36, 43, 46, 47 and 127 distinguish the absence or presence of a ratio-ten pair from residue 1 to residue 10. At 71 make the corresponding distinction on the pair of residue-16 units.
* At 47 also enforce compatibility of excesses on subsets formed only of nonunits.

### Unit pairs

The only positive excess for two units is 568 at ratio ten. The sign orientation forces the relation \(f_j=10f_i\), since both are 1 modulo three. An edge \(i\to j\) requires \((x_j-10x_i)\bmod18<10\) by taking floors. Its weight is 568 times its count of sole pair hits. Each actual vertex has at most one predecessor and one successor. Magnitudes strictly increase on each edge. In absence cases (tag 0) remove the pair excesses for the designated residue group, leaving other unit pairs unchanged.

The pair-law correction on presence is as follows. A fixed directed path implies exact signed ratios \((1,10^a)\) between members a steps apart. Its projected pair label law is the frequency vector on \(18\cdot10^a\) equal phase intervals, using the uniform phase at the earlier member. When both residues are equal the projected label is symmetric. If the price is shared across m positions and k have such fixed laws, add their k laws and \(m-k\) times each original envelope vector. This suffices by convexity for every linear price. The fixed positions are chosen before integration. Sorting within equal residues does not change the sum of prices.

If the source of a selected edge is odd, the target has two-adic valuation one. For its mixed pairs with nonunits of residue 3 or 12 the only possible positive ratios have nonunit coefficient 3 and unit coefficient in \(\{4,5,8,10\}\), since coefficient 9 cannot give the stated nonunit residues. At residue 3 the common multiplier is odd and only 10 works. At residue 12 the multiplier is even and only 5 works. Exclude the other ratios at that target in the joint bound. The triple candidates are unchanged.

At indices 36, 43 and 47, split presence into the following three types. These exhaust the possibilities because only vertices 2 and 3 can be targets, each has at most one predecessor, and only one edge can go from an even unit to the other.

| Tag | All actual unit edges, up to sorting within residues | Pair laws used |
| --- | --- | --- |
| s | One odd to even edge | One ratio ten |
| d | Two disjoint odd to even edges | Two ratios ten |
| c | A chain from odd to even to even | Two ratios ten and the endpoint ratio one hundred |

Keep each assignment to the four positions passing every necessary edge cell test. Maximize the sum of the selected unit edge weights and the target-restricted joint estimate over these assignments. In type d use the smaller of the two estimates restricting one target at a time, since both restrictions apply. Omit states without a compatible assignment. The assignments need not be unique as phase varies.

At 46 the single presence case (tag 1) selects any compatible odd to even edge. The only additional edge can run to the other even unit from either the other odd unit or the selected target. Use the larger compatible additional weight and maximize over choices of the first edge, using its exact law and the target valuation bound. The code uses −1000 as a dummy hit count for an incompatible assignment, giving a score at most \(54000-568000\). A compatible assignment has score at least \(-54000\), so the threshold \(-100000\) separates the two.

At 71 the unit word is \((1,1,16,16)\). Presence permits either direction between the two even units, without a valuation restriction. At 127 the unit word is \((1,7,10,16)\). Presence requires the edge from 1 to 10 and uses the target valuation bound. There is no restriction on an edge from 7 to 16. For both indices keep the states compatible with the required pair and use its exact law on presence.

### Five nonunits at index 47

Write the nonunit residues as \((3,3,12,12,12)\). For each \(j=0,\dots,5\) the nonunit hit set \(G_j\) is fixed on translates \(j,j+6,j+12\). Let \(e_j\) be the count among these three translates having no unit hit. Each unit hits exactly once among the three, so \(e_j\) lies in \(\{0,1,2\}\). Keep all six digits. The contribution from a set G of two or three nonunits as the whole hit set has multiplicity \(\sum_{j:G_j=G} e_j\).

For each distinct such G either skip it or choose any primitive signed tuple giving positive excess and compatible with the prescribed residues and cells. Merge intersecting choices by scaling their coefficients to agree on one common entry. Reject inconsistent ratios and repetitions of absolute values within a component. Divide each component by its gcd and fix a common sign. The normalized vector must allow a common multiplier residue modulo 18 giving its observed residues. Require also the observed cells on its phase curve at resolution six, allowing this last test to be omitted when the mesh denominator exceeds 18000. This omission only enlarges the set.

For each surviving choice compute the true excess of every G inside a component from its primitive magnitudes, including any negative excess. Use zero excess for G outside individual components. Maximize the resulting sum weighted by the multiplicities. This replaces independent positive excess maxima on pure nonunit sets. Indeed the true positive excesses and their signed ratios give a surviving choice. The actual frequencies in each component must be integral multiples of the normalized vector by primitivity, and witness its residue and phase tests. Internal excesses are then correct and the remaining ones are nonpositive. This bound affects disjoint contributions from all mixed or unit-only restrictions.

### Private replay

Unpack `w3bj.zip` on run7n. From the base directory on macOS use

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bj/cost18.cpp -o w3bj/cost18.dylib
nice -n 10 python3 -B w3bj/fastcheck.py 422
nice -n 10 python3 -B w3bj/audit9.py 422
nice -n 10 python3 -B w3bj/auditlink.py
~~~

The slower portable alternative to the first two commands is `nice -n 10 python3 -B w3bj/replay9.py 422`. The compact arrays used during fitting have no role in replay.

### Results

All 144 residue lists passed the accelerated integer replay. The 155,568,600 preliminary states gave 163,225,116 states over 156 bounds including the case divisions. The maximum was \(173239682603/173250000000\) at zero-based index 142. The native calculation was compared with Python on samples in every case.

The ordinary audit checked all 432 raw residue lists, 5760 sampled states, 184 ordered gain tables, and independently reconstructed the 12 unit and 12 nonunit state sets. The scalar audit checked 38 joint-support tables and 6912 sample corrections. It compared an additional 3456 samples across the 18 exceptional cases with direct edge enumeration and checked the marked laws and state filters. At index 47 an independent calculation propagated ratios by rational arithmetic on each connected component. It tested 13,560 combinations across the 1176 nonunit states, comparing all 857,304 entries for the six multiplicity digits.

### Degree nine for the five-unit profile (5,2,0)

For (9,5,2,0) the claim is that the mean multiplier score, in units of 1000, is at most one with the fixed run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the eighteen translates, the stationarity identities at divisors 2 and 3, the CRT pair envelopes with cutoff 400 and the centered triple bounds of the preceding argument. Among the ten triples of units there are at most four arithmetic progressions. Indeed, in order of magnitude the possible middle terms have at most 0, 1, 2, 1 and 0 choices of symmetric pairs. Thus one may also use the aggregate upper bound from four progression and six other triple estimates.

Orient the units to 4, 10 or 16 modulo 18, the odd nonunits to 3 or 9 and the even nonunits to 12 or 0. The least sorted unit word under multiplication by 1, 7 or 13 begins in 4. This common multiplication leaves the nonunit residues alone and preserves the score expectation. Choose a residue-4 unit as anchor, reflect all cells when the anchor cell is odd, then solve 4h equal to the negative of its resulting even index modulo 18. Translate by this h, unique modulo 9. Take the least unit word over these anchor choices and sort within each class. Translation by another nine steps fixes the units, so take the lesser nonunit word under this translation, folding at residues 0 and 9 by individual reflection and sorting within classes. This gives the unmarked construction of (9,4,3,0) with five units. The coarse grid anchor, with resolutions divided by 2 or 3, works for the same reason. The subgroup generated by 4 is the whole group modulo 9 and consists of the even residues modulo 6, for which the choice of reflection supplies the required parity.

Apply the joint estimate of W3bb at every list. For each nonunit n of residue 3 or 12, group all positive excesses involving it and otherwise only units. The common multiplier in such a pattern is prime to three. The unique primitive coefficient divisible by three therefore belongs to n. The magnitude of n fixes the common multiplier in absolute value and hence the other magnitudes for that row. A row can occur on at most one such subset because all magnitudes are distinct. Among candidate partners take the largest compatible gain times occurrence count per row, allowing zero. Sum these while fixing a common residue and a common eighteenth-cell index of n/3, then maximize over those two data. The actual phase witnesses this bound even after choosing the grid representative. The mesh appended to each pattern uses the slope for n divided by three, and the new cell reduces to the cell of n modulo six. The minimum of this estimate and the ordinary separate gains at this nonunit remains valid. No terms are shared between the groups for different nonunits.

All 63 lists passed exact verification over 95,460,750 states. The largest upper bound is 1312421389/1312500000 at zero-based index 57. The ordinary audit checks 189 raw lists, 2520 sampled states and 101 ordered gain tables. It independently enumerates both parts of the state space before taking the Cartesian products. The joint audit checks 18 ordered tables and 3024 sampled states. In the accelerated replay the mixed contributions are grouped by nonunit, then by primitive tuple and the common residue and cell. Every list includes a comparison against the Python calculation on a sample.

Unpack w3br.zip on run7n. On macOS run

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3br/cost18.cpp -o w3br/cost18.dylib
nice -n 10 python3 -B w3br/fastcheck.py 520
nice -n 10 python3 -B w3br/audit9.py 520
nice -n 10 python3 -B w3br/auditlink.py
~~~

The portable alternative to compilation and fastcheck is python3 -B w3br/replay9.py 520. Keep assertions enabled.

### Degree nine for the five-unit profile (5,1,1) on twelfths

For (9,5,1,1) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

All 20 lists passed the exact checks over 38,499,552 states. The maximum is 15718964347/15750000000 at index 2. The audit used 40 raw lists, 1280 sample states, 63 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 353,808 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3bu.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bu/cost12.cpp -o w3bu/cost12.dylib
nice -n 10 python3 -B w3bu/fastcheck.py 511
nice -n 10 python3 -B w3bu/audit12.py 511
nice -n 10 python3 -B w3bu/auditenergy.py 511
nice -n 10 python3 -B w3bu/auditgraph.py 511
~~~

For portable checking, replace the first two commands following the export by python3 -B w3bu/replay12.py 511. Keep assertions enabled.

### Degree nine for the five-unit profile (5,3,1) on twelfths

For (9,5,3,1) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

All 10 lists passed the exact checks over 38,499,552 states. The maximum is 1000899677187/1001000000000 at index 7. The audit used 20 raw lists, 640 sample states, 51 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 353,808 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3bv.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bv/cost12.cpp -o w3bv/cost12.dylib
nice -n 10 python3 -B w3bv/fastcheck.py 531
nice -n 10 python3 -B w3bv/audit12.py 531
nice -n 10 python3 -B w3bv/auditenergy.py 531
nice -n 10 python3 -B w3bv/auditgraph.py 531
~~~

For portable checking, replace the first two commands following the export by python3 -B w3bv/replay12.py 531. Keep assertions enabled.

### Degree nine with four units, two odd units and three odd nonunits

For \((9,4,3,2)\), the largest upper bound is \(461973580973/462000000000\) at zero-based residue list 131. This computation uses the unchanged run7n `cfix`. It covers 144 lists and 155,568,600 states. Its analytic inputs are the pair CRT envelopes and centered triple bounds in the main draft.

#### Residue and cell counts

A unit is a frequency prime to three. Choose signs so that the two odd units have residues in \(\{1,7,13\}\) modulo 18, the two even units in \(\{4,10,16\}\), the three odd nonunits in \(\{3,9\}\), and the two even nonunits in \(\{12,0\}\). The signs preserve hits in the middle third almost everywhere. Sorting within the four groups gives \(6\cdot6\cdot4\cdot3=432\) raw lists. Multiplying all frequencies by a common element of \(\{1,7,13\}\) fixes the nonunit residues and preserves the mean. The two nonidentity multipliers cycle the three possible odd-unit residues. A multiset of two residues cannot be invariant under this cycle. Keep the lexicographically least unit list in each orbit, sorting within the odd and even groups separately. This leaves 144 lists, each starting with 1.

Let \(n_i\) be the signed frequencies. Use \(d_i=18\) cells for units and \(d_i=6\) for nonunits, and put
\[
 x_i=\lfloor d_i n_i t\rfloor\bmod d_i,
 \qquad w_i=n_i d_i/18\bmod d_i .
\]
The 18 translates are \(x+jw\) modulo \(d\) for \(0\le j<18\). Each unit of residue 1 can serve as anchor. For each anchor and each choice of common reflection or no reflection, translate to set the anchor cell to zero. In the unreflected case the new unit cells are \(x_i-x_a w_i\) modulo 18 for anchor \(a\). Reflection gives \(-x_i+x_a w_i+w_i-1\) instead. Sort within each residue and retain the lexicographically least unit word from these choices. Enumerate nonunit words independently, sorting the cells within each residue and folding the cells for 0 and 9 by taking the lesser of \(x_i\) and \(5-x_i\), since in these two cases reversing the frequency sign preserves its residue. This covers a representative of every full state. Boundaries have measure zero.

#### Scoring

Sum 3000 for each translate with no hit, −3000 for one and 1582 for two. Use zero for larger hit sets. For each subset occurring as the whole hit set and having size two or three, bound the positive excess over this base score using `cfix`. Try every positive excess row, permutation and relative sign, and each common multiplier residue modulo 18 giving the prescribed residues. Require the observed cells on the subset to occur simultaneously on the signed primitive phase curve. The least common multiple of the absolute primitive coefficients times their respective resolutions gives a mesh containing every breakpoint. The phase of the true common multiplier witnesses compatibility. Multiply the largest compatible excess by the occurrence count of that subset, allowing zero.

Apply the joint estimate of W3bb on 140 lists. The four lists with a separate treatment are specified below. Consider only subsets consisting of one nonunit \(n=3k\) of residue 3 or 12 and unit partners. Every primitive row \(F\) contributing here has exactly one coefficient divisible by three because a unit partner forces the common multiplier to be prime to three. With \(n\) fixed, \(F\) determines the multiplier in absolute value and therefore each partner magnitude. Distinct magnitudes allow at most one such subset per row at \(n\).

For each fixed \(n\), require a common choice of \(k\bmod18\) and \(b=\lfloor18kt\rfloor\bmod18\). Its cell is \(b\bmod6\). With the nonunit first, write its primitive coefficient as \(p_0>0\) by absorbing the overall sign into the common multiplier. If that multiplier has residue \(g\), the implied residue of \(k\) is \(g(p_0/3)\bmod18\). Append the slope \(p_0/3\) at resolution 18 to the mesh to read off \(b\). For each joint choice, take the largest compatible excess times occurrence count over candidate subsets for each \(F\), allowing zero. Sum over \(F\) and then maximize over the choice. The true choice works for every actual contribution at once, even after choosing the representative. Keep the smaller of this estimate and the independent estimate for this nonunit. Distinct nonunits affect disjoint terms.

#### Positive rows on overlapping sets of nonunits

For lists 36, 42, 44, 47 and 128, improve the estimate for hit sets consisting only of nonunits. This calculation applies to disjoint score terms from the preceding joint estimate. For a fixed nonunit word, the nonunit hit sets repeat every six translates. For each \(j=0,\ldots,5\), let \(e_j\) count the translates among \(j,j+6,j+12\) on which no unit hits. Every single unit hits exactly once among these three translates. Thus \(0\le e_j\le2\), and a table with \(3^6\) columns covers all possible vectors. Use the actual vector from the unit word in each state.

For each distinct nonunit hit set of size two or three appearing in this six-step cycle, either leave it unspecified or choose a positive excess row realizing its residues and cells. The latter choice specifies all the signed frequency ratios on that set. Combine overlapping choices by rescaling their common coordinates to agree. Reject inconsistent ratios and repeated magnitudes within a connected component. Divide by the common gcd and fix the first sign in each component. The resulting integer vector is primitive. Any realization is an integer multiple of it, by coprimality. Require a possible multiplier residue modulo 18 and simultaneous support on the component's phase curve. If the component mesh denominator exceeds 18,000 the code omits the phase test, which can only enlarge the bound.

For each component system, every hit set contained in one component has determined ratios. Use the exact excess there, including negative excess. For other hit sets use zero excess. Weight by the counts \(e_j\), then maximize over component systems. Indeed, for the actual signed frequencies one may select every positive row and leave the other sets unspecified. These choices satisfy all compatibility tests, including the tests while the components are being merged. Every omitted term outside the components is then nonpositive. Thus the maximum is an upper bound. The all-unspecified choice gives zero.

#### Four lists with unit residues \((1,1,10,10)\)

At lists 36, 42, 44 and 47 use the following simultaneous estimate for all gains involving units. The only positive pair excess on units is 568 for magnitude ratio ten. Since every signed unit is 1 modulo three, the direction \(i\to j\) means \(n_j=10n_i\). Hence \(V_j=10V_i\bmod18\) and \((x_j-10x_i)\bmod18<10\). Distinct magnitudes allow at most one predecessor and one successor per vertex, with no cycles. The only possible edges go from either odd unit to either even unit or between the two even units. The possible graphs therefore consist of the empty graph, a single edge, two disjoint edges or a two-edge path. No positive pure unit triple has these residues, as can be checked by the same table enumeration. For each possible graph passing the cell tests, use its exact unit pair contributions. Take the maximum over the permitted graphs after adding the mixed contributions below.

For a nonunit of residue 0 or 9, the only possible mixed gain is 431 from the pair with a unit of one ninth its magnitude. There are no positive mixed triples with two nonunits, since a unit partner forces the common multiplier to be prime to three and every positive triple has at most one coefficient divisible by three. Each potential pair of ratio nine uses a unit of the same parity as its nonunit. Each index can occur in at most one such pair. Maximize the weighted gains on these pairs over matchings separately in each parity group. With two units in each group it suffices to try a single pair and the two assignments to each pair of distinct nonunits, allowing zero.

For a fixed nonunit \(n\) of residue 3 or 12, list every possible ratio of each unit to \(n\) in a positive pair or triple with \(n\) and only unit partners. Enumerate the primitive rows with relative signs and compatible multiplier residues. For each component of the chosen unit graph, including isolated vertices, leave it unspecified or select one of the listed ratios at one vertex. This determines all other ratios to \(n\) in that component by successive factors of ten.

Combine these choices at \(n\), excluding coincident magnitudes and any implied ratio-ten edge absent from the chosen unit graph. Clear denominators using their least common multiple. The resulting vector including the pivot \(n\) is primitive. Check multiplier residues and the simultaneous cells of the vector by the common mesh. For each choice, use the exact table excess on every mixed hit set at this pivot whose units are all specified. Use zero excess for the others. Maximize these sums, allowing zero. This is valid since the true unit graph is among the choices and every component participating in any actual positive mixed gain can be specified by one such gain. The other components contribute at most zero in the remaining terms. Sum these maxima over pivots for this graph. The program tabulates the calculation by the unit word, the pivot cell and the positions in its six-step cycle where the pivot is the only nonunit hit. Each such position represents three translates, whose actual unit hits are used separately.

At 42, 44 and 47 one price vector suffices for the maximum over all graphs. At 36 divide into four cases.

* No edge has an odd source. An edge between the even units is optional.
* The graph has just one edge, with odd source.
* Two edges are disjoint.
* Two edges form a path.

Only keep states compatible with at least one graph in the case. In the last three cases, use exact pair laws for the required edges, and also for the endpoints of the path. The slopes are \((1,10)\) for an edge and \((1,100)\) for the endpoints. Integrate at the common mesh and project onto the pair classes. For a group of \(m\) pair positions with \(k\) specified laws, use the sum of these laws plus \((m-k)P\) as \(P\) ranges over the original pair envelope. This bounds the value of any common linear price for the group. The physical edges can be fixed before integration since sorting within each residue preserves the group sums.

The four cases retain 54,000, 49,200, 26,400 and 34,440 states respectively. The full comparison thus comprises 147 bounds on 155,678,640 states when the cases are counted separately.

#### Prices and exact comparison

For \(r=2,3\) put \(D=d/r\). Assign prices to coarse cells modulo common translation by \(w\), common reflection, sorting within original residues and independent reflection at residues 0 and 9. Use the sum of prices at
\[
 \left\lfloor((x+jw)\bmod d)/r\right\rfloor,
 \qquad 0\le j<r,
\]
minus \(r\) times the price at \(x\bmod D\). This has mean zero by uniformity of the translated and dilated phases. Fine translation cycles the terms up to coarse translation. Reflection reverses them up to coarse translation and reflection.

Project each of the 36 pair envelopes onto the corresponding two-coordinate classes, adding the statistics by residue pair. For triples other than those with exactly one unit, sum products of the centered indicators \(3\mathbf 1_{\rm hit}-1\) over translates and divide by three. This scales the mean intervals by six. On triples of units or triples in residues 3 and 12, the upper endpoint before scaling is .715 when the residues allow a progression and .310 otherwise. Use .616 and .180 respectively for all-odd triples in these layers. Division by three in the latter layer preserves a progression. The oriented frequencies in each layer are congruent modulo three after that division where needed, so any signed progression must use their orientations up to simultaneous reversal. Other triples have upper endpoint 1.2. For all-odd triples the lower endpoint is −.280 in a common lowest layer and −.500 otherwise. For the remaining triples use −.600 when a signed sum of zero is excluded and −1.5 otherwise. Add the intervals by residue type. The four unit triples include at most two progressions since each inner element in sorted order is the midpoint of at most one pair.

From the score divided by 18000 subtract the priced statistics using prices in units of \(10^{-7}\). Take the maximum over all states and add the separate maxima of the price functionals over the pair envelopes and moment intervals. The verifier compares integer residuals, checks the integer ranges and uses rational arithmetic for the final bounds. The native implementation also checks sampled arrays and bounds against Python on every list, covering 171,864 sample states in all.

#### Private replay

The ordinary audit checks all 432 raw lists, 5,760 sample states and 184 ordered gain tables. It independently reduces the unsorted cells to verify the twelve unit and twelve nonunit state sets. The joint audit reconstructs 38 ordered tables using the actual phase breakpoints and checks 20,160 corrections by scalar enumeration. An additional scalar audit tests the special rules on 256 states for each of the five refined lists. It uses open interval intersections to check phase support and propagates ratios from the actual hit sets. It checks 6,469 unit graph placements and 1,552 retained branch states.

Extract `w3bm.zip` over run7n. From the directory containing `cfix` on macOS run

~~~
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bm/cost18.cpp -o w3bm/cost18.dylib
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bm/fastcheck.py 432
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bm/audit9.py 432
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bm/auditlink.py
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 nice -n 10 python3 -B w3bm/auditgraph.py
~~~

For portable Python replay replace the first two commands by `python3 -B w3bm/replay9.py 432`.

### Degree nine for the five-unit profile (5,3,4) on twelfths

For (9,5,3,4) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

All 12 lists passed the exact checks over 51,878,736 states. The maximum is 40139023861/40218750000 at index 3. The audit used 20 raw lists, 768 sample states, 67 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 353,808 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3bw.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bw/cost12.cpp -o w3bw/cost12.dylib
nice -n 10 python3 -B w3bw/fastcheck.py 534
nice -n 10 python3 -B w3bw/audit12.py 534
nice -n 10 python3 -B w3bw/auditenergy.py 534
nice -n 10 python3 -B w3bw/auditgraph.py 534
~~~

For portable checking, replace the first two commands following the export by python3 -B w3bw/replay12.py 534. Keep assertions enabled.

### Degree nine for the five-unit profile (5,1,3) on twelfths

For (9,5,1,3) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

All 24 lists passed the exact checks over 71,373,120 states. The maximum is 544670457523/546000000000 at index 17. The audit used 48 raw lists, 1536 sample states, 92 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 353,808 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3ca.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ca/cost12.cpp -o w3ca/cost12.dylib
nice -n 10 python3 -B w3ca/fastcheck.py 513
nice -n 10 python3 -B w3ca/audit12.py 513
nice -n 10 python3 -B w3ca/auditenergy.py 513
nice -n 10 python3 -B w3ca/auditgraph.py 513
~~~

For portable checking, replace the first two commands following the export by python3 -B w3ca/replay12.py 513. Keep assertions enabled.

### Degree nine for the five-unit profile (5,2,1) on twelfths

For (9,5,2,1) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

All 15 lists passed the exact checks over 53,624,376 states. The maximum is 4494707555483/4504500000000 at index 11. The audit used 30 raw lists, 960 sample states, 65 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 492,804 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3cc.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3cc/cost12.cpp -o w3cc/cost12.dylib
nice -n 10 python3 -B w3cc/fastcheck.py 521
nice -n 10 python3 -B w3cc/audit12.py 521
nice -n 10 python3 -B w3cc/auditenergy.py 521
nice -n 10 python3 -B w3cc/auditgraph.py 521
~~~

For portable checking, replace the first two commands following the export by python3 -B w3cc/replay12.py 521. Keep assertions enabled.

### Degree nine for the five-unit profile (5,1,4) on twelfths

For (9,5,1,4) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

All 24 lists passed the exact checks over 51,878,736 states. The maximum is 12265301258447/12285000000000 at index 17. The audit used 40 raw lists, 1536 sample states, 81 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 353,808 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3bx.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bx/cost12.cpp -o w3bx/cost12.dylib
nice -n 10 python3 -B w3bx/fastcheck.py 514
nice -n 10 python3 -B w3bx/audit12.py 514
nice -n 10 python3 -B w3bx/auditenergy.py 514
nice -n 10 python3 -B w3bx/auditgraph.py 514
~~~

For portable checking, replace the first two commands following the export by python3 -B w3bx/replay12.py 514. Keep assertions enabled.

### Degree nine for the five-unit profile (5,2,4) on twelfths

For (9,5,2,4) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

All 18 lists passed the exact checks over 72,259,668 states. The maximum is 45000011367257/45045000000000 at index 15. The audit used 30 raw lists, 1152 sample states, 84 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 492,804 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3cf.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3cf/cost12.cpp -o w3cf/cost12.dylib
nice -n 10 python3 -B w3cf/fastcheck.py 524
nice -n 10 python3 -B w3cf/audit12.py 524
nice -n 10 python3 -B w3cf/auditenergy.py 524
nice -n 10 python3 -B w3cf/auditgraph.py 524
~~~

For portable checking, replace the first two commands following the export by python3 -B w3cf/replay12.py 524. Keep assertions enabled.

### Degree nine for the five-unit profile (5,1,2) on twelfths

For (9,5,1,2) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

All 32 lists passed the exact checks over 107,889,600 states. The maximum is 409403504833/409500000000 at index 5. The audit used 48 raw lists, 2048 sample states, 94 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 353,808 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3cb.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3cb/cost12.cpp -o w3cb/cost12.dylib
nice -n 10 python3 -B w3cb/fastcheck.py 512
nice -n 10 python3 -B w3cb/audit12.py 512
nice -n 10 python3 -B w3cb/auditenergy.py 512
nice -n 10 python3 -B w3cb/auditgraph.py 512
~~~

For portable checking, replace the first two commands following the export by python3 -B w3cb/replay12.py 512. Keep assertions enabled.

### Degree nine for the five-unit profile (5,3,3) on twelfths

For (9,5,3,3) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

All 12 lists passed the exact checks over 71,373,120 states. The maximum is 8186624983051/8190000000000 at index 9. The audit used 24 raw lists, 768 sample states, 78 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 353,808 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3bz.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bz/cost12.cpp -o w3bz/cost12.dylib
nice -n 10 python3 -B w3bz/fastcheck.py 533
nice -n 10 python3 -B w3bz/audit12.py 533
nice -n 10 python3 -B w3bz/auditenergy.py 533
nice -n 10 python3 -B w3bz/auditgraph.py 533
~~~

For portable checking, replace the first two commands following the export by python3 -B w3bz/replay12.py 533. Keep assertions enabled.

### Degree nine for the five-unit profile (5,2,3) on twelfths

For (9,5,2,3) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

All 18 lists passed the exact checks over 99,412,560 states. The maximum is 6142182723527/6142500000000 at index 11. The audit used 36 raw lists, 1152 sample states, 95 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 492,804 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3ce.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ce/cost12.cpp -o w3ce/cost12.dylib
nice -n 10 python3 -B w3ce/fastcheck.py 523
nice -n 10 python3 -B w3ce/audit12.py 523
nice -n 10 python3 -B w3ce/auditenergy.py 523
nice -n 10 python3 -B w3ce/auditgraph.py 523
~~~

For portable checking, replace the first two commands following the export by python3 -B w3ce/replay12.py 523. Keep assertions enabled.

### Degree nine for the five-unit profile (5,4,2)

For (9,5,4,2) the claim is that the mean multiplier score, in units of 1000, is at most one with the fixed run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the eighteen translates, the stationarity identities at divisors 2 and 3, the CRT pair envelopes with cutoff 400 and the centered triple bounds of the preceding argument. Among the ten triples of units there are at most four arithmetic progressions. Indeed, in order of magnitude the possible middle terms have at most 0, 1, 2, 1 and 0 choices of symmetric pairs. Thus one may also use the aggregate upper bound from four progression and six other triple estimates.

Orient and sort the odd and even units separately. Retain the lexicographically first unit list under multiplication by 1, 7 or 13 modulo 18. The nonunit residues are unchanged, and this operation on the frequencies preserves the expectation. Some multiplication puts an odd unit in residue 1, so the first entry is 1. For each such anchor and both common signs translate its cell to zero and sort within classes. Retain the least unit word among these possibilities. The nonunit words are enumerated independently, sorting within residue groups and folding at 0 and 9 by individual reflection. This includes a representative of every state.

There is one coarsening at zero-based index 73, whose residue word is (1,7,4,10,16,3,3,3,9). On the grid divided by two, omit the last coordinate from the stationarity price. Its coarse cell has three possible values and its step is three, so it is fixed by translation. In the implementation its value is reset to zero before taking the orbit. Reflection sends that zero to two, which has the same folded label. The omitted coordinate is a singleton residue class and hence cannot affect any other coordinate by permutation. Thus the resulting label is still constant on the required orbits and its stationarity difference still has mean zero. This keeps the number of price indices below 65536. The independent audit uses the same omission on the direct coarse cells. Fine-grid hit sets, moment bounds, pair projections and the other stationary grid are unchanged.

Apply the joint estimate of W3bb at every list. For each nonunit n of residue 3 or 12, group all positive excesses involving it and otherwise only units. The common multiplier in such a pattern is prime to three. The unique primitive coefficient divisible by three therefore belongs to n. The magnitude of n fixes the common multiplier in absolute value and hence the other magnitudes for that row. A row can occur on at most one such subset because all magnitudes are distinct. Among candidate partners take the largest compatible gain times occurrence count per row, allowing zero. Sum these while fixing a common residue and a common eighteenth-cell index of n/3, then maximize over those two data. The actual phase witnesses this bound even after choosing the grid representative. The mesh appended to each pattern uses the slope for n divided by three, and the new cell reduces to the cell of n modulo six. The minimum of this estimate and the ordinary separate gains at this nonunit remains valid. No terms are shared between the groups for different nonunits.

All 100 lists passed exact verification over 192,099,600 states. The largest upper bound is 1022314529653/1023750000000 at zero-based index 83. The ordinary audit checks 300 raw lists, 4000 sampled states and 102 ordered gain tables. It independently enumerates both parts of the state space before taking the Cartesian products. The joint audit checks 19 ordered tables and 4800 sampled states. In the accelerated replay the mixed contributions are grouped by nonunit, then by primitive tuple and the common residue and cell. Every list includes a comparison against the Python calculation on a sample.

Unpack w3bt.zip on run7n. On macOS run

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3bt/cost18.cpp -o w3bt/cost18.dylib
nice -n 10 python3 -B w3bt/fastcheck.py 542
nice -n 10 python3 -B w3bt/audit9.py 542
nice -n 10 python3 -B w3bt/auditlink.py
~~~

The portable alternative to compilation and fastcheck is python3 -B w3bt/replay9.py 542. Keep assertions enabled.

### Degree nine for the five-unit profile (5,3,2) on twelfths

For (9,5,3,2) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

For the additional graph estimates at indices 3, 5, 11, 13, use the pairwise compatibility argument of worker 1 in r11, generalized here to an arbitrary number of units. Start afresh with the scores 3000 for the empty hit set, −3000 for a singleton, 1582 for a pair and zero otherwise, before rounding. For each distinct hit set of size two or three with positive possible excess, skip the set or select a positive primitive row with signed slopes in its index order, the first slope positive. A common integer multiplier must realize the residues modulo twelve. A common phase must realize the cells. It suffices to test one point between consecutive breakpoints of the signed slopes at multiples of one twelfth. The incidence check uses an integer denominator divisible by twelve times every absolute slope and a point half a mesh step to the right of each breakpoint.

For two selected rows meeting at a vertex, cross-multiply to make their slopes agree there. Reject disagreement on any other vertex of their intersection, or two equal absolute slopes on distinct vertices. Divide by the common gcd and apply the two common-multiplier and common-phase tests to the union. For a selected row alone or a merged pair, charge the deficit below 1582 of every pair of slopes in it, using the gcd-reduced absolute ratio, times the number of translates with exactly this pair hit. Pay a deficit at most once per actual pair, using its first imposition in the scan in order of first occurrence of the selected hit sets. In each extension the earlier rows are tested in that order, followed by the new row alone. For an inconsistent selection surviving the pair tests this order is just a convention. For the actual positive rows every test succeeds and every imposed ratio is true. Their score therefore bounds the actual score above, as all uncharged deficits have been dropped. Take the maximum including the empty selection, pruning only with the sum of the remaining largest nonnegative contributions, and take the minimum with p. There is no addition of charges from the two methods. The independent scalar version checks the phase condition by intersecting rational intervals, ignoring endpoints of measure zero, and compares against the native values on samples of each list.

At indices 3, 5, 11, 13 also use the following refinements of worker 1's r11 bounds. For a group of n pairs of fixed residue types, a particular signed primitive ratio occurs at most c times, with c the smaller class size for two distinct classes, or the class size minus one for a single class. Indeed it gives a matching across the two classes or a union of paths ordered by magnitude inside a class. In the latter case order the two primitive entries by magnitude. Sign reversal and exchange in a common class preserve the projected pair law.

Group the pair laws by their projected direction from the uniform law. For each signed direction keep the first two candidates ordered by increasing primitive product, inserting two unmarked tail candidates at product 401. Include the unmarked uniform law. Mark a row by its signed ratio, removing the mark if more than one possibility gives the row. For any linear price, the best available expectation is at most the largest candidate value. After deleting one marked ratio it is at most the largest remaining value. These assertions follow from the pair formula, since a direction of nonpositive price cannot improve on uniform and a deletion removes at most one product in a given direction. If the first maximizing row is marked, at most c actual pairs can use its ratio. Hence for k equal to the maximum of c and n/2, use k copies of the maximizing row and n−k copies of the best row with a different mark or no mark. An unmarked maximizer may be used twice. The verifier takes the maximum over the indicated ordered choices. If n≤c the old pair envelope suffices.

For triples, regenerate cmtrip.dat by the simultaneous endpoint sweep in cmtrip.cpp on primitive positive distinct entries with largest entry below 96. Its 84 residue classes include common factors divisible by three. For each sorted triple and each common factor modulo twelve, reduce the residues by individual sign to the seven labels and update the extrema of the centered integral times 1000 with outward integer rounding. The denominator is three times the lcm, at most three times 95 cubed. The integrand has absolute value at most eight. Beyond this table the centered triple estimate in the main draft gives upper bounds 535 in the possible resonant case and 270 otherwise, in the same units. The nonadditive lower bound is −450 since all nine exceptions in neg450log have largest entry below 96. Use −1500 if additivity is possible. The residue tests retain both relative signs for resonance and all choices of the negative term or no negative term for additivity. A true relation passes these tests even before dividing out a gcd. Combine the table and tail by their outer endpoints, intersect with the old bounds and multiply by the number of triples and twelve shifts.


The local verification ran the exact replay by list. Each log entry records a hash of the residue tuple, its prices and its two method flags. The final aggregation checks those hashes, the equality of the computational routines up to the lists of flags and an empty-table guard, and exact coverage of the required list indices. The supplied command checks all the lists in one run.

All 16 lists passed the exact checks over 107,889,600 states. The maximum is 545850885707/546000000000 at index 9. The audit used 24 raw lists, 1024 sample states, 80 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 353,808 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3by.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules w3by/cmtrip.cpp -o w3by-trip
./w3by-trip > w3by-generated.dat
cmp w3by-generated.dat w3by/cmtrip.dat
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3by/cost12.cpp -o w3by/cost12.dylib
nice -n 10 python3 -B w3by/fastcheck.py 532
nice -n 10 python3 -B w3by/audit12.py 532
nice -n 10 python3 -B w3by/auditenergy.py 532
nice -n 10 python3 -B w3by/auditgraph.py 532
~~~

For portable checking, replace the cost12 compilation and fastcheck commands by python3 -B w3by/replay12.py 532. Keep assertions enabled.

### Degree nine for the seven-unit profile (7,0,4) on twelfths

For (9,7,0,4) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

For the additional graph estimates at indices 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, use the pairwise compatibility argument of worker 1 in r11, generalized here to an arbitrary number of units. Start afresh with the scores 3000 for the empty hit set, −3000 for a singleton, 1582 for a pair and zero otherwise, before rounding. For each distinct hit set of size two or three with positive possible excess, skip the set or select a positive primitive row with signed slopes in its index order, the first slope positive. A common integer multiplier must realize the residues modulo twelve. A common phase must realize the cells. It suffices to test one point between consecutive breakpoints of the signed slopes at multiples of one twelfth. The incidence check uses an integer denominator divisible by twelve times every absolute slope and a point half a mesh step to the right of each breakpoint.

For two selected rows meeting at a vertex, cross-multiply to make their slopes agree there. Reject disagreement on any other vertex of their intersection, or two equal absolute slopes on distinct vertices. Divide by the common gcd and apply the two common-multiplier and common-phase tests to the union. For a selected row alone or a merged pair, charge the deficit below 1582 of every pair of slopes in it, using the gcd-reduced absolute ratio, times the number of translates with exactly this pair hit. Pay a deficit at most once per actual pair, using its first imposition in the scan in order of first occurrence of the selected hit sets. In each extension the earlier rows are tested in that order, followed by the new row alone. For an inconsistent selection surviving the pair tests this order is just a convention. For the actual positive rows every test succeeds and every imposed ratio is true. Their score therefore bounds the actual score above, as all uncharged deficits have been dropped. Take the maximum including the empty selection, pruning only with the sum of the remaining largest nonnegative contributions, and take the minimum with p. There is no addition of charges from the two methods. The independent scalar version checks the phase condition by intersecting rational intervals, ignoring endpoints of measure zero, and compares against the native values on samples of each list.

At indices 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35 also use the following refinements of worker 1's r11 bounds. For a group of n pairs of fixed residue types, a particular signed primitive ratio occurs at most c times, with c the smaller class size for two distinct classes, or the class size minus one for a single class. Indeed it gives a matching across the two classes or a union of paths ordered by magnitude inside a class. In the latter case order the two primitive entries by magnitude. Sign reversal and exchange in a common class preserve the projected pair law.

Group the pair laws by their projected direction from the uniform law. For each signed direction keep the first two candidates ordered by increasing primitive product, inserting two unmarked tail candidates at product 401. Include the unmarked uniform law. Mark a row by its signed ratio, removing the mark if more than one possibility gives the row. For any linear price, the best available expectation is at most the largest candidate value. After deleting one marked ratio it is at most the largest remaining value. These assertions follow from the pair formula, since a direction of nonpositive price cannot improve on uniform and a deletion removes at most one product in a given direction. If the first maximizing row is marked, at most c actual pairs can use its ratio. Hence for k equal to the maximum of c and n/2, use k copies of the maximizing row and n−k copies of the best row with a different mark or no mark. An unmarked maximizer may be used twice. The verifier takes the maximum over the indicated ordered choices. If n≤c the old pair envelope suffices.

For triples, regenerate cmtrip.dat by the simultaneous endpoint sweep in cmtrip.cpp on primitive positive distinct entries with largest entry below 96. Its 84 residue classes include common factors divisible by three. For each sorted triple and each common factor modulo twelve, reduce the residues by individual sign to the seven labels and update the extrema of the centered integral times 1000 with outward integer rounding. The denominator is three times the lcm, at most three times 95 cubed. The integrand has absolute value at most eight. Beyond this table the centered triple estimate in the main draft gives upper bounds 535 in the possible resonant case and 270 otherwise, in the same units. The nonadditive lower bound is −450 since all nine exceptions in neg450log have largest entry below 96. Use −1500 if additivity is possible. The residue tests retain both relative signs for resonance and all choices of the negative term or no negative term for additivity. A true relation passes these tests even before dividing out a gcd. Combine the table and tail by their outer endpoints, intersect with the old bounds and multiply by the number of triples and twelve shifts.


The local verification ran the exact replay by list. Each log entry records a hash of the residue tuple, its prices and its two method flags. The final aggregation checks those hashes, the equality of the computational routines up to the lists of flags and an empty-table guard, and exact coverage of the required list indices. The supplied command checks all the lists in one run.

All 36 lists passed the exact checks over 100,343,802 states. The maximum is 5346859905449/5349093750000 at index 15. The audit used 60 raw lists, 2304 sample states, 72 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 6,318 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3cj.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules w3cj/cmtrip.cpp -o w3cj-trip
./w3cj-trip > w3cj-generated.dat
cmp w3cj-generated.dat w3cj/cmtrip.dat
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3cj/cost12.cpp -o w3cj/cost12.dylib
nice -n 10 python3 -B w3cj/fastcheck.py 704
nice -n 10 python3 -B w3cj/audit12.py 704
nice -n 10 python3 -B w3cj/auditenergy.py 704
nice -n 10 python3 -B w3cj/auditgraph.py 704
~~~

For portable checking, replace the cost12 compilation and fastcheck commands by python3 -B w3cj/replay12.py 704. Keep assertions enabled.

### Degree nine for the five-unit profile (5,2,2) on twelfths

For (9,5,2,2) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

For the additional graph estimates at indices 13, 16, 17, 18, 19, 20, 21, 22, 23, use the pairwise compatibility argument of worker 1 in r11, generalized here to an arbitrary number of units. Start afresh with the scores 3000 for the empty hit set, −3000 for a singleton, 1582 for a pair and zero otherwise, before rounding. For each distinct hit set of size two or three with positive possible excess, skip the set or select a positive primitive row with signed slopes in its index order, the first slope positive. A common integer multiplier must realize the residues modulo twelve. A common phase must realize the cells. It suffices to test one point between consecutive breakpoints of the signed slopes at multiples of one twelfth. The incidence check uses an integer denominator divisible by twelve times every absolute slope and a point half a mesh step to the right of each breakpoint.

For two selected rows meeting at a vertex, cross-multiply to make their slopes agree there. Reject disagreement on any other vertex of their intersection, or two equal absolute slopes on distinct vertices. Divide by the common gcd and apply the two common-multiplier and common-phase tests to the union. For a selected row alone or a merged pair, charge the deficit below 1582 of every pair of slopes in it, using the gcd-reduced absolute ratio, times the number of translates with exactly this pair hit. Pay a deficit at most once per actual pair, using its first imposition in the scan in order of first occurrence of the selected hit sets. In each extension the earlier rows are tested in that order, followed by the new row alone. For an inconsistent selection surviving the pair tests this order is just a convention. For the actual positive rows every test succeeds and every imposed ratio is true. Their score therefore bounds the actual score above, as all uncharged deficits have been dropped. Take the maximum including the empty selection, pruning only with the sum of the remaining largest nonnegative contributions, and take the minimum with p. There is no addition of charges from the two methods. The independent scalar version checks the phase condition by intersecting rational intervals, ignoring endpoints of measure zero, and compares against the native values on samples of each list.

At indices 13, 16, 17, 18, 19, 20, 21, 22, 23 also use the following refinements of worker 1's r11 bounds. For a group of n pairs of fixed residue types, a particular signed primitive ratio occurs at most c times, with c the smaller class size for two distinct classes, or the class size minus one for a single class. Indeed it gives a matching across the two classes or a union of paths ordered by magnitude inside a class. In the latter case order the two primitive entries by magnitude. Sign reversal and exchange in a common class preserve the projected pair law.

Group the pair laws by their projected direction from the uniform law. For each signed direction keep the first two candidates ordered by increasing primitive product, inserting two unmarked tail candidates at product 401. Include the unmarked uniform law. Mark a row by its signed ratio, removing the mark if more than one possibility gives the row. For any linear price, the best available expectation is at most the largest candidate value. After deleting one marked ratio it is at most the largest remaining value. These assertions follow from the pair formula, since a direction of nonpositive price cannot improve on uniform and a deletion removes at most one product in a given direction. If the first maximizing row is marked, at most c actual pairs can use its ratio. Hence for k equal to the maximum of c and n/2, use k copies of the maximizing row and n−k copies of the best row with a different mark or no mark. An unmarked maximizer may be used twice. The verifier takes the maximum over the indicated ordered choices. If n≤c the old pair envelope suffices.

For triples, regenerate cmtrip.dat by the simultaneous endpoint sweep in cmtrip.cpp on primitive positive distinct entries with largest entry below 96. Its 84 residue classes include common factors divisible by three. For each sorted triple and each common factor modulo twelve, reduce the residues by individual sign to the seven labels and update the extrema of the centered integral times 1000 with outward integer rounding. The denominator is three times the lcm, at most three times 95 cubed. The integrand has absolute value at most eight. Beyond this table the centered triple estimate in the main draft gives upper bounds 535 in the possible resonant case and 270 otherwise, in the same units. The nonadditive lower bound is −450 since all nine exceptions in neg450log have largest entry below 96. Use −1500 if additivity is possible. The residue tests retain both relative signs for resonance and all choices of the negative term or no negative term for additivity. A true relation passes these tests even before dividing out a gcd. Combine the table and tail by their outer endpoints, intersect with the old bounds and multiply by the number of triples and twelve shifts.


The local verification ran the exact replay by list. Each log entry records a hash of the residue tuple, its prices and its two method flags. The final aggregation checks those hashes, the equality of the computational routines up to the lists of flags and an empty-table guard, and exact coverage of the required list indices. The supplied command checks all the lists in one run.

All 24 lists passed the exact checks over 150,274,800 states. The maximum is 409437970057/409500000000 at index 2. The audit used 36 raw lists, 1536 sample states, 97 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 492,804 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3cd.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules w3cd/cmtrip.cpp -o w3cd-trip
./w3cd-trip > w3cd-generated.dat
cmp w3cd-generated.dat w3cd/cmtrip.dat
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3cd/cost12.cpp -o w3cd/cost12.dylib
nice -n 10 python3 -B w3cd/fastcheck.py 522
nice -n 10 python3 -B w3cd/audit12.py 522
nice -n 10 python3 -B w3cd/auditenergy.py 522
nice -n 10 python3 -B w3cd/auditgraph.py 522
~~~

For portable checking, replace the cost12 compilation and fastcheck commands by python3 -B w3cd/replay12.py 522. Keep assertions enabled.

### Degree nine for the seven-unit profile (7,0,3) on twelfths

For (9,7,0,3) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

For the additional graph estimates at indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, use the pairwise compatibility argument of worker 1 in r11, generalized here to an arbitrary number of units. Start afresh with the scores 3000 for the empty hit set, −3000 for a singleton, 1582 for a pair and zero otherwise, before rounding. For each distinct hit set of size two or three with positive possible excess, skip the set or select a positive primitive row with signed slopes in its index order, the first slope positive. A common integer multiplier must realize the residues modulo twelve. A common phase must realize the cells. It suffices to test one point between consecutive breakpoints of the signed slopes at multiples of one twelfth. The incidence check uses an integer denominator divisible by twelve times every absolute slope and a point half a mesh step to the right of each breakpoint.

For two selected rows meeting at a vertex, cross-multiply to make their slopes agree there. Reject disagreement on any other vertex of their intersection, or two equal absolute slopes on distinct vertices. Divide by the common gcd and apply the two common-multiplier and common-phase tests to the union. For a selected row alone or a merged pair, charge the deficit below 1582 of every pair of slopes in it, using the gcd-reduced absolute ratio, times the number of translates with exactly this pair hit. Pay a deficit at most once per actual pair, using its first imposition in the scan in order of first occurrence of the selected hit sets. In each extension the earlier rows are tested in that order, followed by the new row alone. For an inconsistent selection surviving the pair tests this order is just a convention. For the actual positive rows every test succeeds and every imposed ratio is true. Their score therefore bounds the actual score above, as all uncharged deficits have been dropped. Take the maximum including the empty selection, pruning only with the sum of the remaining largest nonnegative contributions, and take the minimum with p. There is no addition of charges from the two methods. The independent scalar version checks the phase condition by intersecting rational intervals, ignoring endpoints of measure zero, and compares against the native values on samples of each list.

At indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29 also use the following refinements of worker 1's r11 bounds. For a group of n pairs of fixed residue types, a particular signed primitive ratio occurs at most c times, with c the smaller class size for two distinct classes, or the class size minus one for a single class. Indeed it gives a matching across the two classes or a union of paths ordered by magnitude inside a class. In the latter case order the two primitive entries by magnitude. Sign reversal and exchange in a common class preserve the projected pair law.

Group the pair laws by their projected direction from the uniform law. For each signed direction keep the first two candidates ordered by increasing primitive product, inserting two unmarked tail candidates at product 401. Include the unmarked uniform law. Mark a row by its signed ratio, removing the mark if more than one possibility gives the row. For any linear price, the best available expectation is at most the largest candidate value. After deleting one marked ratio it is at most the largest remaining value. These assertions follow from the pair formula, since a direction of nonpositive price cannot improve on uniform and a deletion removes at most one product in a given direction. If the first maximizing row is marked, at most c actual pairs can use its ratio. Hence for k equal to the maximum of c and n/2, use k copies of the maximizing row and n−k copies of the best row with a different mark or no mark. An unmarked maximizer may be used twice. The verifier takes the maximum over the indicated ordered choices. If n≤c the old pair envelope suffices.

For triples, regenerate cmtrip.dat by the simultaneous endpoint sweep in cmtrip.cpp on primitive positive distinct entries with largest entry below 96. Its 84 residue classes include common factors divisible by three. For each sorted triple and each common factor modulo twelve, reduce the residues by individual sign to the seven labels and update the extrema of the centered integral times 1000 with outward integer rounding. The denominator is three times the lcm, at most three times 95 cubed. The integrand has absolute value at most eight. Beyond this table the centered triple estimate in the main draft gives upper bounds 535 in the possible resonant case and 270 otherwise, in the same units. The nonadditive lower bound is −450 since all nine exceptions in neg450log have largest entry below 96. Use −1500 if additivity is possible. The residue tests retain both relative signs for resonance and all choices of the negative term or no negative term for additivity. A true relation passes these tests even before dividing out a gcd. Combine the table and tail by their outer endpoints, intersect with the old bounds and multiply by the number of triples and twelve shifts.


The local verification ran the exact replay by list. Each log entry records a hash of the residue tuple, its prices and its two method flags. The final aggregation checks those hashes, the equality of the computational routines up to the lists of flags and an empty-table guard, and exact coverage of the required list indices. The supplied command checks all the lists in one run.

All 30 lists passed the exact checks over 74,194,380 states. The maximum is 30012542647421/30030000000000 at index 4. The audit used 60 raw lists, 1920 sample states, 66 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 6,318 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3ck.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules w3ck/cmtrip.cpp -o w3ck-trip
./w3ck-trip > w3ck-generated.dat
cmp w3ck-generated.dat w3ck/cmtrip.dat
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ck/cost12.cpp -o w3ck/cost12.dylib
nice -n 10 python3 -B w3ck/fastcheck.py 703
nice -n 10 python3 -B w3ck/audit12.py 703
nice -n 10 python3 -B w3ck/auditenergy.py 703
nice -n 10 python3 -B w3ck/auditgraph.py 703
~~~

For portable checking, replace the cost12 compilation and fastcheck commands by python3 -B w3ck/replay12.py 703. Keep assertions enabled.

### Degree nine for the six-unit profile (6,1,4) on twelfths

For (9,6,1,4) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

For the additional graph estimates at indices 13, 14, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, use the pairwise compatibility argument of worker 1 in r11, generalized here to an arbitrary number of units. Start afresh with the scores 3000 for the empty hit set, −3000 for a singleton, 1582 for a pair and zero otherwise, before rounding. For each distinct hit set of size two or three with positive possible excess, skip the set or select a positive primitive row with signed slopes in its index order, the first slope positive. A common integer multiplier must realize the residues modulo twelve. A common phase must realize the cells. It suffices to test one point between consecutive breakpoints of the signed slopes at multiples of one twelfth. The incidence check uses an integer denominator divisible by twelve times every absolute slope and a point half a mesh step to the right of each breakpoint.

For two selected rows meeting at a vertex, cross-multiply to make their slopes agree there. Reject disagreement on any other vertex of their intersection, or two equal absolute slopes on distinct vertices. Divide by the common gcd and apply the two common-multiplier and common-phase tests to the union. For a selected row alone or a merged pair, charge the deficit below 1582 of every pair of slopes in it, using the gcd-reduced absolute ratio, times the number of translates with exactly this pair hit. Pay a deficit at most once per actual pair, using its first imposition in the scan in order of first occurrence of the selected hit sets. In each extension the earlier rows are tested in that order, followed by the new row alone. For an inconsistent selection surviving the pair tests this order is just a convention. For the actual positive rows every test succeeds and every imposed ratio is true. Their score therefore bounds the actual score above, as all uncharged deficits have been dropped. Take the maximum including the empty selection, pruning only with the sum of the remaining largest nonnegative contributions, and take the minimum with p. There is no addition of charges from the two methods. The independent scalar version checks the phase condition by intersecting rational intervals, ignoring endpoints of measure zero, and compares against the native values on samples of each list.

At indices 13, 14, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26 also use the following refinements of worker 1's r11 bounds. For a group of n pairs of fixed residue types, a particular signed primitive ratio occurs at most c times, with c the smaller class size for two distinct classes, or the class size minus one for a single class. Indeed it gives a matching across the two classes or a union of paths ordered by magnitude inside a class. In the latter case order the two primitive entries by magnitude. Sign reversal and exchange in a common class preserve the projected pair law.

Group the pair laws by their projected direction from the uniform law. For each signed direction keep the first two candidates ordered by increasing primitive product, inserting two unmarked tail candidates at product 401. Include the unmarked uniform law. Mark a row by its signed ratio, removing the mark if more than one possibility gives the row. For any linear price, the best available expectation is at most the largest candidate value. After deleting one marked ratio it is at most the largest remaining value. These assertions follow from the pair formula, since a direction of nonpositive price cannot improve on uniform and a deletion removes at most one product in a given direction. If the first maximizing row is marked, at most c actual pairs can use its ratio. Hence for k equal to the maximum of c and n/2, use k copies of the maximizing row and n−k copies of the best row with a different mark or no mark. An unmarked maximizer may be used twice. The verifier takes the maximum over the indicated ordered choices. If n≤c the old pair envelope suffices.

For triples, regenerate cmtrip.dat by the simultaneous endpoint sweep in cmtrip.cpp on primitive positive distinct entries with largest entry below 96. Its 84 residue classes include common factors divisible by three. For each sorted triple and each common factor modulo twelve, reduce the residues by individual sign to the seven labels and update the extrema of the centered integral times 1000 with outward integer rounding. The denominator is three times the lcm, at most three times 95 cubed. The integrand has absolute value at most eight. Beyond this table the centered triple estimate in the main draft gives upper bounds 535 in the possible resonant case and 270 otherwise, in the same units. The nonadditive lower bound is −450 since all nine exceptions in neg450log have largest entry below 96. Use −1500 if additivity is possible. The residue tests retain both relative signs for resonance and all choices of the negative term or no negative term for additivity. A true relation passes these tests even before dividing out a gcd. Combine the table and tail by their outer endpoints, intersect with the old bounds and multiply by the number of triples and twelve shifts.


The local verification ran the exact replay by list. Each ordinary list log entry records a hash of the residue tuple, its prices and its two method flags. The final aggregation checks those hashes, the equality of the computational routines up to the lists of flags and an empty-table guard, and exact coverage of the required list indices. The supplied command checks all the lists in one run.

At index 16 only, split the calculation by divisibility by nine. The signed residues are (1,1,1,7,10,10,3,6,0). Write the last three signed frequencies as 3mᵢ, in the displayed order. Let dᵢ be mᵢ modulo three, and g the sum of 2ⁱ over nonzero dᵢ with i starting at zero. All eight g are checked. This condition depends only on the frequencies. The three nonunits have different labels. Their independent sign choices at residues 6 and 0 can change d but preserve g. Common cell reflection reverses time and the direction around the orbit, leaving the prescribed frequency labels unchanged. Within one g allow all compatible d.

On the three nonunit cells x, attach one additional price to each class modulo simultaneous translation by (3,6,0), common reflection and separate reflections at residues 6 and 0. Translation of time by 1/9 sends their cells to x+4d modulo twelve away from endpoints. Three such shifts return these cells to x. Averaging the price over that orbit preserves its expectation by invariance of Lebesgue measure. Thus it is enough to charge the maximum average price over x, x+4d, x+8d, retaining every allowed d and allowing repeated classes. This uses no condition on the other six cells. The program appends one indicator column for each class and the three-point probability vectors.

In the positive-row graph keep a common mask of permitted d. For a primitive row with a unit the multiplier is prime to three. Its nonunit coefficients are divisible by three, so divide those coefficients alone by three when comparing against mᵢ modulo twelve. In a purely nonunit row the multiplier is divisible by three by primitivity. In that case use its quotient by three as the new multiplier. For a given dᵢ the label 3mᵢ modulo twelve determines mᵢ modulo four, hence modulo twelve by the Chinese remainder theorem. Try all multipliers modulo twelve. Intersect these masks as the positive rows are selected. The actual signed slopes have a common d after the chosen reflections, so are never rejected by this test. For all 78 possible rows independently check the mask by trying the original multiplier modulo 36.

For a residue pair occurring only once with at least one nonunit, restrict the small primitive pairs in the pair envelope. With one unit, the other primitive entry must be divisible by nine exactly when its dᵢ vanishes. With two nonunits, remove the common factor three first. If either dᵢ of this pair is nonzero, the remaining common multiplier is prime to three. The corresponding primitive entries are therefore nonzero modulo three just at the nonzero dᵢ. When both dᵢ vanish no restriction is imposed. Keep the entire tail of the original pair envelope. For the pure nonunit triple divide all three frequencies by three, which preserves the integral. The first resulting residue up to sign is 3 when d₀ vanishes and lies in {1,7} otherwise. The second is 6 or 10, and the third is 0 or 4, in each case according as dᵢ vanishes or not. Use the largest relevant table upper endpoint or 535, whichever is larger, intersected with the old upper bound. The lower bound is unchanged.

Each branch uses 6,150,816 states. The maximum at this index is 33774022200343/33783750000000 in branch 6. The independent lift audit reconstructs projected pair distributions using equispaced interval midpoints and checks 1,343 distributions counted across 18 conditional tests. It obtains 288 orbit distributions across the eight branches by separate tuple minimization. The graph comparison uses an independent scalar recursion on sample cells. The displayed profile state count counts index 16 once. A replay with all branches adds 43,055,712 state evaluations.

All 27 lists passed the exact checks over 139,462,128 states. The maximum is 311217455477249/311220000000000 at index 13. The audit used 45 raw lists, 1728 sample states, 95 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 75,816 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3ch.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules w3ch/cmtrip.cpp -o w3ch-trip
./w3ch-trip > w3ch-generated.dat
cmp w3ch-generated.dat w3ch/cmtrip.dat
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ch/cost12.cpp -o w3ch/cost12.dylib
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ch/lift.cpp -o w3ch/lift.dylib
nice -n 10 python3 -B w3ch/check614.py
nice -n 10 python3 -B w3ch/auditlift.py
nice -n 10 python3 -B w3ch/audit12.py 614
nice -n 10 python3 -B w3ch/auditenergy.py 614
nice -n 10 python3 -B w3ch/auditgraph.py 614
~~~

Use check614.py for the combined replay. The ordinary checker alone cannot handle the lifted list. Keep assertions enabled.

### Degree nine for the six-unit profile (6,1,3) on twelfths

For (9,6,1,3) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, fixes the remaining residues and preserves the score expectation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

For the additional graph estimates at indices 5, 7, 8, 16, 17, 18, 19, 20, 21, 22, 23, use the pairwise compatibility argument of worker 1 in r11, generalized here to an arbitrary number of units. Start afresh with the scores 3000 for the empty hit set, −3000 for a singleton, 1582 for a pair and zero otherwise, before rounding. For each distinct hit set of size two or three with positive possible excess, skip the set or select a positive primitive row with signed slopes in its index order, the first slope positive. A common integer multiplier must realize the residues modulo twelve. A common phase must realize the cells. It suffices to test one point between consecutive breakpoints of the signed slopes at multiples of one twelfth. The incidence check uses an integer denominator divisible by twelve times every absolute slope and a point half a mesh step to the right of each breakpoint.

For two selected rows meeting at a vertex, cross-multiply to make their slopes agree there. Reject disagreement on any other vertex of their intersection, or two equal absolute slopes on distinct vertices. Divide by the common gcd and apply the two common-multiplier and common-phase tests to the union. For a selected row alone or a merged pair, charge the deficit below 1582 of every pair of slopes in it, using the gcd-reduced absolute ratio, times the number of translates with exactly this pair hit. Pay a deficit at most once per actual pair, using its first imposition in the scan in order of first occurrence of the selected hit sets. In each extension the earlier rows are tested in that order, followed by the new row alone. For an inconsistent selection surviving the pair tests this order is just a convention. For the actual positive rows every test succeeds and every imposed ratio is true. Their score therefore bounds the actual score above, as all uncharged deficits have been dropped. Take the maximum including the empty selection, pruning only with the sum of the remaining largest nonnegative contributions, and take the minimum with p. There is no addition of charges from the two methods. The independent scalar version checks the phase condition by intersecting rational intervals, ignoring endpoints of measure zero, and compares against the native values on samples of each list.

At indices 5, 7, 8, 16, 17, 18, 19, 20, 21, 22, 23 also use the following refinements of worker 1's r11 bounds. For a group of n pairs of fixed residue types, a particular signed primitive ratio occurs at most c times, with c the smaller class size for two distinct classes, or the class size minus one for a single class. Indeed it gives a matching across the two classes or a union of paths ordered by magnitude inside a class. In the latter case order the two primitive entries by magnitude. Sign reversal and exchange in a common class preserve the projected pair law.

Group the pair laws by their projected direction from the uniform law. For each signed direction keep the first two candidates ordered by increasing primitive product, inserting two unmarked tail candidates at product 401. Include the unmarked uniform law. Mark a row by its signed ratio, removing the mark if more than one possibility gives the row. For any linear price, the best available expectation is at most the largest candidate value. After deleting one marked ratio it is at most the largest remaining value. These assertions follow from the pair formula, since a direction of nonpositive price cannot improve on uniform and a deletion removes at most one product in a given direction. If the first maximizing row is marked, at most c actual pairs can use its ratio. Hence for k equal to the maximum of c and n/2, use k copies of the maximizing row and n−k copies of the best row with a different mark or no mark. An unmarked maximizer may be used twice. The verifier takes the maximum over the indicated ordered choices. If n≤c the old pair envelope suffices.

For triples, regenerate cmtrip.dat by the simultaneous endpoint sweep in cmtrip.cpp on primitive positive distinct entries with largest entry below 96. Its 84 residue classes include common factors divisible by three. For each sorted triple and each common factor modulo twelve, reduce the residues by individual sign to the seven labels and update the extrema of the centered integral times 1000 with outward integer rounding. The denominator is three times the lcm, at most three times 95 cubed. The integrand has absolute value at most eight. Beyond this table the centered triple estimate in the main draft gives upper bounds 535 in the possible resonant case and 270 otherwise, in the same units. The nonadditive lower bound is −450 since all nine exceptions in neg450log have largest entry below 96. Use −1500 if additivity is possible. The residue tests retain both relative signs for resonance and all choices of the negative term or no negative term for additivity. A true relation passes these tests even before dividing out a gcd. Combine the table and tail by their outer endpoints, intersect with the old bounds and multiply by the number of triples and twelve shifts.


The local verification ran the exact replay by list. Each ordinary list log entry records a hash of the residue tuple, its prices and its two method flags. The final aggregation checks those hashes, the equality of the computational routines up to the lists of flags and an empty-table guard, and exact coverage of the required list indices. The supplied command checks all the lists in one run.

At indices 16 and 19 only, split the calculation by divisibility by nine. The signed residues are (1,1,7,4,4,10,3,6,0) and (1,1,7,4,10,10,3,6,0), respectively. Write the last three signed frequencies as 3mᵢ, in the displayed order. Let dᵢ be mᵢ modulo three, and g the sum of 2ⁱ over nonzero dᵢ with i starting at zero. All eight g are checked. This condition depends only on the frequencies. The three nonunits have different labels. Their independent sign choices at residues 6 and 0 can change d but preserve g. Common cell reflection reverses time and the direction around the orbit, leaving the prescribed frequency labels unchanged. Within one g allow all compatible d.

On the three nonunit cells x, attach one additional price to each class modulo simultaneous translation by (3,6,0), common reflection and separate reflections at residues 6 and 0. Translation of time by 1/9 sends their cells to x+4d modulo twelve away from endpoints. Three such shifts return these cells to x. Averaging the price over that orbit preserves its expectation by invariance of Lebesgue measure. Thus it is enough to charge the maximum average price over x, x+4d, x+8d, retaining every allowed d and allowing repeated classes. This uses no condition on the other six cells. The program appends one indicator column for each class and the three-point probability vectors.

In the positive-row graph keep a common mask of permitted d. For a primitive row with a unit the multiplier is prime to three. Its nonunit coefficients are divisible by three, so divide those coefficients alone by three when comparing against mᵢ modulo twelve. In a purely nonunit row the multiplier is divisible by three by primitivity. In that case use its quotient by three as the new multiplier. For a given dᵢ the label 3mᵢ modulo twelve determines mᵢ modulo four, hence modulo twelve by the Chinese remainder theorem. Try all multipliers modulo twelve. Intersect these masks as the positive rows are selected. The actual signed slopes have a common d after the chosen reflections, so are never rejected by this test. For every possible row independently check the mask by trying the original multiplier modulo 36.

For a residue pair occurring only once with at least one nonunit, restrict the small primitive pairs in the pair envelope. With one unit, the other primitive entry must be divisible by nine exactly when its dᵢ vanishes. With two nonunits, remove the common factor three first. If either dᵢ of this pair is nonzero, the remaining common multiplier is prime to three. The corresponding primitive entries are therefore nonzero modulo three just at the nonzero dᵢ. When both dᵢ vanish no restriction is imposed. Keep the entire tail of the original pair envelope. For the pure nonunit triple divide all three frequencies by three, which preserves the integral. The first resulting residue up to sign is 3 when d₀ vanishes and lies in {1,7} otherwise. The second is 6 or 10, and the third is 0 or 4, in each case according as dᵢ vanishes or not. Use the largest relevant table upper endpoint or 535, whichever is larger, intersected with the old upper bound. The lower bound is unchanged.

Each branch uses 15,769,728 states. The maxima at indices 16 and 19 are 22516535189387/22522500000000 and 45037957185301/45045000000000 respectively. For each of these lists the independent lift audit reconstructs projected pair distributions using equispaced interval midpoints. The two audits check 1,552 and 1,736 distributions respectively across 24 tests each, and 288 orbit distributions per list by separate tuple minimization. Scalar graph comparisons cover sample cells with 170 and 126 possible primitive rows respectively. The integer kernel reads the one nonzero class indicator by its index, equivalent to a dense dot product as checked on samples. The displayed profile state count counts each list once. All branches together add 220,776,192 state evaluations.

All 24 lists passed the exact checks over 131,822,496 states. The maximum is 153152564967737/153153000000000 at index 20. The audit used 48 raw lists, 1536 sample states, 92 ordered tables and 1768 pair comparisons. The compatible-ratio audit independently used rational propagation and phase breakpoints on 75,816 combinations of nonunit word and empty-column counts. The energy check recomputed the required moments and pair bounds. Each native replay compares samples against the Python version and uses checked integer ranges followed by rational envelope charges.

Unpack w3cg.zip over run7n and run on macOS

~~~
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
nice -n 10 clang++ -O3 -std=c++17 -fno-modules w3cg/cmtrip.cpp -o w3cg-trip
./w3cg-trip > w3cg-generated.dat
cmp w3cg-generated.dat w3cg/cmtrip.dat
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3cg/cost12.cpp -o w3cg/cost12.dylib
nice -n 10 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3cg/lift.cpp -o w3cg/lift.dylib
nice -n 10 python3 -B w3cg/check613.py
nice -n 10 python3 -B w3cg/auditlift.py 16
nice -n 10 python3 -B w3cg/auditlift.py 19
nice -n 10 python3 -B w3cg/audit12.py 613
nice -n 10 python3 -B w3cg/auditenergy.py 613
nice -n 10 python3 -B w3cg/auditgraph.py 613
~~~

Use check613.py for the combined replay. The ordinary checker alone cannot handle the lifted list. Keep assertions enabled.

### Degree nine for profile (7,1,4) on twelfths

With the unchanged run7n table `cfix` for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167), the mean signed score for this profile is at most **30029178315421/30030000000000**, strictly less than one. The maximum certified upper bound is at zero-based list 21. The calculation uses the centered triple estimates in the private main draft. It covers all 24 lists and 185,250,096 states. Each list uses the same two upper estimates for the score and the same family of moment constraints.

#### Cells and symmetry

There are seven frequencies prime to three, of which four are odd, and one odd and one even multiple of three. Orient the first seven to be 1 modulo three, and the odd multiple of three to be 3 modulo twelve. Negating individual frequencies preserves hits up to endpoints and preserves scores, which depend on absolute primitive ratios. Multiplication by seven preserves the mean and exchanges residues 1 and 7 while fixing 4, 10, 6 and 0. After this step reorient residue 9 to 3. Up to permutations the lists are
\[
  (1^{4-u},7^u,4^{3-v},10^v,3,e),\qquad
  0\le u\le 2,\quad 0\le v\le 3,\quad e\in\{0,6\}.
\]
Exponents denote repetitions. The loops in order are \(u,v,e\), with the last varying fastest.

At uniform time \(t\), write \(x_i=\lfloor 12\{n_i t\}\rfloor\) for the cell of the signed frequency \(n_i\), of residue \(V_i\). Omit the finite set of boundary times. For translate \(j=0,\ldots,11\), a hit means \((x_i+jV_i)\bmod12\in\{4,5,6,7\}\). Use all twelve translates because each preserves the integral. Replacing time by its negative reflects all cells by \(x\mapsto11-x\) and reverses the translates. Together with translation and permutations within residue classes, keep the lexicographically least unit word. Its first cell is zero, since the residue 1 is present. Each occurrence of 1 can serve as the anchor, and each sign has just one shift for that anchor. The final two cells run independently over 12 and 6 choices, respectively. Negating the last frequency preserves its residue and allows that cell to be folded to 0 through 5.

The orbit audit checks minimality directly against the 24 signed shifts with sorting. It multiplies each representative by the orbit size, using the group order \(24\prod_R |R|!\) over unit classes \(R\). The stabilizer order is the number of signed shifts preserving the multisets times the product of factorials of the cell multiplicities within each class. Distinct representatives account for all \(12^7\) unit words in each of the twelve unit lists.

#### Two estimates for the translated score

Work in thousandths. Assign scores 3000, −3000, 1582, 0 to hit sets of size zero, one, two, and at least three respectively. To bound the positive excess for a pair or triple, consider each positive excess row of `cfix` in all orders with both relative signs. Require an integer common multiplier modulo twelve giving the specified residues, and a common phase giving the prescribed cells. In signed primitive slopes \(p_i\), phase \(s\) gives cells \(\lfloor12p_i s\rfloor\bmod12\). It suffices to test the open intervals between breakpoints of denominators \(12|p_i|\). The true row passes both tests, with phase given by the multiplier times the actual time. For an ordinary upper allowance take the largest compatible excess including zero.

First use the following refinements, recorded as method p. A unit pair can gain only at ratio 1 to 10. Its orientation is positive because both signed frequencies are 1 modulo three. A directed edge from \(i\) to \(k\) needs \(10V_i=V_k\) modulo twelve and \((x_k-10x_i)\bmod12<10\). Weight it by the number of translates hitting just that pair. Distinct magnitudes give each actual source and each actual target degree at most one in their respective roles. Separately for targets 4 and 10 bound the edge weight by the least of the unordered total and the sums of the largest incoming and outgoing weights per vertex. A pair allowing both directions has both entries 4. The corresponding excess is 568 times this bound.

For a fixed nonunit \(n=3k\) and hits of that nonunit together with units alone, require all positive rows to agree on \(k\bmod12\) and \(\lfloor36\{kt\}\rfloor\), whose reduction modulo twelve is the cell of \(n\). The signed primitive coefficient at the nonunit divided by three gives the slope of \(k\) at the common phase. Each positive row has just one coefficient divisible by three, fixing the magnitudes of its partners once \(|n|\) is fixed. Thus at most one subset per row can contribute. Multiply a gain by the number of translates hitting that exact subset. For each row, maximize over compatible subsets and zero, then add over rows and maximize over the shared data.

Before that maximization, charge any forced deficit of the two units in a mixed triple, once per translate hitting just that pair. The five positive primitive mixed triples \((1,3,5),(2,3,8),(1,3,10),(3,4,10),(4,5,6)\) have reduced unit ratios \(1:5,1:4,1:10,2:5,4:5\) and respective deficits \(82,509,0,664,82\). These ratios distinguish the rows, and the unit magnitudes then determine the remaining magnitude. Thus no actual unit pair pays twice. The unit edge estimate counted only positive excesses. The two nonunits alone can give just one pair, so the separate nonunit compatibility calculation here amounts to the ordinary positive allowance. There is no positive triple with exactly one unit. All triples of units retain the ordinary allowance.

The second estimate starts from the unadjusted base scores. For each distinct two- or three-element hit set, skip it or select a compatible positive row with signed slopes. For two selected rows sharing a vertex, rescale by cross multiplication to agree there. Reject disagreement on the rest of the intersection or repeated absolute values at distinct vertices. Divide the union by its common gcd and require the same residue and phase tests as for a single row. For a row by itself or a tested union, charge every forced deficit on an isolated pair of its vertices using the reduced absolute ratio. A pair pays only on its first imposition. For definiteness visit hit sets in order of first occurrence and test the new row against earlier selected rows in that order, followed by itself. A global consistency test is unnecessary. Taking all the true positive rows gives a feasible choice with every charged deficit true. Dropping any other deficits bounds the score from above. Maximize over the choices, pruning only by the remaining sum of largest nonnegative gains. Finally take the smaller of the two upper estimates. No charges are added across estimates.

For either integral score sum \(y\), use \(Y=\lceil3y/2\rceil\). Recover \(y=\lfloor2Y/3\rfloor\) before any subsequent correction. Then \(Y/18000\) bounds the translated average in the desired units.

#### Prices and moment bounds

For \(g=2,3\) use coarse cells of size \(d=12/g\) cells per turn. Give one label to each orbit under the corresponding translations, common reflection, original residue permutations and the individual reflection at 0 or 6. For any price function \(f\) of this label, the mean of
\[
 \sum_{j=0}^{g-1} f\bigl(\lfloor((x+jV)\bmod12)/g\rfloor\bigr)-g f(x\bmod d)
\]
is zero. Indeed the first terms use translated time and the last uses \(gt\). These differences are invariant under shifts of the original word since the index \(j\) may be reduced modulo \(g\) at the cost of a coarse translation. Reflection reverses the indices. The other prices sum projected pair laws or centered products within the specified groups, so they also respect the chosen symmetries.

For each pair of residue types use the projected twelfth-cell law, with a common price for every such pair. To see the law directly, take coprime positive magnitudes \(a,b\) with a relative sign and condition on the cell \(z\) of \(\{abt\}\). By the Chinese remainder theorem the integer part of \(abt\) gives independent uniform residues modulo \(a,b\). Let \(C_n(z,i)\) count the integers \(0\le j<n\) with \(\lfloor(12j+z)/n\rfloor=i\). The joint law for the positive sign is \(C_b^\mathsf{T}C_a/(12ab)\). For the negative sign reflect the second cell. Since \(C_{n+12}=C_n+1\) entrywise, the deviation from uniform is an array depending on the residues and sign divided by \(ab\). Project by simultaneous translation, reflection, folds and within-class permutations. The projection preserves this formula.

With \(n\) pairs of fixed residue types, a given signed primitive ratio can occur at most \(c\) times. Use the smaller class size across two classes, or the class size minus one inside a class. The former follows from the matching condition, the latter by orienting from smaller to larger magnitude, which excludes the largest as a source. Inside one class the projected law allows the smaller entry first. Use the uniform law and the two smallest products in each signed deviation direction among compatible primitive products through 400 and two unmarked tail entries at 401. Mark a row by its signed ratio, erasing the mark on coincident rows with distinct origins. For any price, a nonpositive direction cannot beat uniform. In a positive direction deleting one marked ratio leaves an upper bound from the remaining choices. Hence with \(k=\max(c,n/2)\) use \(k\) copies of a maximizing law and \(n-k\) copies of the best law of a different mark or no mark. An unmarked best row may fill both slots. When \(n\le c\) use the ordinary envelope. The independent audit checks the payment against direct counts for all compatible small ratios and an allocation of at most \(c\) slots per ratio with unrestricted tail at 401.

Set \(G=3\mathbf1_{\rm hit}-1\). For extra unit pair sums of \(G_iG_j\) over the twelve shifts, use the mean \(24\chi(ab)/(ab)\), where \(\chi\) is the nonprincipal character modulo three. Use the same capacity argument within or between residue classes and within or between the two parities. For each sign separately fill the available slots by descending magnitude through product 150, allowing \(24/151\) in any remaining slot.

For centered triple products over the twelve shifts, omit triples with exactly one unit and multiply bounds for a single mean by twelve times the multiplicity. Use the centered triple estimates of run7n. For three units use upper bound .715 for a possible progression, .310 otherwise, improved to .616 and .180 for an odd triple. Check for a progression among the oriented residues by trying each middle entry. Use 1.2 as a general upper bound. For odd triples the lower bound is −.280 for three units, −.500 otherwise. For other triples use −.600 if the residues rule out a signed sum zero, −1.5 otherwise. Also bound the aggregate for all units and each parity separately. At most \(\lfloor(m-1)^2/4\rfloor\) progressions are possible on \(m\) signed units, by summing the smaller side counts at each middle element in sorted order. When all even units have residue 10, divide them by two and use the odd bounds on this aggregate.

Intersect the individual residue bounds with the following intervals. Regenerate `cmtrip.dat` by sweeping simultaneous endpoints for all distinct primitive triples with maximum below 96, using denominator three times the lcm and outward rounding in thousandths. Try all common factors modulo twelve and fold by individual signs. For the tail use the main draft estimates .535 if a signed double equals a signed sum of the other two modulo twelve, .270 otherwise. For the nonadditive lower bound use −.450, since the nine exceptions in `neg450log` have maximum below 96. Keep −1.5 if additivity is possible. Take the outer endpoints of the table and tail before intersecting.

Write the integer prices divided by \(10^7\) as \(p\). On each state subtract from \(Y/18000\) the price of its stationarity differences, pair labels and centered moments. Take the maximum residual and add the greatest expectation payment for each pair law and moment interval. This bounds the original expectation by linearity. The native loop reconstructs all 43 index columns and all moment columns, checks integer ranges and takes the maximum with integer arithmetic. The remaining expectation payments use exact rational arithmetic. Sample comparisons use the portable implementation, which also intersects rational phase intervals for the second estimate.

#### Replay

The direct audit covered 40 raw lists, 1,536 sampled states, 81 ordered gain tables and 1,768 pair comparisons. The nonunit audit covered 11,664 word and empty-column combinations. The extra price audit checked 320 pair payments with 69,604 small-ratio cases counted with repetitions across groups.

Unpack `w3seven714.zip` in the run7n directory containing `cfix`. This verifier uses Python 3, NumPy and a C++17 compiler. Keep assertions enabled. On macOS run

~~~sh
export OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 15 clang++ -O3 -std=c++17 -fno-modules w3seven714/cmtrip.cpp -o w3seven714-trip
nice -n 15 ./w3seven714-trip > w3seven714-trip.dat
cmp w3seven714-trip.dat w3seven714/cmtrip.dat
nice -n 15 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3seven714/cost12.cpp -o w3seven714/cost12.dylib
nice -n 15 python3 -B w3seven714/fastcheck.py 714
nice -n 15 python3 -B w3seven714/audit12.py 714
nice -n 15 python3 -B w3seven714/auditenergy.py 714
nice -n 15 python3 -B w3seven714/auditgraph.py 714
nice -n 15 python3 -B w3seven714/auditsections.py
nice -n 15 python3 -B w3seven714/auditlaws.py
~~~

The native checker also accepts a half-open range after 714, for example `714 0 8`. Local verification used disjoint ranges whose union was the entire list. For a portable replay replace the cost12 compilation and fastcheck command by `nice -n 15 python3 -B w3seven714/replay12.py 714`.

### Degree nine for the six-unit profile (6,2,3) on twelfths

For (9,6,2,3) the claim is the upper bound one on the mean multiplier score in units of 1000, with the unchanged run7n table for [Berger and Mani, Conjecture 1.2](https://arxiv.org/abs/2304.14167). Use the twelve-translate grids, pair laws with cutoff 400, stationarity identities and centered triple intervals of the preceding argument. Every list uses q. The following lists use the stronger p variant of q, with indices 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15.

Orient frequencies to residues 1 and 7 for odd units, 4 and 10 for even units, 3 for odd nonunits and 6 and 0 for even nonunits, all modulo 12. Common multiplication by 7 interchanges the two odd unit residues, preserves the other labels after reorientation and preserves the score expectation. In particular 3 maps to 9, so negate each such signed frequency to recover label 3. Compute all refined residues after reorientation. Thus at least half of the odd units can be taken to have residue 1. For every such anchor, try both common signs and translate to place the anchor in cell zero. Keep the least unit word after sorting within each class. Nonunit words are independent, with sorting within classes and folding by individual reflection at 0 and 6. The stationarity prices on the grids divided by 2 and 3 keep the original residue labels, so the orbit choices respect these transformations.

For q, use the separate directed unit graphs for targets 4 and 10. Only a signed 1 to 10 edge can give a positive unit pair excess. Each source and each target belongs to at most one such edge in its respective role because magnitudes are distinct. A possible oriented edge requires the correct residues and a cell difference x_target − 10 x_source modulo 12 below ten. Weight it by the number of isolated pair hits. Within each graph take the least of the ordinary unordered total, the sum of best outgoing weights and the sum of best incoming weights. Different target graphs use disjoint pairs in these residues. Also use the extra unit moment inequalities of (9,7,2,6) and the joint mixed estimate of (9,6,2,5). In the latter estimate, each nonunit n = 3k is paired with units alone. Keep the same k modulo 12 and the same cell of k at resolution 36 for all its positive patterns. Its cell reduces to the cell of n at resolution 12. The unique coefficient divisible by three in such a primitive row fixes the common multiplier in magnitude, and hence all partner magnitudes. Maximize the contribution for each row over its eligible subsets, sum and maximize over the shared data, allowing zero and retaining the smaller of this bound and the ordinary one.

For p, charge a negative unit pair excess against the mixed triple that forces it. Read the five positive primitive triples with one coefficient divisible by three from cfix. Their two unit entries, reduced to coprime magnitudes, have respective ratios 1 to 5, 1 to 4, 1 to 10, 2 to 5 and 4 to 5 for rows (1,3,5), (2,3,8), (1,3,10), (3,4,10) and (4,5,6). These ratios are distinct. The pair of actual magnitudes thus fixes the row and scaling and hence the remaining magnitude, so at most one actual mixed triple can claim that pair. The four ratios other than 1 to 10 have pair scores 1500, 1073, 918 and 1500. Before maximizing per primitive row in the mixed bound, deduct 82, 509, 664 or 82 respectively times the number of translates where just that pair hits. A negative net amount may be replaced by zero. This is valid because the estimate otherwise assigns at least the default 1582 to these isolated pairs, the separate directed graphs count only positive excesses, and the nonunit adjustment uses disjoint hit sets. The ratio 1 to 10 receives no deduction. The independent check recomputes the deficits by gcd reduction and a separate lookup in cfix.

The additional q correction concerns only nonunit hit sets. Group the translates by j modulo four. All nonunits have constant hit status within each group, and each unit hits once in each group since the spacing is one third of a turn. Thus there are e(j) in {0,1,2} translates with no unit hit in group j. For each distinct nonunit set of size two or three occurring as a column's entire nonunit hit set, either skip it or choose a compatible positive excess primitive row with order and relative signs. As in (9,4,3,0), join intersecting chosen rows by their signed ratios, rejecting inconsistent ratios and repeated magnitudes within a component. For each normalized integral component vector require the existence of a common multiplier modulo 12 giving the specified signed residues. Test the cells at a common phase using the mesh with denominator the least common multiple of twelve times the absolute primitive slopes, omitting this rejection if the denominator exceeds 18000.

Score all sets internal to one such component at the actual signed ratios, including negative excesses over the default pair score 1582 or triple score zero. The lookup uses sorted primitive absolute values. Use zero excess on every other set. Sum the resulting excess in column j with multiplicity e(j), and maximize the total over the choices. Taking every true positive set with its true signed ratios is among the choices. Indeed each connected component has an actual integral common multiplier since the normalized coefficients have gcd one. Its true phase witnesses the cell test. Every other set outside these components has nonpositive excess and can safely receive zero. This replaces the ordinary nonunit excesses and uses no mixed or unit scores. For the integer score y the rounded value is ceil(3y/2). Multiplication of that value by two thirds followed by rounding down recovers y before applying a new correction. The final rounded score divided by 18000 bounds the twelve-translate score in the required units.

For the additional graph estimates at indices 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, use the pairwise compatibility argument of worker 1 in r11, generalized here to an arbitrary number of units. Start afresh with the scores 3000 for the empty hit set, −3000 for a singleton, 1582 for a pair and zero otherwise, before rounding. For each distinct hit set of size two or three with positive possible excess, skip the set or select a positive primitive row with signed slopes in its index order, the first slope positive. A common integer multiplier must realize the residues modulo twelve. A common phase must realize the cells. It suffices to test one point between consecutive breakpoints of the signed slopes at multiples of one twelfth. The incidence check uses an integer denominator divisible by twelve times every absolute slope and a point half a mesh step to the right of each breakpoint.

For two selected rows meeting at a vertex, cross-multiply to make their slopes agree there. Reject disagreement on any other vertex of their intersection, or two equal absolute slopes on distinct vertices. Divide by the common gcd and apply the two common-multiplier and common-phase tests to the union. For a selected row alone or a merged pair, charge the deficit below 1582 of every pair of slopes in it, using the gcd-reduced absolute ratio, times the number of translates with exactly this pair hit. Pay a deficit at most once per actual pair, using its first imposition in the scan in order of first occurrence of the selected hit sets. In each extension the earlier rows are tested in that order, followed by the new row alone. For an inconsistent selection surviving the pair tests this order is just a convention. For the actual positive rows every test succeeds and every imposed ratio is true. Their score therefore bounds the actual score above, as all uncharged deficits have been dropped. Take the maximum including the empty selection, pruning only with the sum of the remaining largest nonnegative contributions, and take the minimum with p. There is no addition of charges from the two methods. The independent scalar version checks the phase condition by intersecting rational intervals, ignoring endpoints of measure zero, and compares against the native values on samples of each list.

At indices 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 also use the following refinements of worker 1's r11 bounds. For a group of n pairs of fixed residue types, a particular signed primitive ratio occurs at most c times, with c the smaller class size for two distinct classes, or the class size minus one for a single class. Indeed it gives a matching across the two classes or a union of paths ordered by magnitude inside a class. In the latter case order the two primitive entries by magnitude. Sign reversal and exchange in a common class preserve the projected pair law.

Group the pair laws by their projected direction from the uniform law. For each signed direction keep the first two candidates ordered by increasing primitive product, inserting two unmarked tail candidates at product 401. Include the unmarked uniform law. Mark a row by its signed ratio, removing the mark if more than one possibility gives the row. For any linear price, the best available expectation is at most the largest candidate value. After deleting one marked ratio it is at most the largest remaining value. These assertions follow from the pair formula, since a direction of nonpositive price cannot improve on uniform and a deletion removes at most one product in a given direction. If the first maximizing row is marked, at most c actual pairs can use its ratio. Hence for k equal to the maximum of c and n/2, use k copies of the maximizing row and n−k copies of the best row with a different mark or no mark. An unmarked maximizer may be used twice. The verifier takes the maximum over the indicated ordered choices. If n≤c the old pair envelope suffices.

For triples, regenerate cmtrip.dat by the simultaneous endpoint sweep in cmtrip.cpp on primitive positive distinct entries with largest entry below 96. Its 84 residue classes include common factors divisible by three. For each sorted triple and each common factor modulo twelve, reduce the residues by individual sign to the seven labels and update the extrema of the centered integral times 1000 with outward integer rounding. The denominator is three times the lcm, at most three times 95 cubed. The integrand has absolute value at most eight. Beyond this table the centered triple estimate in the main draft gives upper bounds 535 in the possible resonant case and 270 otherwise, in the same units. The nonadditive lower bound is −450 since all nine exceptions in neg450log have largest entry below 96. Use −1500 if additivity is possible. The residue tests retain both relative signs for resonance and all choices of the negative term or no negative term for additivity. A true relation passes these tests even before dividing out a gcd. Combine the table and tail by their outer endpoints, intersect with the old bounds and multiply by the number of triples and twelve shifts.


The lifted lists have indices 1, 3, 5, 7, 9, 10, 11, 12, 13 and 15. The remaining six use the preceding bounds directly.

At the ten indicated lifted lists, write the signed frequencies in the last three positions as 3m₀, 3m₁, 3m₂. Put dᵢ = mᵢ mod 3. The first two of these three signed residues before division are 3,3. The last is 0 or 6. A change of sign on that last frequency preserves its label. For the first two positions the signs have already been oriented to give residue 3.

Classify (d₀,d₁) according as both vanish, exactly one vanishes, both are equal and nonzero, or both are nonzero and opposite. Number these four possibilities from 0 through 3. The branch number is twice this number plus the indicator that d₂ is nonzero. A string of decimal digits groups the listed branches, with a letter suffix for a refinement. In branches 2 and 3 put the vanishing entry first. The letters a and b distinguish values 1 and 2 of the other entry. In branch 5 the same letters distinguish the common value. In 7d order the pair as (1,2). The choices use the fixed frequencies alone. Where the two entries receive different roles, keep the two cells in this order and retain both labels in the stationarity classes. The marker 15 in place of the second 3 changes only the label, since 15 and 3 agree modulo 12, 6 and 4. This gives 12·12·6 rather than 78·6 nonunit words. Elsewhere sorting the two cells is allowed. All pair prices and centered moments still use the original residues. In a marked word with the first odd cell larger than the second, the lookup for the additional q correction returns zero, since it was filled only for sorted words. This falls back to the separate positive allowances on the pure nonunit hit sets and remains an upper bound. Any simultaneous reflection of the cells reverses time and leaves the signed frequencies fixed. When folding the last cell one may need to negate d₂. Every retained domain allows this. The coverage test enumerates all 27 triples d, allowing the two odd entries to be exchanged, and both truth values of the extra condition below.

For each lift attach a price to the class of the three nonunit cells under translation by their signed residues modulo twelve, common reflection, the allowed permutation and reflection of the last cell. On translating time by 1/9 their cell vector x changes to x+4d modulo twelve. Thus the price expectation is its mean over triples x, x+4d, x+8d, integrated over x with its actual distribution. Charge at most the largest of these three-point averages over all starting cells and permitted d, with multiplicity. No independence assumption on the other six cells is needed. The code uses one class indicator per state.

For a primitive row containing a unit, the common multiplier is prime to three. Its nonunit coefficients are divisible by three. Divide these coefficients alone by three before comparing the corresponding products with mᵢ. In a pure nonunit row divide the common multiplier by three, which is possible by primitivity. Each mᵢ is determined modulo four by the original residue and modulo three by dᵢ. Test all common multipliers after this division modulo twelve and retain the resulting mask of possible d. Intersect all masks in the graph recursion. The actual d passes all true rows, with the signs and ordering used at this state. As a separate check, enumerate the original multipliers modulo 36.

In branches marked hf also restrict primitive pairs of product at most 400. For each pair of labels allow all ordered pairs of indices with those labels, both orders if equal. Unit entries must give the correct residues modulo twelve. A nonunit must give 3mᵢ modulo 36 for some shared d in the branch. Test the common multiplier modulo 36. These necessary conditions only delete impossible signed ratios. Use the same two-candidate envelope and multiplicity bound as before, with the unrestricted tail at 401. For the pure nonunit centered triple divide the three frequencies by three, preserving its mean by the measure-preserving dilation of the circle. Use the table and the large-entry bounds with the new residues modulo twelve, including the tests for additivity and resonance. Take the outer endpoints over the admissible d and intersect with the old interval.

Where the suffix in or out occurs the final residue is 6. Split on whether the even nonunit magnitude equals ten times one of the two odd nonunit magnitudes. This is the only possible nonunit pair of ratio 1 to 10, by parity. There is at most one such pair since the odd magnitudes are distinct. In the out branch suppress those positive pair rows. For each of the two pairs of type (3,6), omit the ordered ratio (1,±10) from the small-product hull and use the ordinary one-pair envelope. In the in branch use one copy of this envelope plus one exact distribution. The distribution is obtained on 120 equal subintervals for signed slopes (1,10). A sign change on the second slope has no effect on the projected class.

For the in branch also start the compatibility test with an already imposed primitive pair. Allow each odd position and each sign of 10. With positive sign its cell requirement is (x₈−10xⱼ) mod 12 < 10 for j=6 or 7, using zero-based indexing. Indeed, if the phase of the odd frequency in cell units is xⱼ+u with 0≤u<1, then the other cell differs from 10xⱼ by floor(10u) modulo twelve. For negative sign replace x₈ by 11−x₈ away from endpoints. Intersect the domain with that pair's mask. Require every row selected later to pass the joint checks with this pair as well as the other selected rows. Placing the pair at the start gives no score increment. If the pair itself occurs as an isolated hit set its positive excess is still available in the ordinary scan. The actual pair, followed by all true positive rows, passes every test. A deficit imposed through the initial pair is still counted at most once. Taking zero as a floor for the maximized excess is harmless, including on cells inconsistent with every initial pair. The scalar tests enumerate the initial cells independently by subdivision of the phase interval.

#### Reproduction record

Each row lists disjoint cases of a lifted list. The branch label is followed by hf when the restricted pair and triple envelopes are used.

| List | Branches | State evaluations | Largest rational bound |
| ---: | --- | ---: | ---: |
| 1 | 01, 23, 4567 | 9,939,600 | 3568682197541/3570000000000 |
| 3 | 01, 23, 46, 5, 7 | 38,840,256 | 765670625600443/765765000000000 |
| 5 | 01, 46, 5a (hf), 5bout (hf), 5bin (hf), 7d (hf), 2 (hf), 3a (hf), 3b (hf) | 82,280,016 | 36124032429528067/36126090000000000 |
| 7 | 01, 23, 46, 5, 7 | 15,108,192 | 85307856037/85312500000 |
| 9 | 01, 23, 4567 | 25,552,800 | 23177813475767/23205000000000 |
| 10 | 01, 23, 4567 | 65,707,200 | 30009562097429/30030000000000 |
| 11 | 01 (hf), 46, 5a (hf), 5bout (hf), 5bin (hf), 7dout (hf), 7din (hf), 2 (hf), 3a (hf), 3bout (hf), 3bin (hf) | 274,656,096 | 4926001686055423/4926285000000000 |
| 12 | 01, 23, 4567 | 65,707,200 | 175914316601/175957031250 |
| 13 | 01 (hf), 46, 5a (hf), 5bout (hf), 5bin (hf), 2 (hf), 7dout (hf), 7din (hf), 3a (hf), 3bout (hf), 3bin (hf) | 274,656,096 | 12282346388326181/12282870600000000 |
| 15 | 01, 23, 46, 5, 7 | 38,840,256 | 89328002537/89375000000 |

The 64 exact checks on 16 lists cover 131,822,496 ordinary grid states, or 923,031,216 state evaluations counting the marked classes and repetitions. The largest upper bound is 12282346388326181/12282870600000000 at list 13. Every bound is strictly below one. This proves the required multiplier estimate only for this profile, conditional on the estimates used from the main draft.

The local checks ran in parts, separating the two choices of whether to mark the odd cells on indices 11 and 13. The combined script makes the same checks in list order. The native routines compare samples with scalar computations and evaluate residuals in signed 64-bit arithmetic with range checks. The envelopes and final comparisons use rational arithmetic. The lift audit independently checked 4,418 three-point distributions, 3,840 samples for the marked stationarity classes and 37,531 small primitive pair cases against the restricted price charges. The additional direct test selected 2,880 signed frequency lists and rational phases, of which 1,480 had a tenfold nonunit pair. For each it recomputed the twelve scores by reducing the actual frequencies by their gcd. The ordinary sample audit compared 1,768 pair laws, 1,024 states and 81 ordered tables, and checked coverage of the 32 raw lists. The separate nonunit audit used 75,816 word and empty-count combinations. Independently, the count for each list was checked by Burnside’s lemma. For each of twelve translations and each reflection choice, a fixed multiset in a unit class has constant occupancy along each cell cycle. A cycle of length r contributes a factor 1/(1−x^r). Extract the coefficient for the class size, multiply over unit classes, average over the 24 choices and multiply by the ordinary nonunit multiset count. The exhaustive residual maxima establish the numerical bounds. Sampling provides additional implementation checks.

Unpack w3ci.zip over run7n. From the directory containing cfix and allpt6.py on macOS, use the following commands with assertions enabled.

~~~
export OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
nice -n 15 clang++ -O3 -std=c++17 -fno-modules w3ci/cmtrip.cpp -o w3ci-trip
nice -n 15 ./w3ci-trip > w3ci-generated.dat
cmp w3ci-generated.dat w3ci/cmtrip.dat
nice -n 15 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ci/cost12.cpp -o w3ci/cost12.dylib
nice -n 15 clang++ -O3 -std=c++17 -fno-modules -dynamiclib w3ci/lift.cpp -o w3ci/lift.dylib
nice -n 15 python3 -B w3ci/audit12.py 623
nice -n 15 python3 -B w3ci/auditenergy.py 623
nice -n 15 python3 -B w3ci/auditgraph.py 623
nice -n 15 python3 -B w3ci/audittrue.py
nice -n 15 python3 -B w3ci/auditcount.py
nice -n 15 python3 -B w3ci/auditlift.py 1 3 5 7 9 10 11 12 13 15
for i in {0..15}
do
  nice -n 15 python3 -B w3ci/check623.py "$i" || break
done
~~~

Check that all sixteen distinct result lines appear. Calling check623.py with no arguments also aggregates them. The older standalone fastcheck.py does not interpret the lift entries.
