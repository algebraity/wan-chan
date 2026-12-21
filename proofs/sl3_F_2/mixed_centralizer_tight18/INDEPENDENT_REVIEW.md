# Independent review of mixed rank-four/rank-six tight cuts

The argument is sound for ordinary decompositions with at most eighteen
terms, allowing zero and repeated factors. It needs actual point matrix
ranks, tight-slice radical annihilation, the binary plane identity and
the rank-six cross-mode cut. It needs neither a pencil tensor-rank bound
nor a flag-centralizer lower bound, nonzero factors or minimality.

For a listed plane R={0,x,y,x+y}, the rank-four radical contains R and
the two rank-six radicals equal R. If A has weight4 at x and B weight6
at y, their tight active groups are disjoint because A vanishes on R on
the B-active group, and x lies in R. C vanishes on R at their ten slots.
Consequently its live count on R is at most eight. The three actual point
ranks give weights at least4,6,6, so twice that live count is at least16.
Equality forces all three weights to attain their floors, including C's
weight6 at y. This contradicts simultaneous B/C tightness at a regular
rank-six direction. The previously reviewed rank-six theorem is valid
already at length eighteen (and has a separate extension to nineteen).

The length bound is essential in this proof: length nineteen would only
give live_C≤9, which does not force the three point floors. All known
19-term witnesses happen to satisfy these clauses, but that control does
not extend the theorem to nineteen.

The independent audit reconstructs packed actual 3x3 commutators and
trace, uses exhaustive row spans and kernels, identifies all49 such
centralizer planes, checks the radical containments and direct matrix
commutation, and compares all588 proposed pairs exactly. It checks all
12,544 binary plane evaluation identities and all actual512 tensor
coefficients for the six known19 decompositions in all three modes.
It does not import the primary packet verifier.

The positive counter clauses `(w_A(x)≥5) OR (w_B(y)≥7)` match the stated
forbidden tight pairs when composed with the point floors. Run
`PYTHONDONTWRITEBYTECODE=1 python3
proofs/sl3_F_2/mixed_centralizer_tight18/independent_audit.py` at the
repository root. Matching Lean formalization and admission are pending;
this packet alone does not establish rank19.
