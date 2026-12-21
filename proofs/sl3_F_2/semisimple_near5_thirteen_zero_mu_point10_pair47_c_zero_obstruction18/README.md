# Reduced weight ten cannot have paired four/seven with c zero on the Cartan plane

Use the reduced precise zero-mu SEM13 weight-ten form at the original semisimple center x, with original I5,H10,G3. The three full C_G columns are independent, annihilate the Cartan plane E, and all three original A_G evaluations are one at both noncentral semisimple points of E. Suppose those points u,z=x+u have A(u)=4 and A(z)=7. Then the original outside third covector c must be nonzero on E. Equivalently c(u)=c(z)=1. This packet excludes the entire alternative c restricted to E equals zero; the remaining alternative, other paired weights, other transfer targets and global rank eighteen remain separate.

Every factor is a complete original ordinary covector. The proof uses no replacement restricted algorithm, no prescribed factor in a projected zero product and no unproved low-point value at a transferred mu-one target.

## Full original G middle factors vanish on E

At either noncentral point e of E, the actual alternating contraction tau(e,e,V) is zero. Every original I term vanishes through B_I(e)=0 because E is contained in W_x. Every original H term vanishes through A_H(e)=0. Every original G first evaluation is one, so

`sum_G B_g(e) C_g=0`.

The complete original C_G columns are independent. Therefore all three B_g(e)=0. Applying this at u and z gives B_G zero on the full E, including x. This argument needs no near-five orientation and no conclusion about third point weight.

Thus the original B point supports at x,u,z lie entirely in H10. Each original full B_H covector is linear and x=u+z. For every original H slot, its three binary evaluations have total weight zero or two. Hence

`B(x)+B(u)+B(z)<=20`.

The actual B=x slice has rank four. If B(x)=4, tightness would put each active C_H in N_x=Ann(W_x), contrary to every C_H(x)=1. Therefore B(x)>=5, and

`B(u)+B(z)<=15`.

The full H first span has dimension six. Indeed the original C=x contraction is represented exactly by H, so that span contains the actual N_x of dimension four. Its restriction on W_x has rank two in the weight-ten normal form, and its full kernel contains E. Thus its full rank is six and its span is Ann(E).

## The c-zero premise leaves only two third-point pairs

Assume c(u)=c(z)=0. The precise original outside form C_I restricted to W_x=P c makes every original C_I vanish at u,z. The reduced full C_G columns also annihilate E. Hence C(u) and C(z) are supported on H10. Every original C_H(x)=1 and x=u+z, so its u and z evaluations are complementary. Consequently

`C(u)+C(z)=10`.

Each actual point matrix has rank four. Moreover C(u)=4 is impossible alongside A(u)=4: the two tight four-slot supports are disjoint because active opposite factors annihilate their own radical, and their eight-slot union would force eight B radical zeros, contradicting the earlier SEM live-thirteen floor. Thus C(u)>=5 and C(z)>=4. The only possible ordered pairs are (5,5) and (6,4).

## The five/five pair contradicts the original middle code

Apply the [standalone semisimple point-five theorem](../semisimple_point5_opposite_point_lower8_18/README.md) at u with source original C. Its opposite original A point has weight four. The actual near-five orientation must therefore select original A, and its other original B point has weight at least eight. At z the same theorem applies to source original C of weight five and opposite original A of weight seven. Again the other original B point is at least eight.

Thus B(u)+B(z)>=16, contradicting the proved upper bound fifteen. The selected and third roles in both applications are explicit: source C, selected A, other B. No original source point weight is mistaken for a new third point weight.

## The six/four pair contradicts a full six-term matrix slice

Suppose C(u)=6 and C(z)=4. Let H_z be the four original C(z)-active H slots, and let H_u be its six-slot complement in H10. The tight C=z contraction makes the four full original A_Hz columns span exactly N_z=Ann(W_z), and makes each corresponding B_Hz vanish at z.

Since all B_I(z)=B_G(z)=0, the original B(z) support lies entirely in H_u. Its weight is at most six. We exclude each possibility from the actual full matrix:

* Below four violates its rank-four floor.
* At four, every active third factor would belong to N_z. But each is an original C_H with value one at x, while x belongs to W_z, so no such factor belongs to N_z.
* At five, the point profile is source original B of weight five, opposite original A of weight seven and opposite original C of weight four. Both opposite weights are below eight, contradicting the standalone point-five theorem.

Therefore B(z)=6 and every original H_u slot is active. The first span of this B=z expression contains the actual image N_z. The other four original H first columns, on H_z, already span N_z. Thus the first span on H_u contains the entire full H first span; its rank is six. More explicitly,

`span(A_H)=span(A_Hu)+N_z=span(A_Hu)`.

The active full third span contains the intrinsic image N_z of dimension four and an original C_Hu with value one at x outside N_z. Its rank is therefore at least five. A six-term expression for a rank-four matrix must satisfy the Sylvester upper bound

`rank(A_Hu)+rank(C_Hu)<=6+4=10`,

whereas the proved ranks sum to at least eleven. This is a contradiction. All original full first and third lifts remain in this argument.

Both possible c-zero third-point pairs fail. Hence the stated paired-four/seven reduced weight-ten case requires c(u)=c(z)=1.

## Complete calibration and limits

The static checker reconstructs all 168 ordered actual centered Cartan triples (x,u,z) and their complete point images and Ann(E). It checks all 2^20 original ten-slot middle evaluation pairs and their exact three-word weight census. It lists all 1,024 original H third evaluation words and all 13,440 possible B(z)-support subwords in the remaining six/four case, with disjoint negative reasons. The point-five role maps and the final full-span/Sylvester argument are written explicitly above; the finite words do not stand in for them.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. The exact ordinary reduced weight-ten form, earlier SEM completion-live floor and reusable point-five theorem are pinned ancestors. Freeze, ordinary replay, independent semantic review, root replay, Lean composition and production admission remain separate gates. No solver, CNF, proof history or extension-field result is used. The certified global ordinary interval stays 18–19.
