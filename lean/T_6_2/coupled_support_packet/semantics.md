# Exact twelve-tail coupled-support packet

**Status: CHECKED.** `Clauses.lean`, `TailCardinality.lean`, and `Link.lean`
passed Lean 4.34.1 with mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`. Their successful source/object
bindings and standard-axiom audits are in [verification.json](verification.json).
No custom axiom, `sorry`, or native decision oracle is used. The matching
analytic proof is `proofs/T_6_2/coupled_support_packet/proof.md`.

The premise is an ordinary thirteen-term formula for actual multiplication
in F2[x]/(x^6), with first mask at index zero fixed to 32 by the separately
checked normalization packet. Every other input factor and output remains
arbitrary and independent. This result concerns the exact packet generated
by `code/T_6_2/constraints.py::coupled_support_packet(tail_only=True)`.

## Each flag has its exact claimed meaning

For each of the twelve tail positions s=1,...,12, flag D_s means both its
first and second covectors are nonzero on span(1,x,x^2,x^3). The predicate
is precisely alpha[s]%16!=0 AND beta[s]%16!=0. Upper coefficient bits do
not enter this restriction.

`flagClauses` represents the two five-literal clauses

    (-D_s OR A_s0 OR A_s1 OR A_s2 OR A_s3)
    (-D_s OR B_s0 OR B_s1 OR B_s2 OR B_s3)

and the sixteen clauses `(D_s OR -A_si OR -B_sj)` for i,j=0,...,3.
`flagClauses_exact` checks all 512 assignments to these eight primary bits
and one flag. All eighteen clauses hold exactly when the flag equals the
conjunction of the two nonzero-word predicates. `canonical_flag` therefore
constructs the unique correct auxiliary value for every primary assignment.

`lowWord_bits` checks that reducing a six-bit word modulo sixteen preserves
each of its four low bits. Thus these are the actual primary literal values,
not an independent four-bit representation or an extra restriction on the
two high bits.

## Genuine support bound and selected-index deletion

The closed [local-factor restriction proof](../local_factor_restriction/semantics.md)
establishes at least eight coupled terms in every ordinary T6 formula. It
uses a newly checked projection plus one rank-one correction to the native
four-dimensional algebra B, whose lower bound nine was already certified.
No cyclic tensor constraint is transferred without that new bridge.

`tail_support_at_least_eight` notes that alpha[0]=32 has all four low bits
zero, so coupled support at index zero is false. `card_as_sum` identifies
subtype cardinalities with the integer indicator sum. `Fin.sum_univ_succ`
removes exactly the zero-index contribution, leaving the twelve successor
positions. Thus at least eight of these twelve flags must be true.
`truthSet_card` proves equality of the actual support cardinality and the
Boolean true-set cardinality for every family of flags with the exact
membership meaning above.

## Every positive five-subset clause is necessary

The generic `SubsetCardinality.clauses_iff_false_card` proves that every
m-element subset has a true bit exactly when fewer than m bits are false.
Its proof uses finite subset existence and cardinal monotonicity, not a
truth-table enumeration. The true/false partition gives that at least eight
of twelve flags are true iff every five-position positive clause holds.

The generator emits all 792 distinct five-subsets of the twelve flags, with
positive literals. The theorem applies to any five distinct positions, hence
to each emitted subset. Complete numerical list allocation and the Python
enumeration are separately reviewed and calibrated by Agent 1; Lean does not
parse Python. No large Boolean or field-valued enumeration is assumed.

`CoupledPacket.packet_sound` proves that every exact membership assignment
for a normalized formula satisfies every such positive subset clause.
`packet_extension` constructs flags satisfying both membership and all count
clauses for every normalized formula. The packet therefore preserves all
intended ordinary solutions under its stated prerequisite. It introduces
twelve fresh flags and 12*18+792=1008 clauses. Numeric allocation and CNF
stream handling are the separate implementation verification boundary.

The concluding theorems have no unverified local-rank or finite-certificate
premises. Their axiom audits contain only `propext`, `Classical.choice`, and
`Quot.sound`. Failed intermediate elaborations remain scratch history and
supply no public checked artifact.
