# Select the Hankel factor basis from actual tail columns

Status: complete constructive analytic proof and exact Boolean extension specification. Formal verification and the emitted-literal audit are separate requirements for certified use. No lower-sixteen premise, independent pair-product normalization, or nonzero quotient-column premise is used.

Let \(D\in F_2^{25\times13}\) be the actual tail matrix of the [twenty-five-row Hankel quotient](../hankel_rank_five_tail_factorization/proof.md). Its columns are numbered zero through twelve, corresponding to actual formula slots three through fifteen. That proof gives \(\operatorname{rank}D\leq5\) for every exact formula in the three-evaluation shape. The existing factor packet imposes \(D=BZ\), with \(B\in F_2^{25\times5}\) and \(Z\in F_2^{5\times13}\).

We prove that such a factorization can always be chosen with each of the five columns of \(B\) equal to an actual column of \(D\), and with their five selected indices in nondecreasing order. Repeated selections are allowed. The new conclusion is existential over the factor coordinates for each fixed actual formula; it need not hold for an arbitrary previously chosen factorization.

## Choose and pad an actual column basis

Write \(t=\operatorname{rank}D\). If \(t>0\), choose a basis of the column span from the actual columns of \(D\). This can be constructed by scanning the thirteen columns in order, adding a column exactly when it is outside the span of those already selected. At the end every actual column is in the selected span, the selected columns are independent, and their number is \(t\leq5\).

Let the selected indices be \(k_0<\cdots<k_{t-1}\). Define five indices by

\[
  \kappa_d=
  \begin{cases}
    k_d,&d<t,\\
    k_{t-1},&t\leq d<5.
  \end{cases}
\]

All five are actual indices in zero through twelve and they are nondecreasing. Set \(B_{r,d}=D_{r,\kappa_d}\). For each actual column \(s\), express \(D_s\) in the selected basis; put its \(t\) coordinates in the first \(t\) entries of \(Z_s\) and set the remaining \(5-t\) coordinates to zero. Then

\[
 (BZ)_s=\sum_{d<t}D_{k_d}Z_{d,s}=D_s.
\]

Padding by repeated columns is harmless because their corresponding rows of \(Z\) are zero.

If \(t=0\), every actual column of \(D\) is zero: its column span has dimension zero and therefore is the zero subspace. Choose \(\kappa_d=0\) for all five positions and set \(B=0\), \(Z=0\). Again \(B_d=D_{\kappa_d}\), the indices are nondecreasing, and \(BZ=D\). This treats the zero matrix without a nonexistent basis index or a nonzero-column assumption.

Equivalently, any actual column basis may first be padded by repeated selected columns and then sorted. The same permutation of the five columns of \(B\) and the five rows of \(Z\) leaves \(BZ\) unchanged. The ordered construction above makes this extra permutation unnecessary.

## Exact selectors and guarded equalities

Allocate sixty-five Boolean selectors \(S_{d,s}\), for \(d=0,\ldots,4\) and \(s=0,\ldots,12\). For each \(d\), impose exactly one selected actual index using

\[
 \bigvee_{s=0}^{12}S_{d,s},\qquad
 (\neg S_{d,s}\lor\neg S_{d,s'})\quad(s<s').
\]

For each of the four adjacent pairs \(d,d+1\), impose

\[
 \neg S_{d,s}\lor\neg S_{d+1,s'}\qquad(s>s').
\]

Together with exactly-one selection these are precisely the nondecreasing-index requirement; equality of adjacent indices remains permitted.

For each row \(r=0,\ldots,24\), factor column \(d\), and actual tail column \(s\), impose

\[
 (\neg S_{d,s}\lor\neg B_{r,d}\lor D_{r,s}),\qquad
 (\neg S_{d,s}\lor B_{r,d}\lor\neg D_{r,s}).
\]

Here the signed literals for \(D_{r,s}\) refer to the existing first XOR state \(q_1\) of the Hankel factor packet. That state is already exactly the XOR of the two actual baseline pair-product atoms defining this quotient entry. It is not a free new representation of \(D\). When the selector is true these two clauses enforce \(B_{r,d}=D_{r,s}\); when it is false both clauses hold automatically. Setting \(S_{d,s}\) true exactly when \(s=\kappa_d\) satisfies every new clause for the displayed factorization.

There are \(5\cdot13=65\) fresh variables and

\[
 2\cdot25\cdot5\cdot13
 +5+5\binom{13}{2}+4\binom{13}{2}
 =3250+5+390+312=3957
\]

new clauses. The signed literal count is

\[
 3250\cdot3+5\cdot13+(390+312)\cdot2=11219.
\]

There are no fresh gates for the quotient entries, factor coordinates, or factor products in this selection packet.

## Preserve the formula while reselecting factor auxiliaries

Fix any satisfying assignment before the Hankel factor packet. Retain all its primary coefficients and all its existing auxiliary values, including every baseline pair-product atom, normalized evaluation state, input-support state, output-support state and tail comparator. Its actual quotient \(D\) remains fixed. Choose \(\kappa,B,Z\) by the construction above.

In the Hankel factor packet, set its factor-coordinate bits to these new \(B,Z\), recompute each factor-AND state, and recompute the later XOR states \(q_2,\ldots,q_5\). The first XOR states \(q_1=D_{r,s}\) retain their existing forced values. The equality at the end of each chain holds because the new factorization still gives \(D=BZ\). Now add the selector assignment just described. This is a simultaneous satisfying assignment for the unchanged earlier packets, the original Hankel factor packet and the new selection packet.

Starting instead from an arbitrary satisfying assignment that already includes the Hankel packet gives the same result after reselecting its factor coordinates and dependent gate states. It is unnecessary, and generally impossible, to preserve an arbitrary old choice of \(B,Z\). Thus the exact extension statement preserves every pre-Hankel variable and every first quotient XOR state, while existentially replacing the old factor coordinates and their dependent auxiliaries. Projection of any satisfying new assignment satisfies both the prior packets and the original Hankel factor packet.

Certified application must prove this quantified reselection statement and authenticate the old \(q_1\), \(B\), and \(Z\) literal intervals, the selector order, the thirteen actual tail indices, and all clause counts. The construction changes no input or output factor of the underlying formula, so it preserves the existing normalization and support constraints without another permutation of the tails.
