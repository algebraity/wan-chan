# Regular low-rank exceptions occur in even numbers in the unchanged code20 domains

In the distinguished code20 setup, with the frozen sixteen regular dimension-
three domains and the two free slots, the number of rank-four contractions among
the sixteen regular weight-six inputs is EVEN. This is an exact product result,
not merely a matrix relaxation. It requires the nonzero hook restriction and
symmetry/alternation; it assumes no minimum-six premise for the other families.

A concrete consequence is that the distinguished four rank-four low inputs
{1,3,29,225} plus EXACTLY ONE additional regular rank-four low input cannot occur
in any actual ordinary eighteen-term selected code20 family. Omitting any one
regular tight input leaves all slot domains unchanged. Thus this excludes the
requested five-exception subbranch without applying the old four-exception
physical host filter. Other five-exception code configurations remain open.
The certified global interval stays18–19.

## Why fifteen retained regular tight inputs preserve the domain proof

Let Y be the full twenty-word weight-six set, E0={1,3,29,225}, and Y0=Y minus E0.
For each u in Y0, define each opposite slot domain from the active inputs in
Y0 minus {u}. The exact finite span table shows that these domains equal the
frozen domains formed from ALL Y0, for every one of the sixteen possible u.
There are sixteen dimension-three domains containing L=span(p120,l1), and
full domains at slots2,5. This is an independently checked domain equality,
not an assumption that the omitted contraction is still tight.

The nineteen hook-shape certificates consequently remain necessary. They give
S|U=lambda H for U=ker(p) intersect ker(l), with hook basis
[4,2,40,30,100,z254]. Lambda cannot vanish: choose ANY one of the remaining
fifteen retained inputs, whose full slice has rank six; a zero U-by-U block
would bound that slice rank by four. This argument does not improperly retain
the old rank-six premise at input4 when input4 is the omitted word.

Over F2 lambda=1. The sixteen product certificates from the completion proof
then force beta_t gamma_t=1 in every regular domain quotient D_t/L, so both
opposite restrictions to U are the same fixed nonzero r_t. No domain equality
or graph premise depends on a physical host being among the old21 survivors.

## The active six projected columns have one all-ones dependence

For every y in Y0, let I_y be its six active selected slots. They are all regular:
the free selected columns vanish on U. The six fixed r_t|U columns indexed by
I_y have rank FIVE and their only nonzero relation is their sum. The finite
data checks every six-tuple, its zero sum and the independence of every five-
column subset. The contraction of H at y has rank FOUR, since Y0 lies in the
hook rank-four affine half.

Let B_y,C_y be the full eight-by-six active column matrices. Their restrictions
to U have the just-described rank-five matrix, so each full kernel is either
zero or span(ones). Define

    sigma_B(y)=sum_(t in I_y) b_t,
    sigma_C(y)=sum_(t in I_y) c_t.

Then full rank(B_y) is six if sigma_B(y) is nonzero, and five if it is zero;
the same holds for C. These conclusions use containment of the full kernel
in the projected kernel and its sole possible nonzero vector.

## Alternation makes point rank four exactly a zero of sigma

The matrix slice is M_y=B_y C_y^T. If B_y has rank six and C_y rank five,
its rank is exactly five: B_y is injective on the six coefficient coordinates.
If B_y rank five and C_y rank six, its rank is again exactly five: C_y^T is
surjective onto those coordinates. Both possibilities contradict the even rank
of an alternating matrix.

If both have rank six, M_y has rank six. If both have rank five, M_y has rank
at most five and hence at most four by alternation. Its restriction H_y already
has rank four, so the full rank is exactly four. Therefore for EVERY y in Y0,

    rank(M_y)=4 iff sigma_B(y)=0,
    rank(M_y)=6 iff sigma_B(y)!=0.

The same statement holds with C. No assumption that the omitted word has a
particular rank was used in deriving this equivalence.

## Sigma is a linear map to the common two-plane

Because the field is F2, the active support indicator is q_t(y). Thus

    sigma_B(y)=sum_t q_t(y)b_t

is the restriction of a linear map on U. Its projection to U* is zero on EVERY
y in Y0, by the all-ones projected dependence. The sixteen Y0 inputs span U,
so that projection vanishes on all U. Hence sigma_B is a linear map U→L.
Choose the basis(p,l) of L. Its two scalar components are linear forms in the
six hook coordinates.

## A quadratic graph meets a codimension-two linear kernel in an even number

The canonical Y0 is

    {a+v0 b+v1 c+v2 d+v3 e+Q(v)z : v in F2^4},
    Q(v)=v0v1+v2v3.

Each component of sigma evaluated on this graph is an affine linear polynomial
in v plus either zero or Q(v). If both contain Q, replace one equation by their
sum. This preserves their common-zero set and cancels its quadratic part.
Thus their two common-zero equations can always be represented by at most one
degree-two polynomial and one degree-one polynomial (or two affine linear ones).

The Boolean indicator of their common zeros is (1+f(v))(1+g(v)). Its degree is
at most three. Every monomial of degree at most three has EVEN total over all
sixteen binary v: it fixes at most three of the four variables. Repeated powers
can be reduced by v_i^2=v_i without increasing degree. The indicator sum is
therefore zero modulo two. Consequently the number of zeros of sigma on Y0
is EVEN. Together with the rank equivalence above, the number of rank-four
regular low inputs is even.

This is a self-contained polynomial parity proof; no coding catalogue or
external counting theorem is used. The finite verifier additionally checks
all4096 two-output linear maps on the six-space. Their zero-count possibilities
are0,2,4,6,8,10,16, with no singleton.

## Five-exception consequence and scope

If E0 are rank-four inputs and exactly one regular y is also rank four, all
other regular words have rank six. Their tight domains are unchanged, so all
the preceding conclusions apply, but the sigma zero count would be one.
This contradicts evenness. The conclusion covers every one of the sixteen
possible additional inputs directly; no code point normalization is needed.
The extra rank-four input can be flag or semisimple. Under the no-flag premise
all five would be semisimple, excluding the corresponding branch with five semisimple
inputs. Other exception sets, or domain changes after removing
more regular inputs, are not silently covered by this result.

verify.py checks all288 domain equalities, all sixteen projected rank-five
kernels and96 five-column independence checks, the graph span, and all4096
linear-map zero counts. Frozen shape/product/graph files are inherited premises
and remain untouched. The result awaits independent review and Lean composition;
it assumes no universal minimum six and makes no global rank-nineteen claim.
