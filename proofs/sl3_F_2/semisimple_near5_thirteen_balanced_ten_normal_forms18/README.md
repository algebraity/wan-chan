# Full outside-frame identity and regular inside count nine in balanced SEM13

Use the ordinary balanced SEM13 support at a semisimple input x: selected B is thirteen-live on W, the five outside slots I are precisely both opposite point-five supports, and every A_J,C_J annihilates x. All conclusions below retain the original full factors. No restricted thirteen-term minimality, universal no-FLAG-five, global minimum-six, global lower-eighteen or new SEM12 own-six premise is used. This packet does not exclude the balanced weight-ten branch.

## A complete full-coordinate outside preimage

The two opposite x contractions and symmetry give

`M_x = A_I B_I^T = B_I C_I^T = B_I A_I^T`.

The selected five columns have rank four and sum zero, since both outside point supports are all five slots and the actual diagonal contraction vanishes. Their unique kernel is therefore the all-ones vector. Thus `B_I(A_I+C_I)^T=0` forces one common **full covector** d with C_i=A_i+d for every outside slot. Its x evaluation is zero. This strengthens the common W-line statement without fixing any full extension.

Permute complete outside terms to one of the168 unordered binary five-circuits spanning Ann(W). Every four columns in such a frame are independent. Label B1..4 as a basis and B5 as their sum, and put a=A5. The equation M_x= A_I B_I^T uniquely determines four covectors u_j in Ann(W), with u5=0, by

`M_x = sum_(j=1..4) u_j tensor B_j`.

All full outside factors are then

`A_i=a+u_i`, `C_i=a+d+u_i`,

where a is arbitrary with a(x)=1 and d is arbitrary in Ann(x). These are fourteen independent binary parameters. Conversely these formulas give both actual x matrix slices and all balanced outside point evaluations, so the parameterization is complete at that level. No individual original lift is discarded or normalized by an input-mode GL transform. All other tensor equations remain necessary.

Define the fixed full tensor Q_frame=sum u_i tensor B_i tensor u_i. The full outside contribution is exactly

`F_I = a_A tensor M_x,BC + M_x,AB tensor (a+d)_C + Q_frame`.

The common quadratic terms cancel because sum B_i=0. Thus the full512-coordinate outside tensor is affine in all fourteen a,d parameters. The data checks all4704 literal input/frame choices and complete degree-two affine controls: the origin, fourteen single bits and all91 two-bit assignments. Every original a,d value is covered by the proved polynomial identity, rather than sampled by a preferred frame.

## Full formal diagonal, including unreduced squares

On a formal input Z, the outside diagonal is

`F_I(Z,-,Z) = d(Z) M_x(Z,-) + M_x(Z^[2],-)`.

Here Z^[2] means coordinatewise formal squares. Indeed sum B_i u_i(Z)^2 has square coefficient at Z_j^2 equal to M_x(e_j,-); this follows from the exact full matrix identity and the binary fixed frame coefficients. All mixed terms from common a cancel, leaving d(Z)M_x(Z,-). Consequently all thirteen inside terms must satisfy this same full eight-coordinate ordinary quadratic identity. It is independent of a and of the chosen binary five-frame. No Boolean identity Z_j^2=Z_j is used in the formal formula. At an actual binary input v it specializes to `(1+d(v))M_x(v,-)`.

The finite calibration enumerates binary frames. No global extension-field statement is asserted. The formal polynomial identity itself retains every square coefficient and all full selected-output coordinates.

## At selected point weight ten, both opposite regular inside counts are at least nine

The [direct upper-ten proof](../semisimple_near5_thirteen_balanced_point_upper10_18/README.md) supplies the actual regular pair y,z=x+y in W and proves both selected B weights at least eight when k=B(x)>=8. If k=10 their sum is at most26-k=16, so both weights equal eight. The selected J restrictions on W_y=span(x,y)=W_z therefore have exactly three nonzero types, of multiplicities five, five and three: `(B(x),B(y))=(1,0),(1,1),(0,1)`. In particular no J column vanishes on this radical.

The same upper-ten proof gives both opposite inside counts j>=7 at this pair. If one count equals seven, choose w=y or z where that family's common outside five-slot evaluation is zero. Its full weight at w is seven, supported inside J. Near rank six forces either selected B or the other opposite family to vanish on W_w on all seven active slots. The selected option would require seven B_x-zero J slots, but only three exist. The other option leaves its inside count at most13-7=6, contradicting its lower bound seven. Thus both inside counts are at least eight.

If one inside count equals eight, again choose w with its outside I contribution zero. Every eight-slot subset of J has selected B radical rank two, because all thirteen radical projections are nonzero and no line has more than five columns. The other opposite radical restriction is nonzero: its inside count is at least eight and only five J slots lie outside the active set. Thus the two active opposite radical ranks sum to at least three. A rank-six eight-term factorization permits total defect at most two. Contradiction. Hence both opposite inside counts are at least nine.

All1287 eight-slot subsets are explicitly calibrated against the5/5/3 projection list. The argument fixes no full lift and uses no scalar count classification beyond the stated pair multiplicities. Other weights and the nonzero-defect SEM13 branch remain separate. Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_normal_forms18/verify.py`. The [independent review](INDEPENDENT_REVIEW.md) passes; Lean composition remains pending and global rank remains18–19.
