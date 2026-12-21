# Prepared conditional central-space capacity guards

For each of the84 middle-class centered SEM three-spaces E with center x, an ordinary full expression with selected point weight five has at least eleven selected factors nonzero on E. Restricting the original terms to E proves this directly from the [complete local center-profile theorem](../semisimple_central_hyperplane_ten_center_profiles_F2/README.md). A nonzero original selected factor may disappear on E; the count explicitly uses the restrictions.

The [emitter](../../../code/sl3_F_2/central_ten_center_capacity18.py) prepares252 guards, one for each physical centered space and selected mode. Its positive counter clause is

`inactive_at_x >= r-4 OR active_at_x >= 6 OR live_on_E >= 11`.

For an r-term expression, the first two alternatives mean precisely that the point weight is not five. Every gate uses only the original raw factor bits or new suffix variables. No old auxiliary counter literal is guessed or reused. The mode-major point counters precede the mode-major centered-space live counters. Three full basis evaluations and their OR define each term's E activity.

The standalone preparation builds all clauses in memory and writes only metadata, source hashes and controls. It does not write CNF or solver histories, change the admitted manifest or update running solvers. Nine synthetic intended extensions check positive and negative guard truths across all modes. A further genuine nineteen-term control verifies all512 trace-bracket coefficients and all252 guards at nineteen slots. These circuit controls are distinct from the mathematical necessity proof; a failed synthetic intended guard is not an UNSAT claim.

The actual Lean count theorem, complete CNF model bridge, independent whole-byte audit and root admission remain pending. No production or new global rank claim is made; the certified interval is18–19.
