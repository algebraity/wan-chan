# Verified bilateral normalization applied to the T_7(2) search

The first constraint packet was added on 2026-10-12 after its complete
mathematical, kernel and independent literal checks passed. The original
search continued across the addition. Its strengthened circuit has
12,292 variables and 41,892 clauses: 126 new comparator variables and
634 new clauses beyond the unrestricted baseline.

The [mathematical normalization](../../../proofs/T_7_2/bilateral_socle_normalization/proof.md)
fixes the first two triples at `(64,1,64)` and `(1,64,64)`, leaves fifteen
independent nonzero low-six-bit input tails, and sorts whole tail triples
by their first input masks. Output masks remain arbitrary, including zero.

The [actual joint equivalence theorem](../../../lean/T_7_2/bilateral_socle_normalization/ClauseMeanings.lean)
`TanukiT72.BilateralSocle.ordinary_bound_iff_shape_packet` covers every
ordinary formula of any length at most seventeen, including zero. It
constructs one final assignment satisfying the shape clauses, all fourteen
comparators and the original multiplication circuit, with rebuilt
auxiliaries. The theorem does not assume that an initial auxiliary
assignment survives normalization.

The [fresh twenty-source kernel audit](normalization_formal_verification.json)
records the actual source and object inputs before and after every command.
The [clause semantics](../../../lean/T_7_2/bilateral_socle_normalization/clause_semantics.md),
[independent review](../../../proofs/T_7_2/bilateral_socle_normalization/agent4_packet_review.md)
and [independent binding](../../../proofs/T_7_2/bilateral_socle_normalization/agent4_packet_binding.json)
authenticate the complete mathematical closure and all 634 integer clauses.
The [public literal certificate](../../../proofs/T_7_2/bilateral_socle_normalization/packet_literal_certificate.json)
contains the exact mathematical packet; the
[generator](../../../code/T_7_2/constraints.py) reproduces it.

The [insertion receipt](normalization_injection.json) identifies the packet,
its approval artifacts and the strengthened circuit. The
[live search record](status.json) reports the actual terminal or continuing
state. Applying a verified normalization establishes the correctness of
the search restriction; it supplies no rank exclusion by itself.
