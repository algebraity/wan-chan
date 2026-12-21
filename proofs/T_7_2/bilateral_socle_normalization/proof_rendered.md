This is a rendering correction to [proof.md](proof.md). Only missing opening inline-math delimiters were restored; all mathematical text and witness data are unchanged. The preserved source has SHA-256 `78b4d8e3af464169bdd9420ca61da40c082d43ce7433a6e1bed987a32c27db80`.

# Bilateral canonical socle normalization for T₇(2)

Let (A=\mathbb F_2[x]/(x^7)), with actual monomial coordinates

\[
a=\sum_{i=0}^{6}a_i x^i,\qquad
(ab)_k=\sum_{i+j=k}a_i b_j\quad(0\le k\le6).
\]

Every degree at least seven vanishes. Write
\(\lambda(a)=a_6\), \(\epsilon(a)=a_0\),
\(H=\operatorname{span}(1,x,\ldots,x^5)\), and
\(d(a)=a-a_6x^6\). Binary masks place coefficient (i) at bit (i).

An ordinary length-(r) formula consists of independent linear functionals
\(\alpha_s,\beta_s:A\to\mathbb F_2\) and arbitrary actual output vectors
\(c_s\in A\), and satisfies

\[
ab=\sum_{s=0}^{r-1}\alpha_s(a)\beta_s(b)c_s
\]

for every \(a,b\in A\). Zero and repeated summands are permitted.

Every such formula can be replaced, without changing its length, by an exact
formula with two canonical terms

\[
(\alpha_0,\beta_0,c_0)=(\lambda,\epsilon,x^6),\qquad
(\alpha_1,\beta_1,c_1)=(\epsilon,\lambda,x^6),
\]

and \(\alpha_s(x^6)=\beta_s(x^6)=0\) for every (s\ge2).
Moreover the remaining input forms can all be made nonzero, and the complete
remaining triples can be sorted by their first masks. In particular, at length
17 their first masks satisfy

\[
1\le\alpha_2\le\alpha_3\le\cdots\le\alpha_{16}<64,
\]

where this notation denotes unsigned masks; the second masks also lie in
\(\{1,\ldots,63\}\). The two fixed triples have masks
\((64,1,64)\) and \((1,64,64)\).
This is an existence normalization of a complete ordinary formula.

## The actual unit isotopy

The top-coefficient pairing satisfies

\[
\lambda(za)=\sum_{i=0}^{6}z_{6-i}a_i.
\]

Thus a covector (h) with (h(x^6)=1) is
\(h(a)=\lambda(za)\), where \(z_i=h(x^{6-i})\). In particular (z_0=1).
Put \(n=z-1\). Since \(n\) has zero constant coefficient, \(n^7=0\) in the
actual quotient, and

\[
u=1+n+n^2+\cdots+n^6,\qquad zu=uz=1.
\]

The product telescopes to \(1+n^7=1\) in characteristic two. Both \(z\) and
\(u\) have constant coefficient one. Hence
\(\epsilon(ua)=\epsilon(a)\) and \(zx^6=x^6\).

Replacing every first form by \(\alpha_s\circ L_u\), every output by
\(L_z(c_s)\), and leaving the second family unchanged preserves multiplication:

\[
\sum_s\alpha_s(ua)\beta_s(b)zc_s=z((ua)b)=(zu)ab=ab.
\]

The selected first form \(h\) becomes \(\lambda\). The analogous right-input
isotopy precomposes every second form by \(L_u\), multiplies every output by
\(z\), and leaves the first family unchanged. Both transformations concern
actual quotient multiplication and preserve unrestricted ordinary factors.

## Extracting the first canonical term

The coefficient of \(x^6\) in \(x^6\cdot1=x^6\) gives

\[
\sum_s\alpha_s(x^6)\beta_s(1)\lambda(c_s)=1.
\]

Some term has all three displayed values equal to one. Permute its whole
triple to position zero and apply the left unit isotopy just proved. Its first
form is now \(\lambda\). In particular it vanishes on \(H\), so all other
terms already compute \(hb\) for every \(h\in H,b\in A\).

Replace term zero by \((\lambda,\epsilon,x^6)\). At every other position retain
the second form and output, and replace the first form by \(\alpha_s\circ d\).
The resulting formula is exact because

\[
ab=d(a)b+a_6b_0x^6.
\]

The tail computes the first summand and term zero computes the second. Every
tail first form now vanishes on \(x^6\). A formula of length zero was already
excluded by the nonzero coefficient equation above.

## Extracting the second canonical term

In this new exact formula, the coefficient of \(x^6\) in \(1\cdot x^6=x^6\) is

\[
\sum_s\alpha_s(1)\beta_s(x^6)\lambda(c_s)=1.
\]

Term zero contributes zero because \(\lambda(1)=0\). Consequently a different
term \(t\) has \(\alpha_t(1)=\beta_t(x^6)=\lambda(c_t)=1\). This also shows
that an exact ordinary formula cannot have length one.

Apply the right unit isotopy determined by \(h=\beta_t\). It makes
\(\beta_t=\lambda\). It preserves term zero: its second form remains
\(\epsilon\), its output remains \(x^6\), and its first form is unchanged.
It also preserves every tail first top coefficient, since first forms are
unchanged.

Replace the selected term \(t\) by \((\epsilon,\lambda,x^6)\). At each other
position retain the first form and output, and replace the second form by its
composition with \(d\). For \(b\in H\), the old selected term vanishes and all
other terms agree with their replacements. For \(b=x^6\), every nonselected
new term vanishes and the selected term gives \(a_0x^6=ax^6\). The identity

\[
ab=ad(b)+a_0b_6x^6
\]

therefore proves exactness on arbitrary inputs. Term zero remains unchanged;
its second form already vanishes on \(x^6\). The selected first form
\(\epsilon\) also vanishes on \(x^6\). Permuting whole triples, fixing zero,
places the selected term at position one. All remaining input forms have top
coefficient zero in both independent families.

## Cleaning inactive terms and sorting whole triples

At any residual position whose first form, second form, or output is zero, the
entire summand is identically zero. Replace this triple by
\((\epsilon,\epsilon,0)\). This preserves exactness, length, the two canonical
positions, and both residual top-zero conditions. It gives nonzero first and
second forms at every residual position. No assertion that every output is
nonzero is made.

Sort only the residual positions by the unsigned first mask, applying one
common permutation to their full triples. Each coordinate equation is a finite
sum of \(\alpha_s(i)\beta_s(j)c_s(k)\), so this operation preserves all
coefficient identities. Every residual first and second mask remains between
one and 63. The first mask at position one is one, so it also precedes the
sorted residual masks if a comparator between positions one and two is used.
Position zero, with first mask 64, is excluded from this ordering.
Repeated first masks remain permitted; the second forms and outputs are never
sorted independently.

Thus all stated shape, nonzero-input and ordering conditions hold in the
same final exact formula. They require no minimality assumption, no reported
rank lower bound, and no equality of the two factor families.

## The precise residual tensor and rank equivalence

The two canonical terms vanish on \(H\times H\). Hence the residual \(r-2\)
terms compute the tensor

\[
R:H\times H\to A,\qquad R(a,b)=ab\pmod{x^7},
\]

whose coordinates are \([i+j=k]\) for \(0\le i,j\le5,0\le k\le6\).
Conversely, any ordinary formula for \(R\) extends to one for \(A\) by
composing its input forms with \(d\) and appending the two canonical triples.
Indeed

\[
ab=d(a)d(b)+a_6b_0x^6+a_0b_6x^6,
\]

because every additional product with \(x^6\) has degree at least seven.
Consequently

\[
\operatorname{rank}(T_7(2))=2+\operatorname{rank}(R).
\]

This equality follows from the explicit two-way construction above; it is
not an appeal to general tensor-rank additivity. In particular ordinary rank
at most 17 for \(T_7(2)\) is equivalent to an ordinary fifteen-slot formula for
this exact \(6\times6\times7\) tensor, allowing zero terms. The residual retains
degree six, so it is different from multiplication modulo \(x^6\) and from
full degree-five polynomial multiplication.

## Complete Boolean-extension boundary

Any formula with \(r\le17\) first admits zero-padding to seventeen slots.
Apply the complete construction above to that padded formula, then represent
its coordinates by primary Boolean bits. The first two slots are exactly the
fixed masks shown above; all fifteen tails have top input bits zero and
nonzero input masks. The ordinary AND/parity coefficient auxiliaries can be
assigned from these same new primary values because the final formula is
exact. Comparator states are assigned from the final sorted first masks.
Necessary contraction or subspace-support bounds also apply to this same
final formula, and their exact Boolean states must be rebuilt accordingly.

The original labeled primary assignment need not be preserved through this
normalization. A joint implementation theorem must supply one final formula
and satisfying extensions for all retained packets; it cannot assume that
old auxiliary values survive a change of primaries. Literal numbering and the
exact AND, XOR, comparator and nonzero clause meanings require separate
formal and executable bindings before use in a search.
