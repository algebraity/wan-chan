# Disjoint regular weight-eight supports force a fourteen-live third family

Assume an ordinary decomposition of the actual sl3(F2) trace tensor has
at most eighteen terms and the proposed plane65 live-thirteen and
point-weight-eight bounds hold. Fix one plane65 common radical R.
If two different modes have weight eight at two points x,y in R
and their active slot sets are disjoint, then the remaining mode is
live at least **fourteen** times on R. One of its point weights is
at least **twelve**. The points x,y may coincide.

This is a conditional necessary constraint; it does not alone prove
global rank nineteen. It permits zero and repeated factors and needs
the preceding formal plane13 and matrix-defect compositions before
solver admission.

## Proof

Pad to eighteen slots. Let I,J be the two disjoint active sets, each
of size eight. Their complement K has size two. By
`../regular_two_slack18/README.md`, the third family's restrictions
on I span one nonzero covector u on R, and those on J span one
nonzero covector v. The rank-one claim allows zero columns, but each
line is nonzero because the third family has at most five zero
restrictions globally.

If u=v, the unique nonzero point annihilated by that covector can be
active only on K, giving weight at most two instead of the universal
weight-eight floor. Therefore u and v are different. Let p be the
kernel point of u, q the kernel point of v, and z the unique point
where both u and v evaluate to one. These are the three distinct
nonzero points of R.

At p the third family is supported only on J and K. Its weight is at
least eight, so at least six J slots have nonzero third restrictions.
At q the same argument gives at least six I slots with nonzero third
restrictions. At z all these at least twelve slots are active. Thus
the third point weights are at least eight, eight, twelve; the binary
plane identity gives live at least (8+8+12)/2=14.

Mode symmetry proves the same statement for every choice of the two
different input families.

## Positive-guard CNF specification

For each plane, each pair of distinct modes, and each ordered choice
of their points in R, let T9_A,T9_B be established positive threshold
guards and let T14_C,R be a positive live-threshold literal for the
third mode. Use exact AND literals for every slot intersection
`A_t(x) AND B_t(y)`. Add the single clause

`T9_A OR T9_B OR T14_C,R OR OR_t(A_t(x) AND B_t(y))`.

With intended threshold values, it is satisfied if either weight is
larger than eight, or the supports intersect, or the third live count
is at least fourteen. Otherwise the proved implication applies.
The prior point-eight floors exclude smaller weights. Hence every
actual decomposition extends to satisfy the packet. Only positive
counter uses occur, so one-direction cardinality circuits suffice.

There are8*3*9=216 such clauses. All finite geometry comes from
`../plane65_capacity13_18/data.json`. The third-point-weight consequence
is additional mathematics; this packet specification needs only the
live-fourteen implication.

`verify.py` checks the finite kernel/intersection identity and all
actual512 coefficients on the available19-term controls. Their
larger-length condition is explicitly separate from the eighteen-slot
proof. The certified global interval remains18–19.
