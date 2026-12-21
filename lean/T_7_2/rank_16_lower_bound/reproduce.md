# Reproduce the internal ordinary lower bound

Use Lean 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`,
and mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`.
All mathematical and literal inputs are public repository files.

From the repository root, choose a new empty build and audit destination:

```sh
python3 code/T_7_2/verify_formalizations.py \
  --target T_7_2/rank_16_lower_bound/EndpointTypes.lean \
  --lean /path/to/lean-4.34.1-linux/bin/lean \
  --mathlib /path/to/mathlib \
  --build .work/reproduce_T7_lower16/olean \
  --output .work/reproduce_T7_lower16/verification.json
```

With no `--reuse-audit`, this checks the whole public project closure from
source, including the actual finite map identities, containment equations,
plane leaves and node rules. It does not require retained private objects.
Each compiler command fixes its actual imported source/object tuples before
execution and rehashes them afterwards. The checker rejects nonstandard
axioms. The four explicit `@` aliases in `EndpointTypes.lean` check the
unconditional universal coefficient, genuine quotient and arbitrary
quotient-functional lower bounds and the exclusion of lengths at most
fifteen.

The public native certificate verifiers provide separate corroboration:

```sh
python3 proofs/T_7_2/rank_16_lower_bound/verify.py
python3 proofs/T_7_2/rank_16_lower_bound/verify_independent.py
python3 proofs/T_7_2/rank_16_lower_bound/verify_edge_coordinates.py
```

Their successful output is not a premise of a Lean theorem. This reproduction
does not prove that the ordinary rank equals seventeen or eighteen, or make
a SAT/UNSAT claim about the live length-seventeen search.
