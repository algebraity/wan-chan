# Actual Frobenius slot permutations for ordinary T₇(2) formulas

Let \(A=\mathbb F_2[x]/(x^7)\), with its actual monomial basis, and let
\(\lambda(a)\) be the coefficient of \(x^6\). The pairing

\[
\langle a,z\rangle=\lambda(az)
=\sum_{i=0}^{6}a_i z_{6-i}
\]

is nondegenerate: its matrix is the seven-coordinate reversal matrix.
Write J for that reversal, so \(J^2=I\).
A seven-coordinate output vector c corresponds to the covector Jc
under this pairing, because \(\lambda(cz)=(Jc)\cdot z\).

Suppose an unrestricted ordinary formula satisfies

\[
ab=\sum_{s=0}^{r-1}\alpha_s(a)\beta_s(b)c_s.
\]

Pair both sides with any \(z\in A\). The equivalent trilinear identity is

\[
\lambda(abz)
=\sum_{s=0}^{r-1}\alpha_s(a)\beta_s(b)(Jc_s)\cdot z.
\]

Equivalence follows from nondegeneracy: equality against every z
determines every actual output coordinate. The coefficient tensor on
the left is

\[
K(i,j,\ell)=[i+j+\ell=6]\qquad(0\le i,j,\ell\le6).
\]

This is actual truncated quotient multiplication. A degree larger
than six contributes zero to the top coefficient; no wrap-around or
different polynomial quotient is involved.
The displayed K is invariant under every permutation of its three
slots, by equality of the integer sum.

For each term set \(p_s=(\alpha_s,\beta_s,Jc_s)\).
For any permutation \(\sigma\) of the three slot indices, define new
actual factors by

\[
\alpha'_s=(p_s)_{\sigma(0)},\qquad
\beta'_s=(p_s)_{\sigma(1)},\qquad
c'_s=J((p_s)_{\sigma(2)}).
\]

Permuting the slots of the trilinear coefficient identity represents
the same invariant K. Applying J in the new output slot recovers
exactly the original T₇ coefficient tensor \([i+j=k]\).
Hence

\[
ab=\sum_{s=0}^{r-1}\alpha'_s(a)\beta'_s(b)c'_s
\]

for every actual pair of quotient inputs. The operation preserves
length and allows zero and repeated factors. It does not require the
first and second factors of a term to agree.

For binary masks J reverses exactly seven bits:
\(J(m)=\sum_{i=0}^{6}\operatorname{bit}_i(m)2^{6-i}\).
The six transformations therefore have explicit finite mask meanings.
They can be composed with the established
[ordinary pair transformations](../ordinary_pair_transformations/proof.md)
or the
[bilateral socle extraction](../bilateral_socle_normalization/proof_rendered.md).
Each resulting formula still represents actual truncated multiplication.

These identities give construction tools and tensor symmetries.
No shorter witness or lower bound follows from them alone.
A proposed shorter literal witness still requires all 343 actual
coefficient checks, complete input verification and its Lean quotient
interpretation before publication of a new upper bound.
