# Arbitrary compatible centralizer algorithms

This query searches all13-term algorithms for the concise4×7×7 flag-centralizer
restriction, together with112 necessary diagonal-compatibility equations for
a possible13+5 extension. A compatible algorithm is not yet an18-term bracket
decomposition. The universal connection of a negative query result to actual
18-term decompositions awaits Lean; no new unrestricted bound is asserted here.
The current certified interval is18–19.

The [positive control](control/status.json) fixes the known actual centralizer
algorithm and59 auxiliary bits, using a deterministic compatible custom
right-hand side for the112 equations. It passed every CNF clause, all196
restriction coefficients and all112 custom equations in0.154 seconds, from
2026-10-13 20:27:41.593345 through20:27:41.757898 UTC. The control formula
had32,155 variables and94,642 clauses.

The [actual query](actual/status.json) started at20:27:47.212369 UTC with
32,155 variables and94,349 clauses and a1,800-second solver limit. Its proof
was streamed through independent verification in RAM. It returned SAT in
26.183 seconds, stopping at20:28:13.405648 UTC. Every clause, all196 restriction
coefficients and all112 actual compatibility equations passed. The
[compatible algorithm](actual/compatible_algorithm.json) is retained. Counts,
times, formula/tool hashes and process IDs
are in the linked audit.

The [specification](../../../proofs/sl3_F_2/centralizer13_diagonal_search/README.md)
states the necessary conditions and outstanding formal implications. The
[encoder](../../../code/sl3_F_2/centralizer13_compatible.py) leaves the centralizer
algorithm free, adds52 first-factor extension bits and7 common-difference bits,
and imposes no first-flag weight bound. The
[driver](../../../code/sl3_F_2/run_centralizer13_compatible.py) checks every SAT
clause and all308 mathematical equations before retaining a candidate.

The compatible algorithm still cannot be extended by the specified five
terms. A [full glue query with free first-factor extensions](glue_free/status.json)
was RAM-LRAT refuted in0.102 seconds, with3,251 variables and11,187 clauses,
from20:30:49.460742 through20:30:49.569658 UTC.
[Fixing the52 compatible extension bits](glue_fixed/status.json) was also
refuted in0.102 seconds, with3,251 variables and11,239 clauses, from
20:30:50.127858 through20:30:50.236872 UTC. Both solver exits were20 and both
checker exits were0 with `VERIFIED`. These conditional refutations demonstrate
that diagonal compatibility alone is insufficient; stronger residual-matrix
compatibility is being examined. No new unrestricted rank claim follows.
