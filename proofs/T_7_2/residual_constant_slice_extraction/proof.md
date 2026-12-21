# A complete sixty-four-case residual reduction

Let \(K=\mathbb F_2\), and let the actual residual tensor be
\[
R:K^6\times K^6\longrightarrow K^7,\qquad
R(a,b)_k=\sum_{\substack{0\le i,j<6\\i+j=k}}a_i b_j
\quad(0\le k<7).
\]
Degrees are compared as natural numbers. Degree six is retained and
degrees at least seven vanish. Both input families are independent.

For a seven-coordinate vector \(c\) with \(c_0=1\), define the actual
six-output tensor
\[
D_c(a,b)_k=R(a,b)_{k+1}+c_{k+1}a_0b_0
\quad(0\le k<6).                                      \tag{1}
\]
Its coefficient array is therefore
\[
(D_c)_{ijk}=[i+j=k+1]+c_{k+1}[i=0][j=0],
\qquad 0\le i,j,k<6.                                  \tag{2}
\]
Every addition is in the actual binary field. There are exactly sixty-four
choices of \(c\): their masks are \(1+2z\) for \(0\le z<64\).

For every natural \(n\), the exact ordinary existence equivalence is
\[
\operatorname{rank}_K R\le n+1
\quad\Longleftrightarrow\quad
\exists c\in K^7,\ c_0=1,\quad
\operatorname{rank}_K D_c\le n.                        \tag{3}
\]
The proof permits zero or repeated terms and does not assume minimality,
equal input factors, or a specified starting decomposition.
Together with the already proved bilateral socle extraction,
\[
\operatorname{rank}_K T_7(2)\le17
\quad\Longleftrightarrow\quad
\exists z\in\{0,\ldots,63\},\
\operatorname{rank}_K D_{\,1+2z}\le14.                 \tag{4}
\]
This is a complete global reduction. It asserts neither that a case in
(4) exists nor that all sixty-four cases are excluded.

## Extract any actual rank-one output slice

Here is the universal replacement identity used in the proof. Suppose
\[
F(a,b)=\sum_{s<r}P_s(a,b)c_s,\qquad
P_s(a,b)=\alpha_s(a)\beta_s(b),
\]
and let \(\lambda\) be an output linear functional whose contraction is
one nonzero ordinary rank-one product:
\[
\lambda(F(a,b))=P(a,b)=\alpha(a)\beta(b)\ne0.
\]
The coefficient identity gives
\[
P=\sum_{s<r}\lambda(c_s)P_s.                           \tag{5}
\]
Since \(P\ne0\), some \(j<r\) has \(\lambda(c_j)=1\). In particular such
a formula cannot have \(r=0\). Keep this output vector \(c_j\), replace
its input pair by the actual factors of \(P\), and, for every \(s\ne j\),
replace its output by
\[
c'_s=c_s+\lambda(c_s)c_j.                             \tag{6}
\]
The resulting common formula is
\[
F(a,b)=P(a,b)c_j+\sum_{\substack{s<r\\s\ne j}}P_s(a,b)c'_s.
                                                               \tag{7}
\]
Indeed substituting (6) makes the right side equal to
\[
\sum_{s\ne j}P_s c_s+
\left(P+\sum_{s\ne j}\lambda(c_s)P_s\right)c_j
=\sum_{s\ne j}P_s c_s+P_jc_j
\]
by (5) and \(\lambda(c_j)=1\). Every retained output satisfies
\(\lambda(c'_s)=0\), whereas \(\lambda(c_j)=1\).
The identity is for the entire tensor, not only its contraction.
It keeps every other input pair and permits outputs that become zero.

If some other output equals \(c_j\), then (6) makes that whole summand
zero. Deleting all such terms can strictly shorten the complete formula.
This consequence requires only actual equality of the output vectors and
\(\lambda(c_j)=1\), together with the actual rank-one contraction (5);
it does not assume that the two terms share an input factor.

## Apply the identity to the residual constant coefficient

Take \(\lambda(v)=v_0\). The actual tensor gives
\(\lambda(R(a,b))=a_0b_0\), whose input pair is the two constant
coordinate functionals, both with mask one. In any exact residual
formula, coefficient \((i,j,k)=(0,0,0)\) is one, so there is a term
with all three values
\(\alpha_j(e_0)=\beta_j(e_0)=(c_j)_0=1\).
In particular the required \(j\) with \((c_j)_0=1\) exists.
Set \(c=c_j\) and apply (7). The distinguished term is now
\((1,1,c)\), and every other output has zero constant coefficient.

Removing this distinguished term leaves the exact seven-output tensor
\[
R(a,b)+a_0b_0c,
\]
whose constant coefficient is zero. Reading its remaining coordinates
one through six yields exactly (1). Thus an \(r\)-term residual formula
gives an ordinary \((r-1)\)-term formula for \(D_c\).
Enumeration of the retained indices gives an ordinary formula in a
standard finite index type. Vanishing outputs may be kept or deleted.

The proof has used no restriction on either independent input family
apart from their actual six coordinates. In particular zero or repeated
original factors cause no exceptional case.

## Recover the residual from a deformed six-output formula

Conversely, let \(c_0=1\) and suppose
\[
D_c(a,b)=\sum_{s<m}\alpha_s(a)\beta_s(b)d_s
\]
is an ordinary formula. Lift each \(d_s\) to the seven-coordinate output
\(\widetilde d_s=(0,d_s(0),\ldots,d_s(5))\), and append the one term
\((1,1,c)\). Its constant output is \(a_0b_0=R(a,b)_0\).
For output \(k+1\), formula (1) gives
\[
D_c(a,b)_k+c_{k+1}a_0b_0=R(a,b)_{k+1}.
\]
Hence this is an exact ordinary residual formula of length \(m+1\).
This proves (3), including \(n=0\) and any shorter witness length.
For the forward implication of (3), a formula of length \(r\le n+1\)
has \(r\ge1\), and therefore \(r-1\le n\). For the reverse implication,
a formula of length \(m\le n\) produces \(m+1\le n+1\).

An equivalent projection description is
\[
\pi_c(v)_k=v_{k+1}+c_{k+1}v_0.
\]
It is surjective, since it fixes vectors whose constant coordinate is
zero, and its kernel is exactly \(\operatorname{span}\{c\}\).
Thus \(D_c=\pi_cR\). The extraction step is essential for the loss of
one term; simply projecting an arbitrary formula would not justify that
loss without (7).

## Return to genuine \(T_7(2)\) multiplication

The [bilateral proof](../bilateral_socle_normalization/proof.md) gives
an exact ordinary residual formula of length at most fifteen from every
ordinary \(T_7(2)\) formula of length at most seventeen. Its two fixed
terms are
\((64,1,64)\) and \((1,64,64)\).
Conversely any residual formula of length at most fifteen, with its
six-coordinate input forms extended by zero at degree six, becomes an
actual \(T_7(2)\) formula by appending these same two triples.
Combining these two directions with (3) for \(n=14\) gives (4).
There is no outside rank bound, algebra additivity or solver premise.

Explicitly, a successful case \(D_{1+2z}\) with at most fourteen
summands would lift by the preceding section to at most fifteen
residual summands, then append the two canonical socle terms to give
at most seventeen genuine quotient summands. Conversely an exact
seventeen-slot formula yields one of the complete sixty-four cases
with at most fourteen summands. This covers arbitrary smaller lengths
as well, by the same length inequalities and ordinary zero padding.

## Compatibility with a single normalized formula

In a fixed bilaterally normalized seventeen-slot formula, both canonical
outputs have constant coordinate zero. The distinguished term in (7)
can therefore be chosen among the fifteen tails. Its new first and
second words are both one, while the remaining low-six input words
are kept. Every tail input remains nonzero, the two canonical terms
are unchanged, and all discarded high input coefficients remain zero.
Sort the complete tail triples by their first input words using one
common permutation. This places the extracted constant input among
the first-word-one tails, with the extracted term designated separately
if that word repeats.

The replacement changes output primaries and can change one input pair.
It does not claim to preserve old auxiliary flags or old labeled
primary assignments. Every previously proved universal necessary
support, multiplicity or coupling property applies to this new exact
normalized formula. Recompute its original coefficient gates,
comparators and all existing output/trigger flags from that same formula.
This supplies their joint auxiliary extension; no independent query
values are chosen. Any numeric packet fixing a distinguished position
would require its own exact common-permutation and literal proof.

## Verification boundary

The companion literal table contains all sixty-four natural parameters
and every actual matrix of (2). Its read-only verifier checks these
coefficient equations, the exact projection kernel, and the reconstruction
identity on all six-bit input pairs. These finite checks corroborate the
actual tensor table. The universal arguments (5)–(7) and the global
length equivalence still require their corresponding Lean proof before
being used as a constraint or a certified rank argument.

An improved upper witness must supply its complete seventeen-or-fewer
actual triples, all 343 tensor coefficients, and the genuine quotient
verification. A failed confined search or a reduction to sixty-four
unexcluded cases supplies no improved global lower bound.

