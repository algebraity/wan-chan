# Strong local plane conditions admit all six profiles

All six ordered13-live profiles have explicit local models satisfying all128
actual restricted coefficients, the live13/point8 floors and every added
weight8/weight9 radical-orientation condition. Thus these local conditions
alone cannot establish a live14 bound. The global tensor-rank interval remains
18–19; none of these models is a bracket decomposition.

The [coverage and normalization proof](../../../proofs/sl3_F_2/plane65_colored_live13_query/README.md)
describes the necessary conditions. The
[exact candidates](../../../proofs/sl3_F_2/plane65_colored_live13_query/relaxation_certificate.json)
are generated from rank-three matrix factorizations in the plane's adapted
basis. The [encoder](../../../code/sl3_F_2/plane65_colored_live13_query.py) fixes
the normalized radical patterns, with254 or256 free factor bits.

The root's [RAM clause verification](constructed_relaxations.json) fixes every
raw bit in each candidate, checks every clause, decodes the model and checks
all128 coefficients and orientation conditions again. All six pass. Start/stop
times, exact counts and source/tool hashes are recorded per case. These are
positive local satisfiability results, not negative proofs or rank claims.

The candidates fail other global contraction/pencil bounds. The
[fixed-inside repair argument](../../../proofs/sl3_F_2/plane13_fixed_inside_repair/README.md)
also excludes repair by changing only their five outside terms. That statement
is conditional on these particular inside factors and does not exclude every
13-live decomposition. Further progress requires global constraints or a
different inside factorization.
