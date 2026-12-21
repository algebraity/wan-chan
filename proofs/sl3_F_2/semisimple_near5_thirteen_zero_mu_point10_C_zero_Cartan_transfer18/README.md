# The third-zero Cartan near-five orientation transfers to mu one

Use the [reduced precise zero-mu weight-ten form](../semisimple_near5_thirteen_zero_mu_point10_reduced_frontier18/README.md)
with original slots I5,H10,G3. The original full C_G columns are independent,
annihilate the Cartan plane E, and all three original A_G columns evaluate
one at each of its two noncentral SEM points. If A(z)=5 at either such point
z and its five outside C columns annihilate W_z, the original expression
transfers to a precise mu-one SEM13 instance. Mu-one targets and the other
near-five orientation remain open. No whole weight-ten exclusion is claimed.

## All three original G middle factors annihilate E

Let u,z=x+u be the two noncentral points of E. At A=u,B=u, the actual
alternating tensor is zero. All original I terms vanish through B_I(u)=0,
and H through A_H(u)=0. All three G first evaluations equal one, so
sum_G B_g(u) C_g=0. Independence of the complete original C_G columns gives
B_G(u)=0. The same argument at z gives B_G(z)=0. Linearity then also gives
B_G(x)=0. This is a full-factor consequence of an actual coefficient
identity; it is not an equality inferred from projected columns.

## The new orientation has zero mu and opposite weight at most ten

At A(z)=5, the outside five are exactly two original I slots and all three
G slots. By hypothesis their full C covectors annihilate W_z. The reviewed
SEM twelve-live exclusion therefore gives selected C radical-live exactly
thirteen. Every outside B(z) evaluation is zero: original B_I annihilates
W_x containing z, and the G assertion was just proved. Thus the same whole
expression is a precise zero-mu instance at z, in source A, selected C,
other B modes.

Moreover every B_I(z) and B_G(z) is zero, so the new third point support
lies entirely in the ten old H slots. Its weight k is at most ten. The
[small-support theorem](../semisimple_near5_thirteen_zero_mu_small_support18/README.md)
gives k at least eight. Weight eight
[transfers to mu one](../semisimple_near5_thirteen_zero_mu_large_support18/README.md),
and [weight nine is impossible](../semisimple_near5_thirteen_zero_mu_point9_obstruction18/README.md).
Only k=10 requires a new composition below.

## Ten old H slots contradict the original Cartan code obstruction

If k=10, every B_H(z)=1. Originally every C_H(x)=1. The two full slices
are therefore sum_H A_h tensor B_h=M_x and sum_H A_h tensor C_h=M_z.
The old weight-ten form gives rank B_H(W_x)=4; the new weight-ten form at
z gives rank C_H(W_z)=4. The complete original A_H span has rank six:
it contains the actual four-dimensional image Ann(W_x), its restriction
to W_x has rank two, and every A_H annihilates E.

On the actual cross restriction V_A times W_x_B times W_z_C, I vanishes
through B_I and all three G vanish through C_G. This latter assertion uses
the assumed C-zero near-five orientation: all G are among its outside
five. Hence the cross restriction is represented by the ten old H terms
alone, with every full original covector retained.

These are exactly the hypotheses of the
[original Cartan code obstruction](../semisimple_Cartan_cross_kernel_obstruction_F2/README.md):
ten terms, full first rank six, two rank-four evaluation codes, the two full
slices, both all-one anchor words, and no other cross contribution. Its
code intersection has dimension at least three, contradicting the actual
Cartan commuting-graph bound of two. Thus k=10 is impossible. Every
remaining instance in the stated orientation transfers through k=8 to
precise mu one, without changing any original factor or the term count.

## Calibration and limits

The verifier covers all28 original SEM inputs, all three centered Cartan
planes at each, all15 full C_G spaces in each plane, and both possible
noncentral target points. These give2,520 physical domain/target pairs.
Only504 satisfy the necessary C-zero space inclusion; the other2,016
cannot realize the stated orientation. Every independent original C_G basis
in a retained space is allowed. The coefficient-word checks use each full
space basis only to calibrate that independence forces its scalar relation
word to be zero, without choosing the decomposition's basis.

All original I/H/G full factors, arbitrary first and middle lifts, repeats
and projected zero products remain retained subject to the pinned form.
Neither504 nor2,520 counts decompositions. The B-zero orientation and the
paired A weights4/7 remain separate; the45 output domains are not removed
wholesale. This composition uses the established analytic SEM12/FLAG chain,
and introduces no solver or new global rank premise.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Independent review, root
replay and actual Lean composition remain separate gates. The certified
global ordinary tensor-rank interval remains18–19.

Independent semantic and finite review: PASS. See [the complete independent review](INDEPENDENT_REVIEW.md) and `independent_audit.py` / `independent_audit.json`. Frozen source, data and original verification receipt were preserved.
