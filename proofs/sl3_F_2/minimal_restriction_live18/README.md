# Strict radical-live floors from a minimal restricted decomposition

This package proves conditional lower bounds for ordinary decompositions of
the actual trace tensor of sl3(F2). It does not establish rank nineteen.
It allows zero factors and repeated factors and uses no global minimality
of the original decomposition.

Let T be a symmetric trilinear tensor on V over a field, and write

    T = sum_(t=1)^r a_t tensor b_t tensor c_t.

Fix x in V. Let M_x=T(x,-,-), let d=rank(M_x), and let
W=ker(M_x). Assume x belongs to W. Write L_B for the number of indices
with b_t restricted to W nonzero, and similarly L_A,L_C. Assume the
ordinary tensor rank of the restriction T(-,W,-) is at least rho.
Symmetry gives the same lower bound for the other two restrictions.

## Minimal decompositions have independent pair products

If a tensor S has ordinary rank at least rho and is expressed using
exactly rho rank-one summands p_i tensor q_i tensor h_i, then the
rho pair products p_i tensor q_i are linearly independent. Otherwise,
choose a nonzero relation sum_i gamma_i p_i tensor q_i=0 and an index
j with gamma_j nonzero. Substitute

    p_j tensor q_j = -sum_(i != j) (gamma_i/gamma_j) p_i tensor q_i

into S. The resulting expression has at most rho-1 terms, with third
factors h_i-(gamma_i/gamma_j)h_j. This contradicts the rank lower
bound. The argument applies to any selected pair of modes.

## A tight mode forces a strict opposite radical-live bound

Assume exactly d indices are active at x in the first family, and let
I be their index set. The tight matrix slice lemma implies that b_t
and c_t annihilate W for every t in I. In particular b_t(x)=c_t(x)=0.
Thus I is disjoint from the set J of B-live indices, and L_B>=rho.

Suppose L_B=rho. Restrict the decomposition to the second-mode space W.
After removing zero restricted summands, its rho displayed terms are
minimal. Their pair products a_t tensor (b_t restricted to W), t in J,
are therefore linearly independent by the preceding lemma.

For every u in V and w in W, symmetry and the definition of W give
T(u,w,x)=0. Contracting the restricted decomposition at x in its third
mode consequently gives

    sum_(t in J) c_t(x) a_t tensor (b_t restricted to W) = 0.

Independence implies c_t(x)=0 for every t in J. We already have the
same conclusion for every t in I. Since I and J are disjoint, the
third-mode weight at x is at most r-d-rho. The actual third-mode
contraction has rank d, so that weight is at least d. Hence

    r >= rho + 2d.

Contrapositively, if r<rho+2d, a first-family tight occurrence forces

    L_B >= rho+1 and L_C >= rho+1.

The proof for C interchanges the two opposite families. Symmetry
transports the assertion to any choice of tight mode. This generic
statement is valid over arbitrary fields under its stated hypotheses.

## Actual sl3(F2) consequences for at most nineteen terms

For every nonzero actual direction x, x lies in its contraction radical.
The existing actual rank/restriction certificates supply the following
values. Here a radical plane's rho is the certified pencil bound;
the four-dimensional radical bounds are the existing centralizer
bounds.

| Direction type | d | dim W | rho | Opposite live bound if a mode has weight d |
| --- | ---: | ---: | ---: | ---: |
| Rank-one nilpotent, 21 directions | 4 | 4 | 13 | 14 |
| Semisimple rank-four, 28 directions | 4 | 4 | 12 | 13 |
| Other rank-six, 182 directions | 6 | 2 | 8 | 9 |
| Plane65 rank-six, 24 directions | 6 | 2 | 9 | 10 |

In every row rho+2d>19. All bounds therefore apply to r<=19.
The plane65 tight trigger is separately impossible at r<=18 by the
already checked weight-eight theorem; retaining it is harmless.

At r=18, a rank-four flag tight occurrence also makes both opposite
families live at most 18-4=14 on W. They are therefore live exactly
fourteen times. More concretely, every slot outside the four active
first-mode slots has a nonzero restriction to W in both opposite modes.
This last implication can be encoded without a cardinality counter:
for each slot t and opposite mode B,

    weight_A(x)>=5 OR a_t(x)!=0 OR b_t restricted to W != 0,

and likewise for C. The weight lower bound four makes the omitted
case exactly the tight case. No original-factor nonzero premise is used.

## A general active-weight criterion for strict opposite live bounds

The following stronger statement does not require a tight matrix slice.
For any first-family weight k at x, if

    rho + k > r,

then both opposite radical-live counts satisfy L_B,L_C >= rho+1.

To prove it for B, suppose L_B=rho. The restricted expression of
T(V,W,V) then has exactly rho terms and is minimal. By the pair-product
lemma, its pair products (b_t restricted to W) tensor c_t, over the
B-live indices J, are linearly independent. Since W=ker M_x,
T(x,w,v)=0 for every w in W and v in V. Contracting the first factor
at x gives

    sum_(t in J) a_t(x) (b_t restricted to W) tensor c_t = 0.

Independence gives a_t(x)=0 for every t in J. Thus J is disjoint from
the k indices where a_t(x) is nonzero, and rho+k<=r, a contradiction.
For C use the minimal restriction T(V,V,W) and its pair products
b_t tensor (c_t restricted to W). Symmetry transports the assertion
to every selection of first family. This proof is valid over arbitrary
fields, including zero and repeated original factors.

For a flag direction of actual sl3(F2), rho=13. At r<=18, ANY
first-family weight at least six therefore forces BOTH opposite
radical-live counts at least fourteen. There is no upper bound seven
on the trigger. In particular this strengthens the earlier weight-seven
conclusion and removes all radical-defect and rank-one-block premises.

For a family A and opposite B the conditional binary clause can be
expressed as

    inactive_A(x) >= 13 OR live_B(W) >= 14,

with the analogous C clause. In a padded eighteen-slot decomposition,
inactive_A(x)>=13 is equivalent to weight_A(x)<=5, so the disjunction
has exactly the proved scope. This describes a necessary cardinality
condition; Agent 1 and Agent 3 own its CNF and formal admission.

The older tight flag weight-four conclusion also remains valid: both
opposite live counts are exactly fourteen, and each slot outside the
four active first-family slots is live on W in both opposite modes.

## Verification and formalization status

`verify.py` reconstructs every actual contraction using packed 3x3
matrix multiplication, enumerates the radicals, records the existing
restriction lower-bound sources, and checks all proposed implications
on every available genuine nineteen-term control. Those controls test
the at-most-nineteen tight theorem; the weight-at-least-six flag theorem
has term limit eighteen, so longer controls are reported only as
additional observations. The proof above supplies necessity for
arbitrary decompositions; controls alone do not prove it.

The restriction bounds are inherited premises of this new analytic
proof, not newly established by the finite geometry audit. The stronger generic and actual flag theorem has been compiled by Agent 3
in `lean/sl3_F_2/minimal_restriction_live18/Main.lean`; full finite-basis
composition and any solver packet admission remain owned by Agent 3 and
Agent 1. The frozen geometry retains the original x/basis ordering.
