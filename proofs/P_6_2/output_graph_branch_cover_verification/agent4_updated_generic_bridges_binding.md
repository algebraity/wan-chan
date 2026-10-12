The [binding record](agent4_updated_generic_bridges_binding.json), reproduced by
`python3 -B proofs/P_6_2/output_graph_branch_cover_verification/bind_updated_generic_bridges.py`,
authenticates the 281-source conditional branch closure, the 131-source syndrome
closure, the 128-source heavy-shape predicate closure and the raw-choice cardinality
theorem. All 301 distinct source/object records and their project-local imports
match the successful audits; reported axioms are standard Lean axioms.

The branch interface carries the actual span and stabilizer meanings from the
root through checked child transitions. Its local-cover premise applies only to
nodes satisfying that carried invariant. Exact descriptor covers, all concrete
rows, transitions, fixed masks and root values remain explicit premises.

The heavy predicate checks each record and strict ordering inside each block.
Complete frame coverage also requires crossing-block ordering and the exact
domain cardinality. The raw-choice theorem similarly derives coverage from
injection and equal finite cardinalities. These abstract closures do not establish
acceptance of every literal record or the ordinary rank conclusion.
