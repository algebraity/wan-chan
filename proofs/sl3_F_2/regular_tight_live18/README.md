# Strict opposite radical-live bounds for regular and semisimple tight slices

This package selects the already proved generic strict-tight theorem from
[minimal_restriction_live18](../minimal_restriction_live18/README.md) for two
actual direction groups. It permits ordinary decompositions with at most
nineteen terms, including zero and repeated factors. It proves no global
rank-nineteen lower bound.

Let M_x=T(x,-,-), W=ker M_x, d=rank M_x, and let the ordinary rank of the
one-mode restriction to W be at least rho. Assume x lies in W. If a selected
family is exactly d-active at x, the two opposite families annihilate W on
those d slots. Every opposite radical-live count is at least rho.

If B-live=rho, the rho displayed terms of the restricted tensor are minimal,
so their pair products a_t tensor b_t|W are independent. Contracting the
third mode at x yields zero and forces c_t(x)=0 on every B-live slot. The
same factors already vanish at x on the d selected tight slots, disjoint
from B-live. Consequently the C weight is at most r-d-rho. Matrix rank
requires it to be at least d, giving r>=rho+2d. Thus r<rho+2d forces both
opposite radical-live counts at least rho+1. Interchange B,C for the second
conclusion. The pair-product independence argument eliminates one dependent
term and contradicts the inherited restriction rank lower bound; no
original-decomposition minimality is required.

For all182 non-plane65 rank-six inputs, d=6, W has dimension two, and the
certified pencil lower bound is rho=8. Hence rho+2d=20>19 and a tight6
occurrence forces each opposite family nine-live on W. The exact pencil
witness identifier is retained for every direction.

For all28 semisimple rank-four inputs, d=4, W has dimension four, and the
existing centralizer restriction lower bound is rho=12. Again rho+2d=20>19,
so tight4 forces both opposite families thirteen-live on W.

The sorted x values, canonical radical basis ordering, inherited restriction
source and pencil witnesses are copied exactly from the frozen
`minimal_restriction_live18/data.json`; no old source is mutated. The two
group lists in `data.json` retain their relative order. Actual geometry and
the generic theorem were already audited in that package; this finite
selection introduces no new mathematical premise. Agent3 owns the new Lean
composition and Agent1 the corresponding positive-guard packet/admission.
