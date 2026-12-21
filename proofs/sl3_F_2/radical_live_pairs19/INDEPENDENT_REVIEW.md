# Independent review of the radical-live pair theorem

The generic theorem is sound over an arbitrary field under its stated
hypotheses. It requires symmetry, x in the contraction radical, rank at least
d>0, and rank at least rho for the one-mode restrictions. The hypothesis
r<rho+2d excludes two families simultaneously attaining rho-live. No tight
occurrence or original factor nonzeroness, distinctness or minimality is used.

If the B-live set J_B has size rho, its displayed restricted expression is
minimal. A displayed zero term would contradict the same lower bound, so
pair-product independence applies without an extra nonzero assumption.
The zero contractions T(x,W,V) and T(V,W,x) force A(x)=C(x)=0 on J_B.
Similarly, a C-live set of size rho forces A(x)=B(x)=0 there.

The A-active set I is therefore contained in both complementary zero sets,
and has size k>=d. Since x belongs to W, every C-zero restriction vanishes
at x, including I. All C-active indices lie outside J_B and outside I, giving
weight_C(x)<=r-rho-k. Symmetry gives the third-mode matrix rank floor d,
so r>=rho+k+d>=rho+2d, a contradiction. This support count is the claimed
proof; controls are not a substitute for it. Every mode pair is covered by
permuting the symmetric tensor. Combined with each live count being at least
rho, the three pair disjunctions force at least two strict counts.

[independent_audit.py](independent_audit.py) imports only previously independent
3x3 matrix helpers. It reconstructs the actual trace tensor and every actual
centralizer directly. All255 direction records,190 shared radical groups,
the preserved basis spans and inherited pencil rank/witness identifiers agree.
The shared groups have133 two-dimensional radicals of floor8, eight of
floor9,21 flag radicals of floor13 and28 semisimple radicals of floor12.
All satisfy rho+2d>19.

Six frozen genuine19-term controls independently pass all3072 tensor cells
and4590 pair conditions. They happen to have no family attaining rho in any
record, so these are compatibility controls rather than tests of the equality
case. The arbitrary-field argument above establishes necessity. The frozen
data SHA256 is
`062354aa526ca70e8ae7879bcc75f22f917a7ffa2b4597174b107679710cac57`.
The replay writes [independent_audit.json](independent_audit.json).

The centralizer and pencil rank floors remain inherited premises. Matching
formal composition, fresh circuit encoding and production admission remain
with Agent3 and Agent1. This theorem establishes necessary cross-family live
constraints, while the ordinary tensor interval remains18–19.
