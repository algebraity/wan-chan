# Low input multiplicity caps in the normalized T₇(2) tails

Let \(A=\mathbb F_2[x]/(x^7)\), in its actual seven monomial
coordinates. An ordinary exact formula of arbitrary length r is

\[
ab=\sum_{s=0}^{r-1}\alpha_s(a)\beta_s(b)c_s.
\]

The two linear input factors are independent, and outputs are arbitrary.
Zero and repeated terms are allowed. After the
[bilateral seventeen-slot normalization](../bilateral_socle_normalization/proof.md),
each of the masks one, two and three occurs at most three times among
the fifteen first-input tails and at most three times among the fifteen
second-input tails.

The cap for mask one uses an explicit subtraction of its single
canonical prefix occurrence. It cannot be obtained by identifying its
full-formula multiplicity with its tail multiplicity.

## Three exact root covers

The
[internal support certificate](../rank_16_lower_bound/certificate.json)
and its
[parent-kernel coordinate witnesses](../rank_16_lower_bound/edge_coordinates.json)
give these actual root edges:

| Actual covector q | Parent | Edge position | Child | Isotopy map | Child support bound |
| --- | --- | --- | --- | --- | --- |
| 1 | 199 | 0 | 198 | 0 | 13 |
| 2 | 199 | 1 | 197 | 0 | 14 |
| 3 | 199 | 2 | 197 | 3 | 14 |

The parent basis is exactly \([1,2,4,8,16,32,64]\), so its
coordinate system is the actual monomial system. Child 198 has basis
\([2,4,8,16,32,64]\), and child 197 has basis
\([1,4,8,16,32,64]\).

[cover_table.json](cover_table.json) binds each row to its original
parent, edge position, child and map, preserving the actual matrices
and coordinate witnesses. The unchanged source certificate has SHA-256
33399dadc722527f849035a63260bec8576414089e7127905fdf3813a582a19c.
The unchanged coordinate certificate has SHA-256
62a2aa062bf6b81850e717df524e514df027ce0b0e918c8fc6c1a3faf10a90cb.
These three child bounds are supplied by the complete
[internal support proof](../rank_16_lower_bound/proof.md); they are
not deduced from the single final lower-sixteen inequality.

For a row with covector q, let C be its actual child basis and L its
support lower bound. The saved maps P,Q,H satisfy

\[
H((Pa)(Qb))=ab
\]

on the actual truncated product. For each child basis point \(C_j\),
the explicit parent-coordinate vector \(Z_j\) satisfies

\[
q\cdot Z_j=0,\qquad
P(C_j)=\sum_{i=0}^{6}(Z_j)_i x^i.
\]

For masks one and two the map is the identity. For mask three its
first-map columns are \([3,6,12,24,48,96,64]\), its second map is
the identity, and its output-map columns are
\([127,126,124,120,112,96,64]\).
The corresponding child-image coordinate masks are
\([3,12,24,48,96,64]\). Each has even parity against q equal to three.
The complete table and read-only checker retain all these equations.

## Ordinary support transfer, including zero forms

Put \(K_q=\{a\in A:q\cdot a=0\}\), and define

\[
M_q(\alpha)=\#\{s:\alpha_s|_{K_q}\ne0\}.
\]

Apply the saved isotopy to any original exact formula, replacing its
factors by \(\alpha_s\circ P,\beta_s\circ Q,Hc_s\).
It remains an exact formula of the same length with the same summand
indices. The universal child theorem guarantees at least L first forms
active on C. If a transformed form is active at \(C_j\), its original
form is active at \(P(C_j)\in K_q\).
Thus the same-index inclusion gives

\[
L\le M_q(\alpha).
\]

This is precisely the composition of
InternalRank16.actual_support_bound for the specified child with
InternalRank16.child_lower for its actual ChildCover.
The transfer uses its exact root edge, not an assumed symmetry orbit.

A form u vanishes on the kernel of nonzero q exactly when u is zero
or q. Indeed choose j with \(q_j=1\). Each vector
\(e_i+q_i e_j\) lies in the kernel, so a vanishing form satisfies
\(u_i=q_i u_j\). The binary value \(u_j\) gives u equal to zero or q;
both conversely vanish on the kernel. Therefore

\[
M_q(\alpha)=\#\{s:\alpha_s\ne0,\ \alpha_s\ne q\}
\]

and, since active and inactive indices partition the original r slots,

\[
\#\{s:\alpha_s=0\text{ or }\alpha_s=q\}\le r-L.
\]

This universal statement allows zero forms and repeated terms before
normalization. It also holds for the second independent input family:
actual multiplication is commutative, so exchanging the complete first
and second families gives an exact formula and permits applying the
same first-family proof. This proof device imposes no equality between
the two families in the final formula.

## The canonical-prefix subtraction

In the fixed seventeen-slot normalized formula the first input masks
at slots zero and one are respectively 64 and one. The second input
masks there are respectively one and 64. All fifteen tails in both
families have masks between one and 63. In particular, all seventeen
inputs in each family are nonzero.

For q equal to one, L is 13. The universal inactive bound becomes

\[
\#\{s:\alpha_s=1\}\le17-13=4.
\]

Exactly one of the two first-input canonical positions equals one.
If \(n_1(\alpha)\) is the number of first-input tails equal to one,
the full multiplicity is exactly \(1+n_1(\alpha)\). Hence
\(1+n_1(\alpha)\le4\), so \(n_1(\alpha)\le3\).
For the second family, the canonical occurrence is at slot zero rather
than slot one. It is still exactly one occurrence, and the identical
subtraction gives \(n_1(\beta)\le3\).

For q equal to two or three, L is 14, and neither canonical mask is q.
All inputs remain nonzero, so the complete inactive set consists
exactly of tails equal to q. Its cardinality is at most
\(17-14=3\), in each family.

Equivalently, the active canonical-prefix counts are one for q equal
to one and two for q equal to two or three. Subtracting these from
the respective support bounds 13 and 14 gives at least twelve active
tails in all three cases. The table records both the inactive and
active prefix counts for each family, so the special q equal to one
subtraction is preserved explicitly.

The argument does not remove any terms or change their labels. A tail
with zero output or a repeated tail still participates in the same
input count. The input-family ordering is immaterial to this cap.

## Every four-tail subset and the exact signed literal scope

For a six-bit tail input word w and a mask q in \(\{1,2,3\}\), define
its Boolean difference from q by

\[
D_q(w)=\bigvee_{i=0}^{5}
\begin{cases}
w_i,&q_i=0,\\
\neg w_i,&q_i=1.
\end{cases}
\]

The low-six word is bounded below 64 by normalization. Therefore
\(D_q(w)\) is true exactly when that actual word differs from q.
No seventh input coordinate is needed; all tail seventh coordinates
are zero in the existing shape.

The cap of three occurrences of q is exactly the condition that every
four-element tail subset S satisfies

\[
\bigvee_{s\in S}D_q(w_s).
\]

If four tails equal q their clause is false. Conversely, any four-tail
subset contains a word different from q when at most three match.
Expanding each word difference gives one signed clause of twenty-four
existing input literals. For each tail the six positions occur once;
negative signs are exactly the set bits of q.

Use every increasing four-tail subset of \(\{0,\ldots,14\}\) for each
of the three masks and each of the two independent families. There is
no replacement by consecutive windows in the sorted first family,
and no independent second-family sorting is required.
The exact scope has

\[
2\cdot3\cdot\binom{15}{4}=8,190\text{ clauses},
\qquad 8,190\cdot24=196,560\text{ literals},
\]

zero new variables and zero new gates. Each tail index s names the
actual full-formula slot \(s+2\). Concrete allocated input-variable
identities and literal ordering must be bound by the later emitter
verification; this proof specifies every family, mask, subset,
coordinate and sign.

## Same-formula extension with all preceding conditions

The bound holds for any fixed normalized exact formula. Its already
assigned primaries are therefore sufficient to satisfy every new
low-mask clause, without changing any existing variable.
In particular retain the same bilateral shape, first-tail comparators,
coefficient circuit, projected-output support, all nineteen residual
monomial conditions, input caps four through seven, all four
small-output XOR equations and flags, and the
[input caps eight through 63](../residual_hyperplane_tail_caps/full_subset_scope.md).
Also retain the same existing flags satisfying the
[four-flag output union condition](../residual_output_contractions/proof.md).
The new input clauses do not change an output flag or auxiliary value.

For an unrestricted ordinary formula with \(r\le17\), including r
equal to zero, zero-pad it to seventeen and apply the established
bilateral normalization. Assign all earlier gates and flags on its one
final formula, using its one common permutation of full tail triples.
Every preceding necessary condition and all new low caps hold there.
This constructs the full joint assignment. Conversely any augmented
assignment still satisfies the original coefficient circuit, whose
soundness supplies an exact ordinary seventeen-slot formula with
independent factors. Thus appending the new clauses preserves the
ordinary bound existence equivalence and its genuine quotient
interpretation.

[verify.py](verify.py) read-only checks the three source addresses,
actual isotopy equations, kernel-coordinate equations, annihilator
identities, canonical-prefix counts, word differences and complete
four-subset scope. It does not replace the referenced universal child
support proof or the required final joint Lean verification.
This result introduces no new exact-rank claim and changes no frozen
earlier cap certificate.
