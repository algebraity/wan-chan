# A lower bound of 13 for multiplication restricted to ker(a2)

**Status:** Complete analytical proof, manually reviewed by Agents 2 and 4; pending Agent 3 kernel/semantic approval. No reported author lower bound is assumed. The sole nontrivial generic analytic lemma
needed below is the ordinary binary square-zero pencil bound n+rank(N),
proved in [the unconditional square-zero pencil argument](../square_zero_pencil_bound/proof.md). Its generic linear-operator proof has passed the pinned Lean kernel in scratch; the complete tensor/support chain remains pending formal approval. All orbit identities below must also
receive field-semantic and kernel verification before solver use.

Let A=F2[x]/x^6. Write R(S) for the ordinary rank of S×A→A multiplication.
Input forms may be arbitrary and independent of the second forms. A
first form which vanishes on S contributes a zero tensor and can be removed.
All nonzero first forms on S are counted, with repetitions allowed.

## Two three-dimensional base restrictions

For z=x^3 or z=x^3+x^4, let S_z=span(1,x,z). Its seven hyperplanes are
labelled by the nonzero covectors in the coordinate basis (1,x,z).

| covector | spanning pair for its kernel | lower bound |
|----------|------------------------------|-------------|
| (1,0,0) | x,z | 7 |
| (0,1,0) | 1,z | 9 |
| (1,1,0) | 1+x,z | 9 |
| (0,0,1) | 1,x | 9 |
| (1,0,1) | 1+z,x | 9 |
| (0,1,1) | 1,x+z | 9 |
| (1,1,1) | 1+x,x+z | 9 |

The fourteen actual base planes are recorded in [base_plane_certificate.json](base_plane_certificate.json), with three explicit invertible contraction minors per plane and the four ordinary square-zero output normalizations. The read-only [verify_base_planes.py](verify_base_planes.py) checks these actual truncated-product matrices independently. Thus each needed rank lower bound has a concrete finite certificate, rather than relying on a general valuation theorem.

For a two-dimensional input space with its three nonzero vectors, every
nonzero first scalar form is active on exactly two of them. Consequently
any ordinary formula of length r satisfies 2r≥the sum of those three
contraction ranks, even if some first forms vanish identically.

For the first row the ranks are 5,3,5, yielding r≥7. For each of the last
four rows the ranks are 6,5,6, yielding r≥9. In the two remaining rows
the first generator u is a unit, while z is square-zero of valuation3.
Postcomposing output by multiplication by u^-1 identifies the pencil
with (I,N), N=L_(z/u). Its square is zero and its rank is3. The generic
square-zero pencil lemma yields r≥6+3=9.

For a formula of original length r, let m_0 count its first forms vanishing
on S_z and put r'=r−m_0. Deleting those zero terms leaves an exact formula
of length r'. Let m_h count each of the seven possible nonzero first forms.
Restricting to ker(h) deletes these m_h terms as well, so
r'−m_h≥the corresponding row's lower bound. The multiplicities sum to r'.
Summing the seven inequalities gives

7r'−r' ≥ 7+6·9 =61.

Thus 6r'≥61 and r≥r'≥11. More strongly, at least11 first forms must be
nonzero on S_z. This proves both base claims using contraction ranks and
the square-zero pencil lemma, without any DFS.

## Three four-dimensional restrictions

Define

S69=ker(a2,a4)=span(1,x,x^3,x^5),
S70=ker(a2,a3+a4)=span(1,x,x^3+x^4,x^5),
S71=ker(a2,a5)=span(1,x,x^3,x^4).

Canonical representatives of their nonzero first forms have zero in the
constraint pivot positions. In each case, eight forms involve the final
listed basis direction. The finite tables exported from the authenticated
certificate map their kernels, by actual unit and algebra-automorphism
isotopies, to S_z with z=x^3 or x^3+x^4. These maps alone are used, rather
than the author's reported rank numbers or proof trees.

Suppose S69 multiplication had a formula of length r≤11. A term with
one of its eight final-direction forms would vanish on the corresponding
kernel, leaving at most r−1≤10 terms, contradicting the proved lower11
for that kernel. Therefore every first form vanishes on x^5. The formula
then gives zero for x^5·1, whereas the actual product is x^5≠0.
The same argument works for S70 with x^5 and S71 with x^4. Thus all three
restrictions have rank at least12. This argument uses input injectivity,
not an extra count or an enumeration of multisets.

## Five-dimensional target ker(a2)

Let S79=ker(a2)=span(1,x,x^3,x^4,x^5). Its canonical first forms have
bit2=0. There are24 forms with at least one of bits4 and5 nonzero.
Their kernels are explicitly isotopic to S69, S70 or S71 by the24
exported witness pairs. If a formula of length r≤12 contained any such
form, deleting that term on its kernel would contradict the established
lower12 there. All surviving first forms therefore use only bits0,1,3
and vanish on x^4 and x^5. This contradicts x^4·1=x^4≠0. Hence

R(ker(a2)×A→A)≥13.

The entire needed finite transport consists of8+8+8+24=48 witnessed
subspace identities. The original151-leaf proof and its1001-leaf recursive
closure are unnecessary premises of this reduction.

## Exact symmetry-table semantics

The source query index q selects y=2+4q and the automorphism phi_y(x)=y.
The source store index s selects the unit u=1+2s. Their action on dual
constraint rows is

v ↦ L_u^T (phi_y^-1)^T v.

Indeed the author's query acts by (phi_y^-1)^T and its inverse-store action
is L_u^T. Each map is invertible and has a matching ordinary tensor isotopy.
Row-reducing the transformed constraints merely chooses another basis of
the same annihilator, so it preserves the constrained input subspace.

For the ordinary algebra product, phi_y is accompanied by phi_y on the
second input and inverse phi_y on the output under precomposition; a
first multiplication by a unit has a compensating output or second-input
unit map. These are ordinary bilinear transports. A diagonal automorphism
on the Frobenius trilinear tensor would require separate compensation;
that unrelated shortcut is not used for these subspace transports.

The retained [injectivity_witnesses.json](injectivity_witnesses.json), [injectivity_matrices.json](injectivity_matrices.json), and read-only [verify.py](verify.py) supply
the48 exact finite identities. Full formal approval still requires linking
these field maps to restricted ordinary formulas, the explicit contraction
minor bounds, the generic square-zero pencil bound, and the support-counting
arguments above. No external reported rank or external checker is trusted.

The independent read-only checker reconstructs and compares [injectivity_matrices.json](injectivity_matrices.json), recording the actual ordinary maps

P=phi_y^-1 composed with L_u,
Q=phi_y^-1,
H=L_(u^-1) composed with phi_y.

They satisfy H((Pa)(Qb))=ab for all a,b. Their first-form pullback is
P^T=L_u^T (phi_y^-1)^T, exactly the table above. The checker verifies each
map's invertibility, all 36 basis-input products (216 coefficients), the
annihilator equality on every one of the64 field vectors, and the exact
exclusion coverage. Thus an eventual formal proof need not trust the
author's automorphism numbering or reconstruct the source's RREF algorithm.

## Equivalent support formulation for the formal proof

Every statement above can be strengthened to a lower bound on the number
of first forms active on the indicated subspace, in an arbitrary exact
formula for the full T6 multiplication tensor. A form is active on S when
its restriction to S is nonzero. No reindexing or deletion is needed for
this formulation.

For S_z, summing its seven plane-support lower bounds counts each nonzero
restricted first form exactly six times and each zero restriction zero
times. Thus 6·support(S_z)≥61 and support(S_z)≥11. For each of the three
four-dimensional spaces S, suppose support(S)≤11. An active form involving
its last basis direction vanishes on a transported copy of S_z, so support
on that copy is at most10, a contradiction. If no form involves that
direction, every term is zero at that direction and the actual nonzero
product with1 is impossible. Hence support(S)≥12. The same argument for
ker(a2), using its24 high-direction forms and these lower12 bounds, gives
support(ker(a2))≥13. This applies to formulas with repeated, zero, or
linearly dependent factors and requires no symmetry of the two input forms.

## Rank-13 exclusion corollary

In an exact length13 formula, a term with first mask4 vanishes on ker(a2),
so that subspace has at most12 active first forms, contrary to the proved
support lower13. The same exclusion holds for first masks5,6,7: precompose
the first input by multiplication by units1,5,7,3 respectively, with inverse
output compensation; the chosen first form becomes mask4. This four-row
identity is a finite covector/unit calculation to be checked in Lean.
Commutativity transfers the result to second masks4,5,6,7. The exact
truncated Frobenius coefficient identity

T(5−k,j,5−i)=T(i,j,k)

transfers first-form exclusion to output masks8,24,40,56 by reversing six
bits. None of these corollaries may be injected into the solver before the
complete lower-bound, finite transport, and coefficient-symmetry links have
Agent 3 approval.

## Precise generic cardinality and selection lemmas

The seven kernel bases in coordinate order are the mask pairs

[2,4], [1,4], [3,4], [1,2], [5,2], [1,6], [3,6].

A vector mask in this paragraph has three bits, corresponding to(1,x,z).
For a scalar form c on these three coordinates, evaluate c on both columns
of each pair. A direct exhaustive check of the eight possible c shows that
a nonzero c is nonzero on precisely six pairs and the zero c on none.
Summing this identity over all summands establishes the support identity
used above, with no nonzero-form or minimality assumption. The analogous
four-form check on a two-dimensional input establishes that its three
nonzero input contraction weights sum to twice its plane-support count.
These finite checks concern actual F_2 values and ordinary scalar forms.

The induction step also has a direct one-term proof. An exact nonzero
coefficient at x^d·1=x^d implies that some first form is nonzero at x^d:
if all were zero, every summand in that coefficient sum would vanish.
Choose such a term. Its restricted first form is one of the high-direction
forms covered by the table. Let R be its kernel inside the larger space S.
Every first form active on R is active on S, but the selected first form is
active on S and zero on R. The finite supports therefore satisfy

support(R)+1≤support(S).

The established transported lower bound for R lifts by one immediately.
This proves each four-dimensional bound from eleven and the final
five-dimensional bound from twelve; a separate assumption that the entire
formula has a small length is unnecessary. This alternative induction has
the same mathematical content as the exclusion argument above.
