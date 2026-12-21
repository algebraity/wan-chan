# Verified alternating-output coupling applied to the T_7(2) search

The tenth packet adds 293 auxiliary variables, 15,643 clauses and
119,430 literals. The resulting circuit has 12,645 variables and
177,112 clauses. The [immutable insertion receipt](coupling_injection.json)
records the addition at 2026-10-12T19:30:47.167927+00:00 and the observed
acknowledgments at 2026-10-12T19:31:24.218528+00:00. All twenty original
processes accepted the packet without restarting. The search began at
2026-10-12T04:36:58.460552+00:00; the [live record](status.json) supplies
subsequent events and any stop time.

On the same fifteen normalized residual tails, at least nine terms have
a nonzero output among degrees one, three and five. At least ten are
required if an equal-input term is active in any of the seven nonzero
odd-output queries; at least eleven are required if every query has such
a term. Equality here tests only the six residual input coordinates on
one term. Both input families remain independently quantified, and the
formula permits arbitrary outputs, zero terms and repeated terms.

The actual query masks are `2,8,10,32,34,40,42`, with matrix ranks
`2,4,4,6,6,6,6`. Each matrix is alternating. A rank-tight factorization
has independent columns; an equal-input constituent would produce a
quadratic evaluation equal to one, contradicting alternation. Each
query with such a constituent therefore needs one extra active term.
The seven ranks sum to 34, and every nonzero odd-output word activates
exactly four queries. A single equal-input term with nonzero odd output
triggers four queries, giving the union thresholds nine, ten and eleven.
The [analytic proof](../../../proofs/T_7_2/alternating_output_coupling/proof.md)
and [actual matrix certificate](../../../proofs/T_7_2/alternating_output_coupling/certificate.json)
retain the complete six-by-six-by-seven residual, including degree six.

The [generator](../../../code/T_7_2/alternating_output_coupling.py)
and [literal certificate](../../../proofs/T_7_2/alternating_output_coupling/packet_literal_certificate.json)
define all 293 new flags exactly. The 1,200 definition clauses contain
3,314 literals. The fifteen odd-output OR flags are `12630..12644`.
Lexicographic seven-tail subsets give 6,435 unconditional clauses;
six-tail subsets give 5,005 clauses guarded by the existence of any
equal-input query trigger; five-tail subsets give 3,003 clauses guarded
by the conjunction of all seven triggers. Existing primary variables
and all preceding auxiliary values are preserved.

The [formalization and semantic correspondence](../../../lean/T_7_2/alternating_output_coupling/semantics.md)
cover the rank-tight matrix argument, all actual slices, the counting
inequalities, exact gate meanings and subset-clause equivalences.
The [joint endpoint](../../../lean/T_7_2/alternating_output_coupling/Packet.lean)
`TanukiT72.AlternatingOutputCoupling.ordinary_bound_iff_coupling_packet`
preserves unrestricted ordinary existence at every length at most
seventeen. It retains the original coefficient circuit, fourteen
comparators, the same sixty earlier output flags and all nine preceding
packet predicates on one common final formula. Its backward direction
uses the original circuit and actual quotient multiplication.

The [complete release gate](coupling_formal_verification.json) freshly
checks all seven coupling modules and authenticates the exact 153
dependency source/object versions already approved for packet nine.
All 160 selected original producers have actual before-command
manifests and unchanged import objects. The [independent review](../../../proofs/T_7_2/alternating_output_coupling/agent4_packet_review.md),
[immutable binding](../../../proofs/T_7_2/alternating_output_coupling/agent4_packet_binding.json)
and [complete checker](../../../proofs/T_7_2/alternating_output_coupling/verify_coupling_bindings.py)
authenticate the mathematical scope and every numerical clause.
The historical original packet audit's three older dependency
provenance gaps are recorded separately; no before-manifest is
retrofitted onto those historical commands.

Public-certificate reconstruction and comparison with the retained
approved packets both give ordered DIMACS SHA-256
`0f2ca767c299af651042c8752606d511994c536328d229af8f98b6d96e251ea0`.
The [reproduction instructions](reproduce.md) give public-source checks.
This necessary constraint packet establishes no rank exclusion by itself.
