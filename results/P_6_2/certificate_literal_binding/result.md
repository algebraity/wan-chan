# Exact literal certificate binding

An independent restricted parser compares every literal constructor field in three Lean data modules with its saved mathematical certificate. It checks 135,960 integer fields in [the original support data](../../../lean/P_6_2/support_averaging_lower_bound/Data.lean), 14,928 in [the additive three-space data](../../../lean/P_6_2/three_space_point_count_strengthening/Data.lean), and 41,229 in [the quotient-output data](../../../lean/P_6_2/output_quotient_tail_support/Data.lean). Exact array order, nested references, inclusion rows, inverse rows, and witness tags all agree. Constructor return-field order is checked separately, and each source module authenticates its matching JSON certificate.

[The verification record](verification.json) gives each exact source hash, complete array scopes, parsed-value hashes and check timestamps. [The reproducible checker](../../../code/P_6_2/verify_certificate_literals.py) accepts only integer/list literals and the declared constructors; it does not evaluate arbitrary Lean expressions or import a discovery generator.

Run `python3 code/P_6_2/verify_certificate_literals.py` from the repository root. This check establishes saved-data equality. It compiles no Lean theorem, proves no generic support or tensor bridge, approves no Boolean emitter, and establishes no rank consequence.
