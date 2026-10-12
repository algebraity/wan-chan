# Normalize the Hankel coordinates to an output parity check

Status: complete constructive analytic factor normalization and Boolean extension specification. Formal verification of the field construction, joint reselection and emitted literals is required for certified use. No lower-sixteen bound, pair-product independence or rank-five assertion about the actual Hankel quotient is assumed.

Use an exact formula with the existing three-evaluation shape, and retain all of its input and output factors. Let \(D\in F_2^{25\times13}\) be its actual [Hankel quotient tail matrix](../hankel_rank_five_tail_factorization/proof.md). Let \(X\in F_2^{13\times8}\) have rows

\[
 X_{s,k}=(w_{s+3})_{k+1},\qquad s=0,\ldots,12,\quad k=0,\ldots,7.
\]

These are exactly the actual eight free output coordinates in the [profile projection](../output_profile_projection/proof.md). The existing profile support bounds imply that the linear map \(q\mapsto Xq\) is injective: a nonzero kernel vector would have profile weight zero, contrary to its positive lower number. Thus \(\operatorname{rank}X=8\). This conclusion does not require the thirteen profile rows to be distinct or individually nonzero.

There is also a direct rank-eight certificate from the actual coefficient equations, avoiding any finite output-support premise. For actual degree \(k\), let \(\operatorname{base}(k)\) be the input pair used in the Hankel quotient, and define the thirteen-by-eight matrix

\[
 R_{s,j}=u_{s+3,a}v_{s+3,b}+u_{s+3,c}v_{s+3,d},\quad
 (a,b)=\operatorname{base}(j+1),\quad(c,d)=\operatorname{base}(9).
\]

All three prefix product matrices have equal entries at these two middle-degree bases, so their differences vanish. The exact coefficient equations then give \(X^TR=I_8\): the degree-\((j+1)\) coefficient projects to coordinate \(j\), and the degree-nine coefficient projects to zero on coordinates one through eight. Thus \(X^T\), and therefore \(X\), has rank eight directly. This is the actual recovery identity already used by the existing Hankel factorization proof.

The actual equal-degree coefficient equations give \(DC^T=0\) for the full eleven-coordinate tail output matrix \(C\). Restricting to its eight actual coordinates one through eight gives

\[
 DX=0.
\]

We can normalize the existing \(D=BZ\) factors so that \(Z\) is a full-rank parity-check matrix of the output code, its five selected columns are an identity minor, and the five selected tail indices are strictly increasing.

## A full-rank output syndrome matrix

The image \(U=\operatorname{range}X\subset F_2^{13}\) has dimension eight. Choose a linear isomorphism \(F_2^{13}/U\cong F_2^5\) and compose it with the quotient map. Its matrix \(H\in F_2^{5\times13}\) is surjective, has rank five and has kernel exactly \(U\). Therefore

\[
 HX=0,\qquad \ker H=\operatorname{range}X.
\]

The map \(D:F_2^{13}\to F_2^{25}\) vanishes on \(U\), by \(DX=0\), so it factors through \(H\). For clarity, if \(y\in F_2^5\), choose any \(t\) with \(Ht=y\) and define \(Ay=Dt\). If \(t'\) is another choice, then \(t-t'\in\ker H=U\), so \(Dt=Dt'\). The map is well defined and linear, giving \(A\in F_2^{25\times5}\) with

\[
 D=AH.
\]

No assertion about \(\operatorname{rank}D\) or injectivity of \(A\) is needed.

## Five actual selected columns and systematic coordinates

Since \(H\) has rank five, choose five independent actual columns. Their indices are distinct; order them increasingly as \(\kappa_0<\cdots<\kappa_4\) in zero through twelve. Let \(E\in F_2^{5\times5}\) be the matrix with these selected columns in this order. It is invertible. Set

\[
 Z=E^{-1}H,\qquad B=AE.
\]

Then

\[
 BZ=D,\qquad ZX=0,\qquad
 Z_{j,\kappa_d}=[j=d],\qquad
 B_{r,d}=D_{r,\kappa_d}.
\]

The third identity follows from \(E^{-1}E=I\), and the fourth follows from \(AE_d=AH_{\kappa_d}=D_{\kappa_d}\). Thus the old actual-column selector conditions and the old selected-column unit-coordinate conditions hold. All five selectors are distinct, so the old duplicate-coordinate-row conditions have false guards and impose no additional requirement.

The new \(Z\) has rank five and kernel exactly \(\operatorname{range}X\); its full rank is also certified by the displayed identity minor. This does not imply that \(B\) or \(D\) has rank five. In particular if \(D=0\), one may have \(A=B=0\) and the same full-rank \(Z\), with five distinct selected indices. The zero quotient is therefore covered by this construction without padding, a lower-bound premise or a special zero-coordinate convention.

Every \(Z\) column is nonzero whenever the original profile support lower numbers are at least two. If a column \(Z_s\) were zero, then \(e_s\in\ker Z=\operatorname{range}X\). Its unique nonzero label preimage would have profile weight one, contradicting its lower number. Hence the earlier nonzero-coordinate clauses are compatible. If the fixed actual formula also has focused tail-product avoidance, its actual \(D_s\) and therefore each selected \(B_d=D_{\kappa_d}\) are nonzero; those old necessities are retained as well.

The normalization chooses five columns of the output syndrome matrix as a basis. It does not require five independent columns of \(D\). The original actual-column selector clauses require equality to selected \(D\) columns, rather than their independence, so the construction satisfies exactly those old clauses even when \(D\) has smaller rank.

## Exact output-kernel parity clauses

For each \(d=0,\ldots,4\), free actual output coordinate \(k=0,\ldots,7\), and tail position \(s=0,\ldots,12\), add an exact AND state

\[
 T_{d,k,s}=Z_{d,s}\land w_{s+3,k+1}.
\]

These are 520 states and 1,560 exact AND clauses. For each of the forty pairs \((d,k)\), compute the XOR of its first twelve products using eleven exact XOR states:

\[
 q_1=T_0\mathbin{\mathrm{xor}}T_1,\qquad
 q_j=q_{j-1}\mathbin{\mathrm{xor}}T_j\quad(j=2,\ldots,11).
\]

Require \(q_{11}=T_{12}\) by its two binary equality clauses. Under the actual Boolean-to-\(F_2\) map, the chain and equality express exactly \(\sum_{s=0}^{12}Z_{d,s}X_{s,k}=0\). There are 440 XOR states, 1,760 XOR clauses and eighty binary final clauses. The exact kernel packet therefore adds 960 variables, 3,400 clauses and

\[
 520\cdot7+1760\cdot3+80\cdot2=9080
\]

signed literals. It uses the existing factor-coordinate bits and the existing actual output primaries; neither is replaced by a separate unconstrained profile.

For each adjacent selected position \(d=0,\ldots,3\) and actual index \(s=0,\ldots,12\), add

\[
 \neg S_{d,s}\lor\neg S_{d+1,s}.
\]

Together with the old exactly-one selectors and nondecreasing-index clauses, these 52 binary clauses give strictly increasing selected indices. They use no new variables and 104 signed literals. The combined kernel and strict-selector packet thus adds 960 variables, 3,452 clauses and 9,184 signed literals.

## Joint factor reselection

Fix any satisfying formula assignment before the Hankel factor packet, including all approved normalizations, baseline pair products, input and output support states, mask-line states and tail comparators. Its actual \(X\) and \(D\) remain fixed. Choose \(H,E,A,B,Z,\kappa\) by the preceding construction. Assign the old selectors to exactly these strictly increasing \(\kappa\) indices. Assign the old factor bits to the new \(B,Z\), recompute their factor-AND and later XOR states, and keep every first quotient XOR state \(q_1=D_{r,s}\) at its old forced value. The old Hankel equalities hold because \(D=BZ\), and all old selector and selected-coordinate clauses hold by the displayed identities.

Choose the new product and XOR states from their actual Boolean values. The new output-kernel equalities hold because \(ZX=0\), and the strict-selector clauses hold because the five indices are distinct. Thus one simultaneous assignment satisfies all old clauses and the new ones. Starting with any old factor assignment allows the same construction after reselecting \(B,Z\), selectors and their dependent auxiliaries; retaining an arbitrary old choice of those coordinates is unnecessary. Every formula primary and every pre-Hankel state is retained. Projection of any new satisfying assignment preserves the old clauses.

Certified use must prove this precise existential reselection statement, the actual rank-eight profile and \(DX=0\) bridges, and the existing selected-coordinate semantics. Its literal audit must bind the five-by-thirteen old \(Z\) bits, actual output coordinates one through eight at tails three through fifteen, all 520 products, each eleven-state XOR chain, the final equalities and all 52 strict-selector exclusions. No tail input or output ordering is changed by this normalization.
