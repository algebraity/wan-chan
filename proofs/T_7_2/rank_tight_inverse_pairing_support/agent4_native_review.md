# Independent inverse-pairing proof and numeric packet precheck

The [arbitrary-length argument](proof.md) is sound. For each actual
invertible odd-output query `32,34,40,42`, an ordinary residual formula
needs at least six active dyads. If an active dyad has zero scalar
`vᵀ Kq⁻¹ u`, its active support must be at least seven. An alleged
six-dyad formula is rank tight. Its columns are independent, and expanding
the identity through the invertible slice gives `C*Kq⁻¹*B=I`; the
constituent diagonal pairing must be one, contradicting the zero pairing.
The two input families remain independent and arbitrary, with zero and
repeated factors permitted. This universal argument is not a finite
unsuccessful search.

The [read-only independent checker](verify_pairing_literals.py) builds
each actual six-by-six slice from the natural condition `i+j<7` and the
actual query mask. It checks both multiplication orders of all four dense
inverses and of the exact retained minors, recomputes each rank as six,
and checks the pairing expression on every six-bit input pair for each
query. The expressions are `p5`, `p5+p9`, `p5+p7+p9`, and `p5+p7` in
query order `32,34,40,42`. Here `pd` is the full degree-`d` product
coefficient of the two six-coordinate input covectors. Degrees seven and
nine are input-product features; they are not high retained output
coordinates of T7. The [finite receipt](agent4_native_verification.json)
records 576 two-order inverse entries and 16,384 actual pairing identities.

The exact numeric packet reuses twelve existing input-product gates per
tail, 180 distinct gates in all. Their closed index is
`358+49*(s+2)+7*i+j`. The checker independently reconstructs the entire
original 41,258-clause baseline in RAM and verifies its exact DIMACS digest
`d67e71b46a6c3538e5dec7675b15ee2fef21e5854252420e1f665158769ae734`.
For every reused gate it compares the three actual ordered definition
clauses with the actual first and second input primary IDs. It invokes
only the frozen independent baseline and DIMACS functions; no native
protocol, checker binary, compiler, solver or replay runs.

Allocation starts at 12,646. Feature parity chains occupy 75, 45 and 15
states in degree order five, seven and nine, each tail in ascending order.
Their lengths are five, three and one, respectively. Three new pairing
flags per tail occupy blocks in query order `34,42,40`. Four blocks of
fifteen active-and-zero-pairing flags use query order `32,34,40,42`, followed
by four existential triggers. The resulting 244 new variables are exactly
`12646,...,12889`, each defined once with earlier dependencies. Their
definitions comprise 964 clauses and 2,764 literals. All XOR signs,
AND-with-negation signs, OR signs, allocation blocks and row order are
independently reconstructed and compared with the pure nine-field
[public certificate](packet_literal_certificate.json) and the exact
original unapproved candidate bytes.

Each query reuses its original output parity: degree-five output bit for
query 32 and unchanged coupling flags for queries 34, 40 and 42. The checker
reconstructs their 180 preceding parity-definition clauses from the frozen
coupling certificate. It checks the new gate truth tables, constructs 128
full fifteen-tail definition assignments, checks all definition clauses,
and rejects each of the 244 individually flipped new flags in the first
assignment. These are models of auxiliary definitions only; they do not
claim a T7 coefficient formula or a satisfying production assignment.

After definitions, every query receives all 3,003 lexicographic ten-tail
positive clauses, expressing support at least six. Every query then
receives all 5,005 lexicographic nine-tail clauses guarded by its negative
new existential trigger, expressing support at least seven when triggered.
The complete packet has 32,996 clauses and 323,084 literals and changes the
allocation from 12,645 to 12,889. All four query flag patterns and both
guard values are checked, with explicit false-subset witnesses whenever
a threshold fails.

The new trigger means an active constituent has zero inverse pairing.
The old alternating trigger means an active constituent has equal input
covectors. Equal covectors have zero odd product features, so the old
trigger implies the new one for these four queries. The predicates are
different: query 32, input covectors with masks one and two, and active
output mask 32 give zero pairing with unequal inputs. The old equality
tests, existential triggers and all 293 coupling flags retain their exact
values; no old flag is reassigned or reinterpreted.

This is the independent analytic and complete numeric precheck. Native
identities corroborate the actual tensors and gates, while the universal
proof is reviewed mathematically above. A final production binding still
requires the actual closed joint Lean endpoint retaining all eleven prior
packets, the same baseline input-product gates and existing output flags,
authenticated original successful compiler objects and manifests, and the
fresh complete Root gate. This receipt claims no production insertion,
solver conclusion, replay, or rank boundary for the full T7 tensor.
