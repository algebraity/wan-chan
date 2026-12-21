# Ten sufficient representatives for the sixty-four residual cases

Work over \(K=\mathbb F_2\). For \(0\le z<64\), put
\(c_z=1+\sum_{k=0}^5 z_k x^{k+1}\), where \(z_k\) is bit \(k\) of \(z\).
The actual six-input, six-output tensor is
\[
D_z(a,b)_k=\sum_{\substack{0\le i,j<6\\i+j=k+1}}a_i b_j+z_k a_0b_0,
\qquad 0\le k<6.                                      \tag{1}
\]
Degrees are natural numbers, with no cyclic reduction. The two input
factor families in an ordinary formula remain independent.

Every case in (1) is explicitly isotopic to one of
\[
\mathcal R=\{0,1,3,4,6,8,12,16,24,30\}.               \tag{2}
\]
The accompanying certificate gives one pair of invertible binary
\(6\times6\) matrices \(A_z,C_z\) and one representative \(r(z)\in\mathcal R\)
for each \(z\), satisfying
\[
D_z(a,b)=C_z^{\mathsf T}D_{r(z)}(A_z a,A_z b).         \tag{3}
\]
Consequently, for every natural \(n\),
\[
\exists z<64:\operatorname{rank}_K D_z\le n
\quad\Longleftrightarrow\quad
\exists r\in\mathcal R:\operatorname{rank}_K D_r\le n. \tag{4}
\]
Here ordinary rank allows zero or repeated terms. Formula transport
preserves the exact number of terms as well as every upper bound.
This is a sufficient representative list; it does not assert that its
ten entries belong to distinct orbits under all linear isotopies.
No case is excluded and no rank-fifteen lower bound is assumed.

## Realize the actual tensor as a restricted Frobenius form

Let \(B=K[x]/(x^7)\), and let \(F(f)\) be the coefficient of \(x^6\)
in \(f\). The pairing \((f,h)\mapsto F(fh)\) is nondegenerate:
its matrix on \(1,x,\ldots,x^6\) has ones on the opposite diagonal.
For each unit \(c\) with constant coordinate one, set
\[
H(c)=\{h\in B:F(ch)=0\}.
\]
The first two spaces \(H(1)\) have basis \(e_i=x^i\), \(0\le i<6\).
For the third space \(H(c_z)\), use the six vectors
\[
h_k(c_z)=x^{5-k}+z_kx^6,\qquad 0\le k<6.              \tag{5}
\]
Indeed \(F(c_z h_k)=z_k+z_k=0\); their low six coordinates
are a reversed identity matrix, so they form a basis of the
six-dimensional kernel. Direct natural-degree multiplication gives
\[
F(e_i e_j h_k(c_z))=[i+j=k+1]+z_k[i=0][j=0].          \tag{6}
\]
Thus (1), paired against its output-coordinate functional, is exactly
the form \(F(abh)\) on \(H(1)\times H(1)\times H(c_z)\).
This realizes every retained degree, including the original degree six.

## A balanced action that fixes both input hyperplanes

Choose any
\[
g=x+\sum_{i=2}^6 t_i x^i,
\]
and let \(\tau(f)=f(g)\) in \(B\). The substitution respects \(x^7=0\),
and its matrix is triangular with diagonal one; hence it is an algebra
automorphism. There are exactly 32 such substitutions in this displayed
family. Nondegeneracy of the pairing gives a unique \(d\in B\) with
\[
F(\tau(f))=F(df)\quad\text{for all }f\in B.           \tag{7}
\]
Explicitly, \(d_{6-i}=F(g^i)\). Since \(g^6=x^6\), its constant
coefficient is one and \(d\) is a unit. Write its inverse as \(d^{-1}\).

Define three invertible maps
\[
L_1(a)=L_2(a)=\tau(d^{-1}a),\qquad
L_3(h)=\tau(dh).                                     \tag{8}
\]
For arbitrary \(a,b,h\), multiplicativity and (7) give
\[
F(L_1(a)L_2(b)L_3(h))
=F(\tau(d^{-1}abh))=F(abh).                          \tag{9}
\]
Moreover \(F(L_1(a))=F(a)\), so \(L_1,L_2\) restrict to
automorphisms of \(H(1)\). Put
\[
c'=\tau(c_zd^{-2}).                                  \tag{10}
\]
It still has constant coefficient one. Since
\[
F(c'L_3(h))=F(\tau(c_zd^{-1}h))=F(c_zh),
\]
the third map restricts to an isomorphism \(H(c_z)\to H(c')\).

Let \(A\) be the matrix of \(L_1\) in the low-degree input basis,
and \(C\) the matrix of \(L_3\) from the basis (5) for \(c_z\)
to that for \(c'\). Their columns are given concretely by
\[
A_{\bullet i}=\operatorname{low}_6\tau(d^{-1}x^i),
\qquad
L_3(h_k(c_z))=\sum_{\ell=0}^5 C_{\ell k}h_\ell(c').   \tag{11}
\]
The input top coordinate is zero by the preceding hyperplane identity;
the third coordinates can be read from the coefficients of
\(x^{5-\ell}\). Equation (9) and the coefficient identity (6) now
give exactly (3), when \(c'=c_{r(z)}\).

## The finite coverage certificate

For every case, the certificate chooses the least substitution parameter
\(p\) producing the least target case in the displayed 32-element family.
The substitution word is \(2+4p\): bit \(i\) is the coefficient of
\(x^i\). Packed columns likewise have bit \(i\) equal to matrix row \(i\).
Both matrices and both inverse matrices are included explicitly.

The certified coverage is:

| Representative | Source parameters mapped to it |
| --- | --- |
| 0 | 0, 2, 32, 34 |
| 1 | 1, 5, 9, 13, 17, 21, 25, 29, 33, 37, 41, 45, 49, 53, 57, 61 |
| 3 | 3, 7, 11, 15, 19, 23, 27, 31, 35, 39, 43, 47, 51, 55, 59, 63 |
| 4 | 4, 14, 20, 62 |
| 6 | 6, 44, 54, 60 |
| 8 | 8, 10, 40, 42 |
| 12 | 12, 22, 28, 38 |
| 16 | 16, 18, 48, 50 |
| 24 | 24, 26, 56, 58 |
| 30 | 30, 36, 46, 52 |

These lists cover all 64 parameters exactly once. The literal maps,
their two-order inverse identities and all 216 coefficients of (3) for
each case supply a finite alternative to formalizing the ring-action
derivation. Neither route needs an outside theorem about tensor rank.

## Ordinary formula transport and the global target

If \(D_r(x,y)=\sum_{s<m}\alpha_s(x)\beta_s(y)w_s\), then (3)
gives
\[
D_z(a,b)=\sum_{s<m}(\alpha_s\circ A_z)(a)
                         (\beta_s\circ A_z)(b)
                         C_z^{\mathsf T}w_s.          \tag{12}
\]
The input factors remain independent. Applying the inverse matrices
gives the converse transport, with output matrix \(C_z^{-\mathsf T}\).
This proves equal ordinary rank for each displayed source/target pair,
and proves (4) for all natural \(n\), including zero.

The [complete constant-slice extraction](../residual_constant_slice_extraction/proof.md)
states that genuine ordinary \(T_7(2)\) multiplication has a formula of
length at most seventeen exactly when some \(D_z\) has a formula of
length at most fourteen. Composing that equivalence with (4) reduces
this global question to the ten entries (2). A witness for any entry
still requires its complete actual formula; excluding all ten still
requires ten valid rank-fifteen lower bounds. The isotopy result supplies
neither conclusion.

The read-only [verifier](verify.py) reconstructs the tensor definition,
checks its exact match to the frozen 64-case table, checks all 64 maps
and inverse matrices, and verifies all 4,096 input pairs for each map.
It additionally checks actual quotient multiplicativity for the 32
substitutions and all 2,048 displayed-family coefficient identities.
Its finite receipt is corroboration, not a Lean kernel receipt.
The universal formula-transport theorem and finite literal identities
must be accepted in Lean before this reduction is used as a certified
constraint or release result. No solver or production replay is involved.

## An equivalent symmetric hyperplane restriction

There is also an exact symmetric reformulation, independently of the
finite representative calculation. Every unit \(c\) in \(B\) has
\(c^8=1\): write \(c=1+n\), where \(n\in(x)\), and use
\((1+n)^8=1+n^8=1\). Therefore the unique unit cube root of \(c\)
is \(v=c^3\), since \(v^3=c^9=c\). Uniqueness follows by applying
the same cube map twice.

The three maps
\[
a\longmapsto va,\qquad b\longmapsto vb,\qquad
h\longmapsto v^{-2}h=c^2h
\]
run **from** \(H(v)^3\) **to** \(H(1)\times H(1)\times H(c)\).
For the first two factors the annihilator multiplied by the map
multiplier is \(v\); for the third it is \(c\,c^2=c^3=v\).
All three are invertible, and their multiplier product is
\(v^2c^2=c^8=1\). They preserve \(F(abh)\).
Their inverse maps run in the opposite direction. Hence every case
has the ordinary rank of the symmetric trilinear restriction of
\(F(abh)\) to the one hyperplane \(H(c^3)\) in all three slots.
This identifies a tensor symmetry; it does not replace ordinary rank
by symmetric rank, impose equal decomposition factors, or supply a
lower bound. The finite verifier checks every unit cube root, the
actual hyperplane directions, and every coefficient of these
balanced product maps.
