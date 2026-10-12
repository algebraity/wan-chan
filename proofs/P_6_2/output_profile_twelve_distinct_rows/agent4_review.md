The [stronger analytic proof](proof.md) uses the actual output-profile
inequalities and the injective eight-dimensional evaluation code. It continues
to permit zero rows and arbitrary multiplicities. The singleton-syndrome
argument rules out the smaller cases and treats every eleven-row case.
Two doubled classes cannot have their sum occupied: four distinct weight-three
preimages would violate the appropriate two-dimensional coset bound. Without a
triple class this limits the singleton count to eight. A triple class excludes
both members of each of the three opposite syndrome pairs; nine singletons
then force four line-free classes of sizes 3,2,2,2. Their 24 distinct
weight-four preimages lie in one actual five-dimensional coset with at most
21 allowed labels, a contradiction.

The independent [verifier](independent_verify.py) binds the immutable original
255 lower numbers and new certificate, checks all 20 actual spaces, 1,128 saved
cosets and 5,120 memberships, and independently evaluates every one of the 256
translates for every space. [Its record](agent4_review.json) also enumerates all
16,384 seven-point class-size configurations under the two proved line rules.
The only configurations with at least nine singletons are the 28 choices of
a four-point cap and its one triple class, exactly as required by the proof.
The six-, four-, three- and twenty-four-vector coset differences are checked
in their actual selected coordinate positions.

The stated sorted-profile extension preserves all old rows, DAG states and
comparators. Its 12 exact equality states yield at most one adjacent equality;
the specified addition has 24 variables, 150 clauses and 360 signed literals.
All 4,096 equality-flag patterns were checked against the 66 binary exclusions.
Generic Lean closure and binding of the concrete extension remain separate
requirements. This review supplies no profile infeasibility or exact tensor-rank
claim, and no ordinary-rank minimality premise is introduced.
