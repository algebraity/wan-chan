# A direct upper-ten theorem for minimum FLAG restrictions

The [new complete hand proof](../../../proofs/sl3_F_2/flag_minimal_live13_middle_ten18/README.md)
shows that a family with exactly thirteen live factors on a FLAG radical
has point weight at most ten in an actual ordinary decomposition of length
at most eighteen. The argument uses the five-slot common frame, two
rank-six matrix contractions and binary plane counting. It uses no R9
classification, lower-ten theorem, four-pencil enumeration or solver leaf.

Under a contrary point weight at least eleven, the common frame forces
both opposite families to have regular-point weights at least seven.
Tight and near matrix factorizations then exclude selected regular weights
six and seven. Both selected regular weights are at least eight, so their
sum with the original point weight exceeds the plane capacity twenty-six.

The [independent review](../../../proofs/sl3_F_2/flag_minimal_live13_middle_ten18/INDEPENDENT_REVIEW.md)
and [root replay](parent_audit.json) passed. Root replay ran from
2026-10-14T22:12:58.838533+00:00 to 2026-10-14T22:12:59.776858+00:00
(0.938340 seconds). It checks the pinned primary and independent supports
for all twenty-one actual regular pairs and reviews the full support
argument. No CDCL query was used.

Composing with the separately reviewed analytic lower-ten result gives
the exact local profile (10,8,8). That composition has a separate dependency;
it is not needed for the new upper bound. Middle eleven and twelve are
now formally excluded in this branch: the [actual Lean theorem](../../../lean/sl3_F_2/flag_minimal_live13_middle_ten18/README.md)
and [upper-ten packet](../flag_near5_upper10_capacity18/REPORT.md) passed
the independent full-model audit and entered production as stage fourteen
at 22:28:16.871492 UTC. The lower-ten/exact-ten composition remains a
separate pending formal dependency. The global tensor rank remains 18–19.
