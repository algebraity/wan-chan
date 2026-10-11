# Semantic correspondence of the direct hyperplane lower bound

Status: the complete closed chain passed Lean kernel verification. The
source/object bindings and printed standard-axiom audits are recorded in
`../rank_12_lower_bound/verification.json`.

The final theorem is `TanukiC62.HyperplaneCertificate.no_h_seven` in
`LowerBound.lean`: no ordinary seven-term coefficient formula exists for
H×B→B, where B is F4[epsilon]/epsilon² over F2 and
H=span_F2(1,theta,theta epsilon). Verification of the entire closed chain is
recorded in `../rank_12_lower_bound/verification.json`. The matching complete
analytic proof and all seven certificates are in
`proofs/C_6_2/local_hyperplane_rank_8_direct`.

## Actual scalar field, basis and ordinary formulas

The scalar field is the actual `ZMod 2` used by the cyclic quotient
formalization. `LocalGeneric.Vector n` is `Fin n → F2`, and `Exact t u v w`
asserts every tensor coefficient identity
sum_s u_s(i)v_s(j)w_s(k)=t(i,j,k). These are unrestricted independent first
covectors, second covectors, and output vectors. Zero entries and repeated
summands are initially allowed. Coefficient comparison on basis inputs is
exactly the ordinary bilinear tensor decomposition condition; linear
extension gives its formula on every input pair.

`Native.lean` uses the ordered B basis (1,theta,epsilon,theta epsilon), with
four multiplication slice column-mask lists
[1,2,4,8], [2,3,8,12], [4,8,0,0], [8,12,0,0]. These express theta²=theta+1,
epsilon²=0 and commutative multiplication in that basis. `hIndex=[0,1,3]`
restricts the first input to the stated ordered basis of H. `hTensor` is
therefore the ordinary 3×4×4 restricted multiplication tensor, with neither
input treated as F4-linear. In the final cyclic proof, the separately checked
mutually inverse six-dimensional coordinate matrices identify this native B
block with the actual polynomial quotient, so the native table is not an
unproved replacement for the requested algebra.

## Complete input-profile classification

For an H input `a`, `matrix hTensor a` is its actual 4×4 multiplication
contraction: row k and column j give its output coordinate k on right basis
input j. `Generic.active_rank_bound` factors this matrix through precisely the
summands with first evaluation one and bounds its rank by their number.
`Native.h_rank_lower` checks explicit field inverses for the six unit inputs
and an invertible 2×2 minor for the radical input. Its lower profile is exactly
[0,4,4,4,2,4,4,4]. No estimated numerical matrix ranks are assumed.

Every first covector has a complete three-bit mask representation. The
separate `local_hyperplane_profiles` proof converts the active counts into
binary code weights, classifies all multiplicities for length at most seven,
and reindexes whole summands by a genuine permutation. It includes repeated
forms and proves coefficient invariance. Thus every hypothetical seven-term
formula reaches exactly one of the seven canonical lists used in `Data.lean`.
The result makes no assertion that the two input covectors are equal.

## Necessary output normalization and exhaustive coverage

Each profile has a specified unit with exactly four active first forms.
`Support.lean` checks both the ordered support and its injectivity. The
contraction has an explicit right inverse. `Normalization.active_factor`
factors it through these four actual output columns. Consequently their
square matrix S has a two-sided inverse. Set M=S⁻¹ and V=M W, where W contains
all seven output columns. The chosen four V columns become exactly the four
standard basis vectors. The inverse M has `NoKernel` because S M=1.

Every other listed unit with exactly four active terms also has four output
columns forming a basis after this same normalization. This gives the
necessary `basisValid` premise: no nonzero four-bit coefficient vector lies
in the kernel of any such four-column matrix. The exceptional unit with six
active terms is not subjected to a four-column condition. Second forms remain
arbitrary.

There are three remaining V columns. `OutputEncoding.output_encoding` chooses
complete four-bit representations of those actual field vectors and encodes
the triple as one `Fin 4096`. Its proof checks the partition of all seven
column positions into four fixed and three free positions. Zero free columns
are permitted. `PackedCoverage.packed_product_bridge` identifies each field
matrix-vector product exactly with the four selected output masks' XOR.
`basisValid_implies_packed` transfers the necessary field condition to the
integer check; no unproved converse is needed. Seven separate kernel
declarations check the profiles to bound reduction-cache memory.
`Finite.coverage` checks every one of these 4096 triples for
each of the seven profiles: every triple satisfying the necessary basis
conditions occurs in the explicit 904-case data. The six unit-extra profiles
have 144 cases each and the simplex profile has 40. Coverage is conditional
only on a premise proved necessary for every actual formula; no search
heuristic or additional normal-form assumption is used.

## Exact equation certificates and contradiction

The target after output normalization is M times each native slice A_i.
`Normalization.normalized_entries` proves this directly from the actual
formula; it does not assert that an arbitrary output matrix fixes the target.
`normalizedEquations` states the resulting three slice equations with
arbitrary second-form matrix G. Stack V times the three first-coefficient
diagonals into K. Row z=4i+r is slice i, normalized output row r.

For each of the 904 cases, `Finite.left_relations` checks the five explicit
left relations q K=0 in the actual scalar field. Its rowwise implementation
in `LeftRelations.lean` checks the parity of the twelve Boolean triple
products, proves that their natural-number sum casts to the exact field
sum, and uses even parity to obtain zero in `ZMod 2`. Checked table length and
record membership transfer the row traversal to every `Fin 904` case.
Therefore every equation
of an exact formula implies q times the stacked M A_i is zero. Expanding this
expression gives the coefficient of M(r,s) as
sum_i q(4i+r) A_i(s,c). Equation index e=4q+c orders the five relations and
four right-input columns. `Finite.coefficients_checked` verifies every such
field coefficient against its stored sixteen-bit mask. Matrix-entry bit
index 4r+s agrees with `flatten M`.

The coefficient implementation checks 156 explicit relation-mask rows in
`CoefficientChecks.lean`, in ten bounded groups. Each row checks all four
right-input columns and all sixteen entries of the unknown matrix. A separate
integer/list check proves that each of the five relation masks and its four
consecutive equation masks in every actual certificate record occurs among
these checked rows. `Coefficients.lean` uses record membership, constructive
finite-list indexing, and e=4*(e/4)+e%4 to recover the exact per-case field
statement. Correctness of the deduplication procedure is not assumed.

The eight certificate selectors specify XOR combinations of these twenty
necessary equations. `Finite.combinations_checked` verifies that their XORs
are singleton masks at indices [2,3,6,7,10,11,14,15]. The rowwise integer
check in `Combinations.lean` traverses each stored tuple once, tests all eight
selectors, and transfers the result back to every indexed record through
checked length and membership. Its selected equation list is definitionally
the original list, in the original order. The generic field/bit-mask
bridge proves that mask XOR is field addition and that a fold of selected
zero equations is zero. Thus `Relations.radical_columns` proves M(r,2)=0 and
M(r,3)=0 for every row r. These are the two native radical source columns.
In particular M sends the nonzero epsilon vector (mask four) to zero, which
contradicts its proved `NoKernel`. The final theorem applies this contradiction
to the canonical reordering of every actual seven-term formula.

No nullspace completeness theorem, numerical rank computation, floating-point
optimization, or literature statement is a premise. The stored relations and
selectors are only witnesses of necessary field equations; all their asserted
identities and exhaustive coverage are checked by the Lean kernel.

## Verification scope and trust boundary

The environment is Lean 4.34.1 and mathlib commit
d13f23b723b8a846827a245b89c10fc7d3f11612. Finite statements use ordinary
kernel `decide`, including its `+kernel` mode; symbolic statements use
ordinary proof terms. The `+kernel` mode sends the same decision proof directly
to the kernel, avoiding a duplicate elaborator reduction; it uses no native
decision oracle. Successful
closed-theorem axiom audits contain only `propext`, `Classical.choice`, and
`Quot.sound`, with no custom axioms, `sorry`, or `native_decide`.

`Data.lean` contains the explicit data reconstructed from the JSON certificates.
The kernel verifies its mathematical content, so the JSON parser, certificate
generator, Python verifier, and original nullspace calculation are not trusted
premises. The separate JSON/Python checks and independent manual reviews are
corroboration. This directory proves the hyperplane exclusion. The B rank-nine
and cyclic rank-twelve conclusions additionally require their checked unit
transport, zero-term padding, and CRT support-count proofs in the final
lower-bound directory.
