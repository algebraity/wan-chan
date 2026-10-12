# Unit coordinates for selected Hankel columns

Status: complete constructive analytic factor-coordinate refinement and exact Boolean specification. Formal verification and literal binding are separate requirements for certified use. The proof imposes no lower-sixteen, full-rank or nonzero-column premise.

Assume the existing [selected-column factorization](../hankel_column_basis_selection/proof.md):

\[
 D=BZ,\quad B_{r,d}=D_{r,\kappa_d},\quad
 0\leq\kappa_0\leq\cdots\leq\kappa_4\leq12.
\]

Here \(D\) is twenty-five-by-thirteen, \(B\) is twenty-five-by-five and \(Z\) is five-by-thirteen, over the actual field \(F_2\). The sixty-five old selectors \(S_{d,s}\) select exactly \(s=\kappa_d\). Neither the selected distinct columns nor \(B\) are assumed independent.

Call \(d\) active if it is the first occurrence of its selected index. Since the indices are sorted, zero is active, and for \(d>0\) activity is equivalent to \(\kappa_d\ne\kappa_{d-1}\). We can retain \(D,B\) and every selector, while choosing new coordinates \(\widehat Z\) satisfying:

\[
 \widehat Z_{j,\kappa_d}=[j=d]\quad\text{for each active }d,
 \qquad
 \widehat Z_{d,s}=0\quad\text{for every inactive }d\text{ and every }s.
\]

The brackets denote an actual field zero or one. Thus an actual selected column has the unit coordinate at its first occurrence; repeated occurrences have zero coordinate rows. These predicates choose coordinates of the selected columns and eliminate duplicate-coordinate rows. They do not assert uniqueness of coordinates for all other columns when distinct selected columns are dependent.

## Combine duplicated coordinates, then prescribe the selected columns

For each \(d\), let \(a(d)\) be the first position with \(\kappa_{a(d)}=\kappa_d\). It is active. Define intermediate coordinates for each actual tail column \(s\) by

\[
 \widetilde Z_{d,s}=
 \begin{cases}
 \displaystyle\sum_{e:\,a(e)=d}Z_{e,s},&d\text{ active},\\
 0,&d\text{ inactive}.
 \end{cases}
\]

All positions of one selection group have the same \(B\) column, because \(B_e=D_{\kappa_e}=D_{\kappa_{a(e)}}=B_{a(e)}\). Rearranging the finite sums gives

\[
 \begin{aligned}
 (B\widetilde Z)_{r,s}
 &=\sum_{d\text{ active}}B_{r,d}\sum_{e:\,a(e)=d}Z_{e,s}\\
 &=\sum_eB_{r,a(e)}Z_{e,s}
 =\sum_eB_{r,e}Z_{e,s}=D_{r,s}.
 \end{aligned}
\]

For each actual column index \(s\), if \(s=\kappa_d\) for some active \(d\), replace its intermediate coordinate column by \(\widehat Z_s=e_d\). Such an active \(d\) is unique. Otherwise retain \(\widehat Z_s=\widetilde Z_s\). In the replaced case,

\[
 (B\widehat Z)_s=Be_d=B_d=D_{\kappa_d}=D_s.
\]

In the retained case the preceding finite-sum identity gives the same result. Hence \(B\widehat Z=D\). Every inactive row is zero in retained columns by definition of \(\widetilde Z\), and in replaced columns because their unit position is active. All stated coordinate predicates follow.

This also covers \(D=0\). The selected \(B\) columns are then all zero. If all five indices equal zero, choose the actual column zero's coordinate to be \(e_0\); all other coordinates can be zero. Its product with \(B=0\) still vanishes. More generally the displayed construction works for any old selector choices, even if several distinct selected indices correspond to zero actual columns: each receives its own active unit coordinate and the zero \(B\) still reconstructs every zero column. It is not necessary to retain the old \(Z=0\) convention or assume the factor-coordinate rank equals \(\operatorname{rank}D\).

## Exact clauses using the old selectors

For \(d=0\), \(s=0,\ldots,12\) and \(j=0,\ldots,4\), add

\[
 \neg S_{0,s}\lor \ell_{j,0,s},
\]

where \(\ell_{j,d,s}\) is the positive literal \(Z_{j,s}\) if \(j=d\), and the negative literal \(\neg Z_{j,s}\) otherwise. These are the 65 binary clauses asserting the first selected column's unit coordinates.

For each \(d=1,\ldots,4\), actual index \(s\), and coordinate \(j\), add

\[
 \neg S_{d,s}\lor S_{d-1,s}\lor\ell_{j,d,s}.
\]

These 260 ternary clauses impose the unit column exactly when \(d\) selects \(s\) and its previous position does not. By exactly-one selection and sorted indices, this is precisely the active case. In the inactive case the guard is true and imposes no conflicting unit column.

For each \(d=1,\ldots,4\), selected index \(s\), and actual column \(t=0,\ldots,12\), add

\[
 \neg S_{d-1,s}\lor\neg S_{d,s}\lor\neg Z_{d,t}.
\]

These 676 ternary clauses set a duplicated selection's entire coordinate row to zero. The joint construction satisfies every displayed clause. They use no new variables and add

\[
 65+260+676=1001\quad\text{clauses},\qquad
 65\cdot2+(260+676)\cdot3=2938\quad\text{signed literals}.
\]

## Joint assignment scope

Start with any satisfying assignment of the old normalized formula packets, the Hankel factor packet and the sorted actual-column selector packet. Retain every formula primary and every pre-Hankel auxiliary, all first quotient XOR states \(q_1=D_{r,s}\), all \(B\) coordinates, and every old selector. The old gates and selector equalities therefore still fix the same actual \(D\) and selected \(B\).

Replace only \(Z\) by the constructed \(\widehat Z\), and recompute its factor-AND states and the later factor XOR states \(q_2,\ldots,q_5\). The final equalities hold because \(B\widehat Z=D\). This satisfies the unchanged Hankel and selector packets together with all new coordinate clauses. Projection of a new satisfying assignment recovers the old clauses. Thus the refinement preserves satisfiability over the unchanged formula assignment, but need not extend an arbitrary old factor assignment without changing \(Z\) and its dependent auxiliaries.

Certified use must prove this exact reselection statement, bind each selected actual tail index to the existing sixty-five selectors, and authenticate the existing five-by-thirteen \(Z\) primary coordinates and all clause signs. No new sorting of actual tail rows or selected indices occurs in this refinement.
