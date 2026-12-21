# Weight-eleven rank two transfers to mu one or weight ten

Every precise zero-mu SEM13 instance with C(x)=11 and active A_H radical rank two yields, using the same original summands, either a precise mu-one instance or a precise zero-mu weight-ten instance. The remaining weight-eleven rank-two self-transfer is impossible by the [binary Cartan cross-code obstruction](../semisimple_Cartan_cross_kernel_obstruction_F2/README.md).

This removes weight-eleven rank two as an independent completion branch. It does not exclude its open target branches, the weight-eleven rank-three alternative, weights twelve/thirteen, or rank eighteen globally. It explicitly inherits the earlier analytic SEM12/FLAG chain. No full column is replaced by a projected equality and no new summand is added.

## Existing Cartan form

Use the [earlier exact weight-eleven rank-two form](../semisimple_near5_thirteen_zero_mu_point11_rank2_form18/README.md). The original source A point-five support is I5, selected B is thirteen-live on W_x, B_I annihilates W_x, H=support C(x) has eleven slots, and G has two slots. All A_J(x),C_I(x),C_G(x) vanish. The active A_H kernel in W_x is a Cartan plane E containing x.

Its other points can be named u,z=x+u so that A(u)=4 and A(z)=5. At u, exactly two I and both G slots are active; at z the other three I and both G slots are active. Both points are SEM. The two full C_G columns span the actual two-dimensional space D_E and annihilate E, W_u and W_z. Tightness at u puts both full B_G in Ann(W_u); since z belongs to W_u, B_G(z)=0. Also B_I(z)=0 because z belongs to W_x.

Write C_I|W_x=P*c, where c(x)=0. If c(u)=1, the earlier theorem already supplies a precise mu-one orientation at z. It remains to handle c(u)=0.

## The previously open zero case forces the other orientation

Now c(u)=c(z)=0. Hence all C_I and C_G evaluate zero at u and z. Every original C_H(x)=1, so binary additivity gives

`C(u)+C(z)=11`.

The actual matrix floors at u and z are four. Therefore both C point weights lie between four and seven. This is a complete support count, including every assignment to the eleven H evaluations.

At the five-term A=z slice, at least one opposite active family annihilates W_z. Suppose B did. It would give a new selected B radical-live count at most thirteen there. Analytic SEM12 closure forces exactly thirteen. Every third factor C on its new outside five evaluates zero at z, so this is a precise zero-mu instance whose opposite point C(z) is at most seven. The reviewed zero-mu lower-eight theorem contradicts this. Thus the B-zero alternative is impossible.

Consequently every C factor on the new outside five annihilates W_z. Again SEM12 gives exactly thirteen C-live slots. Every original B factor on this new outside five evaluates zero at z: its I factors annihilate W_x and its G factors annihilate W_u, and z lies in both spaces. With source A, selected C and third B this is therefore a precise zero-mu instance at z, preserving all original factors.

Its opposite point weight h'=B(z) is supported on the original H11, so h'≤11. The zero-mu floor gives h'≥8. Every active A column in this new instance is an original H column and annihilates E, which is contained in W_z, so its active A radical rank is at most two. Weight eight transfers to mu one by the earlier large-support theorem; weight nine is excluded by its separate complete obstruction; weight ten is an allowed target. Only h'=11 needs a new contradiction.

## The eleven-to-eleven cycle contradicts code dimensions

If h'=11, every original B_H(z)=1 and the new active set is exactly the original H. The full A_H span contains Ann(W_x), because its C=x contraction is M_x, and its projection to W_x has rank two. Thus its full rank is six. All its columns annihilate E, so its span is exactly Ann(E).

The original zero-mu weight-eleven form gives rank(B_H|W_x)=4. The new zero-mu weight-eleven form gives rank(C_H|W_z)=4. Only H contributes to both full slices C=x and B=z, hence

`sum_H A_h tensor B_h=M_x`, `sum_H A_h tensor C_h=M_z`.

Every C_H(x) and B_H(z) equals one. On V_A times W_x_B times W_z_C, the original I terms vanish through B_I, and the original G terms vanish through C_G⊂D_E⊂Ann(W_z). Thus only these eleven H terms represent the full actual restriction.

All hypotheses of the standalone Cartan cross-code theorem now hold: eleven terms, full first span six, the two opposite radical codes of dimension four, both actual matrix identities, the all-one anchor and the full restriction identity. That theorem forces their code intersection to have dimension at most two, while rank-nullity forces dimension at least three. Contradiction.

Therefore no eleven-to-eleven self-transfer remains. Combining both c(u) cases proves the stated transfer to mu one or weight ten. The argument makes no assumption that either target is already excluded.

## Verification

The source pins every mathematical predecessor and checks all168 ordered actual Cartan configurations, all full D_E inclusions, all annihilator implications and the complete paired H-marker count1584. The new self-cycle invokes the separately proved full-code obstruction; it is not inferred from those scalar markers alone. Both transfers preserve the original eighteen or fewer summands and are valid with full lifts, repeats and any permitted zero projections.

Run `python -B proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point11_rank2_transfer18/verify.py` after freezing. Independent review, full Lean composition and production admission remain pending. The full certified tensor rank remains18–19.
