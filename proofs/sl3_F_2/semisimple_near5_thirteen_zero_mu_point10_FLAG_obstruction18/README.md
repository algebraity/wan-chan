# Zero-mu point ten cannot have a FLAG active kernel plane

Use the precise zero-mu SEM13 normal form at a SEM input x. The outside set I is the original five-slot A(x) support. The selected B family is thirteen-live on W, and its outside full five-column map has rank four, image Ann(W), and kernel span(P) for a nonzero five-bit vector P. The C(x) support is H10; write G=J minus H, of size three. The active A restriction on W has rank two and kernel E containing x.

This packet excludes every FLAG/REG choice of E. Only its three SEM/SEM choices remain. In the complete full-output-domain cover, this removes45 of the138 remaining domains per SEM input, leaving93. It does not exclude the whole point-ten case, all SEM13 cases or global rank eighteen.

## Original factors give a direct partition

Suppose E=span(x,f), where f is FLAG and z=x+f is regular. The [full-domain cover](../semisimple_near5_thirteen_zero_mu_point10_domains18/README.md) places the three original C_G factors in a full three-space S that annihilates E. The [FLAG-kernel bit proof](../semisimple_near5_thirteen_zero_mu_point10_FLAG_kernel18/README.md) proves c(f)=1 and proves that the five A_I(f) values are constant on support(P). Both results preserve the full original factors and allow every nonzero P, including unit kernels.

Partition I into U={i:A_i(f)=1} and V={i:A_i(f)=0}. Since A_i(x)=1 for all five original outside terms, V is exactly their active support at z. The uniform marker puts all support(P) into U or all into V.

The full spans of B_U and B_V are disjoint. Indeed, if B_U u=B_V v, their sum is a vector in ker(B_I)=span(P). The vector supported on the side not containing support(P) must be zero. Thus the common image vector is zero. This proves the assertion for arbitrary original full columns, rather than a chosen representative of their kernel. It also retains zero columns and repeated factors.

## The actual slices have intersecting images

Take the literal four-space O complementary to W in the middle input and a four-space L complementary to span(x) inside ker(S) in the third input. On E_A times O_B times L_C, every H term vanishes in the first input and every G term vanishes in the third input. Only the original outside I terms remain.

The column image of the actual matrix tau(f,O,L) therefore lies in the restriction of span(B_U) to O. Likewise the column image of tau(z,O,L) lies in the restriction of span(B_V). Restriction to O is an isomorphism on Ann(W), since O complements W. Their two actual column images must consequently be disjoint.

For every surviving S their intersection instead has dimension one. The verifier reconstructs both physical matrices directly from the trace of the 3-by-3 bracket. It provides an explicit nonzero four-bit image vector and its two column-combination masks. These are positive witnesses of intersection, not lower bounds inferred from a generic pencil catalogue. There are28 actual SEM inputs, three FLAG kernel planes each, and fifteen retained full S domains each:1,260 independently labelled witnesses.

This contradicts the disjoint partition in every case. The sixteen S domains per plane already excluded by the original five-support bound need no new argument. The three SEM/SEM kernel planes and their31 full domains each remain unexcluded.

## Finite replay and scope

The checker pins the exact two predecessor proofs and data and an independent literal actual-tensor arithmetic source. It reconstructs every matrix, checks every explicit nonzero intersection and checks all992 nonzero-kernel/marker choices. The422 admissible uniform-marker choices have disjoint supported images, independently calibrating the universal kernel argument. No numerical choice of the actual B columns is imposed.

Run `python -B proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point10_FLAG_obstruction18/verify.py` after freezing its manifest. Independent review and Lean composition remain pending until their separate receipts pass. The earlier analytic SEM12 and FLAG dependencies are inherited explicitly from the normal form. This proof adds no global optimality or minimum-six premise, invokes no solver, and makes no extension-field claim. The certified ordinary interval remains18–19.

Primary, separate independent review and fresh root replay now pass. The root audit is saved under results/sl3_F_2/semisimple_near5_thirteen_zero_mu_point10_FLAG_obstruction18/parent_audit.json. Lean composition remains pending.
