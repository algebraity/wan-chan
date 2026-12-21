# Actual finite leaves and support-transfer interfaces

[NumericMaps.lean](NumericMaps.lean) interprets saved columns as actual
seven-dimensional matrices. Its sparse natural coefficient sum reduces
the actual truncated-product tensor, and a Boolean acceptance result implies
the full tensor preservation identity. [Its audit](numeric_map_verification.json)
checks the generic soundness proof, rather than assuming a native evaluator.

[NumericNodes.lean](NumericNodes.lean) decodes each saved basis array and
uses explicit parent coordinates for a child column. `EdgeEquations` states
both the kernel-dot equation and the actual transported-vector equation.
`coverOfEquations` combines these equations with an actual checked isotopy.
The averaging and injectivity adapters enumerate every positive coordinate
covector. [The definitions audit](finite_definitions_verification.json)
checks these interfaces, [SquareLeaves.lean](SquareLeaves.lean), and all
literal support/map/coordinate modules. The latter are exact exports of the
[original certificate](../../../proofs/T_7_2/rank_16_lower_bound/certificate.json)
and [additive containment witnesses](../../../proofs/T_7_2/rank_16_lower_bound/edge_containment.md).

[LeafChecks.lean](LeafChecks.lean) has thirty actual universal plane-support
theorems, all accepted by the [leaf audit](leaf_verification.json). Twenty
use the three actual point contractions and exact plane counting. Ten check
actual reduced slice identities, the square-zero matrix identity and a saved
invertible minor. The generic pencil theorem applies to the basis change
from slices `I,N` to `I,I+N`; its support predicate is unchanged. Every inverse
column is decoded in its original column orientation.

All audits pin the Lean and mathlib versions, retain actual before-command
input tuples, and rehash source and objects after the command. Only standard
axioms occur. These leaf and interface checks do not close the complete
200-node argument: all actual isotopy identities, all edge equations and
the full postorder rule assembly must also be accepted before a rank bound
is inferred.
