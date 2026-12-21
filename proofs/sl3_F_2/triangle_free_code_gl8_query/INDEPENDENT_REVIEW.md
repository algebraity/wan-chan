# Independent review of the two full-tensor code-orientation queries

The frozen encoder and coverage proof are correct for the selected-family
branch: an actual eighteen-term decomposition whose first family has weight
at least seven at every actual rank-four direction is covered by one of the
two queries. No first-family physical GL8 orientation or opposite factor
assignment is omitted. The result remains conditional on the reviewed
code/histogram proofs; formal Lean composition and solver outcomes are
separate obligations.

Source SHA256:
`f9367e65ac093af22845db9f54641bfc103382631578e487e3aad2e1f61faf70`.
Input SHA256:
`18df89db76e56d8b2cee58f01db5cd20a0b5fca886970d7276e1c26796bd1e0a`.

## Semantic coverage and matrix convention

The rank-four branch floor and actual rank-six matrix floors give minimum
six for the selected family. The unconditional rank lower bound makes every
factor nonzero, while conciseness makes its evaluation map injective. Its
code is therefore full-support, dimension eight and minimum six. The
physical pencil argument excludes every additive weight-six triple under
the stated branch floor. The independent residual/lift/equivalence packets
then cover it by one of the two canonical codes. Their coordinate
permutation must move whole terms in all three modes; this preserves the
tensor and leaves all opposite factors free.

The variable g[j][i] is row j, column i of M. The coupling parity for first
factor coordinate i is `sum_j q_t[j]*g[j][i]`, exactly `(M^T q_t)[i]`.
The branch evaluation for component j is `sum_i g[j][i]*x[i]`, exactly
`(Mx)[j]`. A clause negates that literal when the forbidden input's j-th
bit is one, and leaves it positive when the bit is zero; it is precisely
`Mx != y`. The 49 physical branch inputs are the complete actual rank-four
set. The 19 or20 forbidden code inputs are the complete canonical
weight-six set. Since each canonical code has minimum six, this forbids
exactly weight six at those inputs, once M is invertible.

An actual covered decomposition supplies an invertible M by its code
isomorphism. Conversely any singular M satisfying all full coefficient
equations would make an actual contraction at a nonzero kernel vector
vanish, contradicting actual conciseness. Thus an explicit determinant
circuit is unnecessary and its omission loses no actual coverage.

## Generic clauses and allocation

The base helper encodes all512 coefficients and all three point-rank
floors. Its tight/near radical clauses concern mode zero and require
symmetric slices, which actual tau has. Its one-directional counters
permit every genuine assignment by setting them to the intended exact
threshold values. The near selector can choose whichever opposite active
family annihilates the radical, as guaranteed by the slice-rank argument.
The full-term lex routine is replaced by an empty routine throughout base
construction. No further first-family ordering, invertible-basis fixing
or opposite-factor normalization is imposed.

On actual tau, the base maximum is224368, below the original generic
boundary225133. Previously proved caller packets may use the stable raw
IDs1 through432 and their own suffix auxiliaries above225133. They are
appended before M allocation, and the encoder raises its variable maximum
to their declared maximum. Thus the new circuit starts beyond every
provided packet variable. A direct allocation test confirms this order.
The correctness and disjoint suffix provenance of caller packets remain
the caller's established premises; this review does not reprove them.

The synthetic target has a larger generic base maximum. Its documented
controls load no actual packets, so this does not affect the intended
allocation. The fixed225133 packet boundary is specific to the actual-tau
composition; arbitrary synthetic targets with packets would need an
appropriate boundary or an additional API guard. Base construction also
temporarily patches shared module settings, so concurrent builds in one
Python process are outside the intended usage. Separate or sequential
builds are safe, as in the parent workflow.

## Independent exact replay

[independent_audit.py](independent_audit.py) traced all equivalence gates and
counter allocations without running a solver. It rebuilt both frozen
actual CNF hashes and checked every coefficient unit against an independently
rebuilt trace tensor. All1,024 cubic raw-factor polynomials,288 orientation
coupling polynomials, and931/980 complete branch clauses match their
claimed expressions. The audit accounted for every clause added after the
generic base; none fixes a physical basis or restores whole-term lex.

The actual queries have225472/225480 variables and669480/669561 clauses.
Their hashes are respectively
`e004a4684f00c7da9a9f09f61f3fcbf517774fea18cf1302bb8825805d53e050`
and
`36f54f5781d2a048cc1bf600598e76f0231d4017cbabea90f44e38ca393bada9`.

For both synthetic controls the audit fixed the432 factor bits and64 M
bits, assigned every gate its exact Boolean value, assigned every counter
its intended threshold value and selected the C side of each near rule.
Because B=C, the mode-zero target matrices are symmetric and either side
of a genuinely near slice annihilates its radical. All628,407 and644,087
control clauses passed, including all496 raw units. Each control's512
target coefficients were recomputed independently, and every contraction
in every mode was checked nonzero. Physical branch guards and actual
packets were explicitly absent, as stated in the authored proof.

All four frozen hashes and all dependency pins match. Exact output is in
[independent_audit.json](independent_audit.json). A negative pair after
formal coverage would establish a rank-four input of first-family weight
at most six in any actual eighteen-term decomposition. It would leave
the low rank-four branches unresolved and would not itself prove rank
nineteen.
