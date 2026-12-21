# A full-coordinate form for the remaining point-seven P4/H3 common-line branch

This package gives a complete necessary parameterization of the outside I5 and circuit H3 columns in the precise mu-one SEM13 point-seven branch with P4/H3 and a common selected H covector beta annihilating x. It exposes a useful cross-slot equality: **the outside C column at the slot missing from P is one of the three full A_H circuit columns**.

It is a normal form, not an exclusion or a full algorithm. The remaining G10 full factors and every remaining actual tensor equation stay free. Its partial matrix-slice controls are not eighteen-term tensor controls. No global minimum six, preliminary optimality or extension-field classification is used after the stated hypotheses. The certified global interval remains18–19.

## Exact hypotheses and the cross-slot equality

Use the reviewed precise nonzero-relation setup at an actual SEM input x, with radical W and N=Ann(W). Source A has point-five support I, selected B is thirteen-live on W, all B_I|W vanish, A_J(x)=0, and C_I|W=P c with c(x)=1. Assume |P|=4, |H|=3 for H=support(C_J(x)), and C(x)=7. Suppose all selected H restrictions equal nonzero beta with beta(x)=0.

The full defect D has rank at least two. The restricted relation gives sum_H full A_h=0. Thus its three full columns form a rank-two circuit. The selected B radical rank in the C=x slice is one. The defect bound gives active A radical rank at most two. Rank one is the previously reviewed two-active-line obstruction, so the active A radical rank is exactly two.

Write i0 for the unique slot I minus P. The source A=x matrix slice gives

`M_x = sum_(i in I) C_i tensor B_i`.

The B_I map has rank four, kernel exactly P, and B_i0 complements the three-dimensional span of B_P. The C_I map contains N in its full span and has a nonzero radical restriction c; hence its full rank is five. In particular **C_i0 is nonzero and lies in N**.

Comparing the actual C=x slice with the preceding A=x slice gives

`D = sum_P (C_i+A_i) tensor B_i + C_i0 tensor B_i0`.

Apply a physical middle input dual to B_i0 and annihilating B_P. The resulting column is C_i0. Therefore C_i0 belongs to the full A_H span.

The A_H radical rank is at most one because its columns annihilate x and the whole active A radical span is a plane containing a point-one direction. It cannot be zero. If it were zero, D would annihilate W in its first mode. Then the outside term E=M_x+D would also do so; the unique relation among the four B_P columns would force all A_P radical restrictions to be equal. This would give the excluded active rank pair(1,1).

Consequently A_H has full rank two, radical rank one, and a unique nonzero column in N. Its circuit contains every nonzero vector in its full two-plane, so that column is precisely C_i0. After whole-term sorting of H we may write

`A_H=[u0,a,u0+a]`, where `u0=C_i0` and `a in Ann(x) minus N`.

All statements concern original full columns. No equality of merely projected factors is substituted for this full equality.

## Every outside B frame remains present

Use the actual canonical x=64 and W=[1,4,64,128]. Enumerate every four-element circuit P in N and every b0 outside its span. There are105 such unordered circuits and eight b0 choices each, hence840 frames. Sort the circuit columns as b1,b2,b3,b4; any first three are independent and b4=b1+b2+b3. Put B_i0=b0.

The four basis columns b0,b1,b2,b3 determine unique full dual columns u0,u1,u2,u3 by the actual matrix identity

`M_x=sum_(j=0..3) u_j tensor b_j`.

They form a basis of N. Alternation additionally gives u0 in span(b1,b2,b3): evaluate M_x at the physical b0-dual input twice. This is checked literally for all840 frames.

No mode GL4 change fixes or normalizes a frame. All840 original possibilities remain separate. Only actual input automorphisms and whole-term permutations are used. Twenty-eight pinned actual forward/inverse maps cover every SEM input, and all14336 tensor coefficients are checked anew. Arbitrary full covectors pull back bijectively under these maps.

For each frame, a ranges over every vector of Ann(x) minus N, modulo a exchanged with a+u0. These are exactly56 possibilities, corresponding only to swapping H1,H2 with their whole terms. Their full two-planes have all possible N lifts. Across the frame list all840 possible rank-one-projection A_H planes occur.

## Explicit complete parameterization

The index order for I is `[i0,P1,P2,P3,P4]`; for H it is `[H0,H1,H2]`. Fix any one of the840 frames and any of its56 representatives a.

Choose c and e arbitrarily with c(x)=e(x)=1, choose d arbitrarily in Ann(x), choose epsilon in F2^3, and choose nonzero zeta in F2^3. Choose b with any fixed nonzero even radical restriction beta and all four arbitrary N-lift bits. The original selected H line beta itself ranges over all seven nonzero W covectors annihilating x.

Every full outside C column is

`C_i0=u0`, `C_Pj=c+u_j (j=1,2,3)`, `C_P4=c`.

Every full outside A column is

`A_i0=e`, `A_P4=c+d`,

`A_Pj=C_Pj+d+epsilon_j*u0+zeta_j*a (j=1,2,3)`.

The original full H A and B columns are

`A_H=[u0,a,u0+a]`,

`B_H2=b`,

`B_H0=b+b0+sum_j epsilon_j*b_j`,

`B_H1=b+sum_j zeta_j*b_j`.

All three full C_H columns remain arbitrary covectors evaluating one at x, giving21 additional free bits. Every original full A_G,C_G remains in Ann(x), and every full B_G coordinate remains free until its actual equations are imposed.

For each fixed frame/a/beta, the displayed outside/H data have52 free binary coordinates, with zeta restricted to its seven nonzero values. This count excludes the still arbitrary G10 factors and does not claim a full completion parameter count. In particular the full N lifts of c,d,e,b and the three C_H columns are retained independently.

## Why the formulas cover every original lift

The A=x slice determines C_i0=u0 and C_Pj+C_P4=u_j. Thus c=C_P4 is the entire free common lift; it has seven independent coordinates.

The full defect written in the circuit basis is

`D=u0 tensor (B_H0+B_H2) + a tensor (B_H1+B_H2)`.

Its image under the b0-dual input is u0. Since u0,a are independent, the first row factor has b0-coordinate one and the second has b0-coordinate zero. Both row factors lie in N, so uniquely

`B_H0+B_H2=b0+sum epsilon_j*b_j`,

`B_H1+B_H2=sum zeta_j*b_j`.

The second vector is nonzero because rank(D)=2; conversely zeta nonzero gives defect rank two. Set b=B_H2 and compare the remaining three independent b_j coefficients of the two actual slice identities. This gives exactly the displayed A_P formula, with d=A_P4+C_P4 arbitrary in Ann(x). The missing A_i0 is not active in the C=x slice and is an independent point-one vector e.

Thus no unknown full lift was guessed. Sorting P and H only renames whole summands. The normal form derives all identities from the original columns and also permits exactly the free variables described above. It does not assert that each parameter assignment solves the remaining tensor equations.

## Literal and formal calibration

The verifier enumerates all840 frames and all56 full a choices per frame. It checks u0 in span(B_P), the actual four-column dual identities and equality of the complete set of840 possible A_H planes.

For each frame it expands both full x-slice matrix identities as ordinary formal polynomials in34 raw free coordinates: c,d,a,b,epsilon,zeta. The mixed a*zeta and a*b monomials are retained. Every nonconstant coefficient cancels literally, leaving the exact full8-by8 M_x. No Boolean square reduction, negative rank oracle or finite sampling replaces this coefficient identity.

The further13440 deterministic partial controls include varied full lifts and every nonzero zeta. They check both full actual matrix slices, exact active full ranks6/5, radical ranks2/1 and full defect rank two. The independent e and C_H freedoms are justified by their point evaluations and do not enter these matrix identities. These remain partial slice controls, not full algorithms or examples of global rank eighteen.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py`.

Data SHA256: `1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa`.
Verifier SHA256: `2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5`.

Initial freezing and ordinary replay pass in1.686/1.689 seconds. Independent full verification passes in2.215 seconds, audit `655d93c07a66661d5f9c04cc5852da485593e2caf0688563b170bf01f57fbbf1`, receipt `847558c06493a1d44823c0980e14bfc4413b45ca430f817cc8ec5fc6a8ae5d40`. Lean composition is pending. All older mathematical files, positive controls and receipts remain unchanged. The full P4/H3 completion branch remains open.
