# Two factor families cannot both attain the radical restriction bound

Let T be a symmetric trilinear tensor over any field. Suppose

    T = sum_(t=1)^r a_t tensor b_t tensor c_t.

Fix x, let M_x=T(x,-,-), and let W=ker(M_x). Assume x belongs to W,
rank(M_x)>=d>0, and each one-mode restriction of T to W has ordinary
rank at least rho. Let L_A,L_B,L_C count the terms with a nonzero
restriction to W in the corresponding family. If

    r < rho + 2d,

then any two of L_A,L_B,L_C cannot both equal rho. Equivalently, for
each pair of distinct modes i,j,

    L_i >= rho+1 OR L_j >= rho+1.

Thus at least two of the three families have a strict radical-live
bound. This theorem requires no tight weight occurrence, no original
minimality, and no nonzero or distinct factor assumptions. In particular
it covers padded ordinary decompositions.

## Pair-product independence in a minimum-length restricted expression

A tensor of rank at least rho, displayed with exactly rho rank-one
summands, has linearly independent pair products for every selected pair
of modes. Indeed, a nonzero relation among the pair products expresses
one pair product through the others. Substitute this expression into
the tensor and absorb its third factor into the other third factors.
This expresses the tensor with at most rho-1 rank-one summands, a
contradiction. This argument is valid over every field. It also implies
that all displayed factors of such a restricted minimum-length expression
are nonzero.

## Proof of the new support inequality

By the rank lower bounds, every L_i is at least rho. Suppose for a
contradiction that L_B=L_C=rho. Write J_B,J_C for their live index
sets, and Z_B,Z_C for the complementary zero-restriction index sets.

Restrict T to its second-mode space W. Its displayed nonzero restricted
terms are exactly the rho terms indexed by J_B, so this expression is
minimal. Contracting its first mode at x gives zero because
T(x,W,V)=0. Pair-product independence of (b_t|W) tensor c_t gives

    a_t(x)=0 for every t in J_B.

Contracting its third mode at x also gives zero: symmetry and the
definition of W imply T(V,W,x)=0. Pair-product independence of
a_t tensor (b_t|W) gives

    c_t(x)=0 for every t in J_B.

Apply the same argument to the minimal restriction T(V,V,W), indexed
by J_C. It gives a_t(x)=b_t(x)=0 on J_C.

Let I={t:a_t(x)!=0}, and put k=|I|. The slice M_x has rank at least d
and is expressed with k rank-one matrix summands, so k>=d. The first
conclusions above imply

    I is contained in Z_B intersect Z_C.

Since x belongs to W, every term in Z_C has c_t(x)=0. In particular
c_t(x)=0 for every t in I. The second conclusion about J_B gives
that every C-active index at x belongs to Z_B. Consequently every
C-active index lies in Z_B minus I. This yields

    weight_C(x) <= |Z_B|-|I| = r-rho-k.

By symmetry the third-mode slice at x also has matrix rank at least d,
so weight_C(x)>=d. Therefore

    r >= rho+k+d >= rho+2d,

contradicting the hypothesis. Permuting the three modes proves the
other two pair exclusions. Together with L_i>=rho, these exclusions
prove the claimed positive disjunctions.

The same reasoning gives the sharper inequality r>=rho+weight_A(x)+d
whenever both opposite radical-live counts equal rho. The packaged
unconditional clauses only use weight_A(x)>=d.

## Actual sl3(F2), ordinary length at most nineteen

For every nonzero direction x of the actual trace tensor, x lies in
its contraction radical. The existing restriction certificates give:

| Type | Directions | d | rho | Strict threshold |
| --- | ---: | ---: | ---: | ---: |
| Rank-one nilpotent (flag) | 21 | 4 | 13 | 14 |
| Semisimple rank-four | 28 | 4 | 12 | 13 |
| Other rank-six | 182 | 6 | 8 | 9 |
| Plane65 rank-six | 24 | 6 | 9 | 10 |

All four rows satisfy rho+2d>19. Therefore the three pair clauses apply
to each actual radical for every ordinary decomposition of length r<=19.
At length eighteen, the special-plane live13 theorem is stronger than
its row here. The other three rows supply new unconditionally applicable
cross-family constraints.

The rank-four restriction bounds are inherited actual centralizer
bounds; the rank-six bounds are inherited actual pencil bounds. The
present geometry check does not newly prove those tensor-rank bounds.
The proof is field independent, while the finite enumeration in this
application identifies the binary physical directions and their existing
certificates.

## Frozen data and independent checks

[data.json](data.json) preserves all 255 original direction records and
canonical radical basis orders from
[the frozen strict-live package](../minimal_restriction_live18/data.json).
It also groups identical radical bases and thresholds into shared
cardinality conditions, with each source direction retained. No previous
proof data is modified.

[verify.py](verify.py) checks the source SHA256, all actual contraction
ranks and radicals through packed 3x3 arithmetic, the inherited pencil
witness identifiers, and all 512 coefficients of each available genuine
nineteen-term control. It then tests all three proposed pair clauses on
every direction in every control. The controls illustrate compatibility;
the mathematical proof above establishes necessity. Parent Agent 1 and
Agent 3 own all CNF generation and formal admission. This package makes
no new global rank claim; the certified interval remains 18–19.
