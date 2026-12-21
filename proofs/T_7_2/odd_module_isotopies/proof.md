# Exact module isotopies of the odd residual tensor

Let \(K=\mathbb F_2\), let \(A=K[y]/(y^3)\), and identify a six-coordinate
input \(a\) with
\[
a_{\mathrm e}=a_0+a_2y+a_4y^2,\qquad
a_{\mathrm o}=a_1+a_3y+a_5y^2.
\]
Use the same convention for the independent input \(b\).
The actual odd-output projection of the residual multiplication is
\[
O(a,b)=a_{\mathrm e}b_{\mathrm o}
       +a_{\mathrm o}b_{\mathrm e}\in A.                 \tag{1}
\]
Its three output coordinates are the original degrees one, three and
five. Every product in \(A\) is reduced modulo \(y^3\). Consequently
the actual binary coefficient array is
\[
O_{ijk}=[i+j=2k+1]\qquad
(0\le i,j<6,\ 0\le k<3).                               \tag{2}
\]
No equality or dependence between the two input families is assumed.

## The determinant identity

For any matrix
\[
P=\begin{pmatrix}p&q\\r&s\end{pmatrix}\in M_2(A),
\qquad \delta=ps+qr,
\]
and any \(x=(x_0,x_1)\), \(z=(z_0,z_1)\) in \(A^2\), expansion in the
commutative ring \(A\) gives
\[
\begin{aligned}
O(Px,Pz)
 &=(px_0+qx_1)(rz_0+sz_1)
   +(rx_0+sx_1)(pz_0+qz_1)\\
 &=\delta(x_0z_1+x_1z_0)
 =\delta O(x,z).                                      \tag{3}
\end{aligned}
\]
The terms with \(x_0z_0\) or \(x_1z_1\) cancel because the characteristic
is two. This is an exact bilinear identity, including all zero inputs.

An element of \(A\) is a unit exactly when its constant coordinate is
one. Indeed \(1+h\), with \(h\in(y)\), has inverse \(1+h+h^2\), since
\(h^3=0\); an element with zero constant coordinate cannot have a
multiplicative inverse. If \(\delta\) is a unit, then
\[
P^{-1}=\delta^{-1}
       \begin{pmatrix}s&q\\r&p\end{pmatrix}.
\]
Both products with \(P\) equal the identity by direct multiplication.
Thus these and only these \(P\) are the invertible matrices.

For any unit \(w\in A\), commutativity and bilinearity give
\[
O(Px,wPz)=w\delta O(x,z).                              \tag{4}
\]
This transformation may use different maps on the two independent
inputs: the second map is multiplication by \(w\) after \(P\).

## Include an actual coefficient automorphism

The two maps
\[
\sigma_\epsilon(y)=y+\epsilon y^2,\qquad
\epsilon\in\{0,1\},
\]
extend to \(K\)-algebra automorphisms of \(A\). They respect \(y^3=0\),
and each is its own inverse: applying the substitution twice gives
\(y\), because \((y+\epsilon y^2)^2=y^2\) in \(A\).
On the three coefficient bits,
\[
\sigma_\epsilon(a_0+a_1y+a_2y^2)
 =a_0+a_1y+(a_2+\epsilon a_1)y^2.
\]
In particular they are actual \(K\)-linear maps, not a permutation of
the three coefficient positions.

Apply \(\sigma=\sigma_\epsilon\) separately to both module components.
Set
\[
Lx=P\,\sigma(x),\qquad
Mz=wP\,\sigma(z),\qquad
H(c)=\sigma^{-1}\bigl((w\delta)^{-1}c\bigr).
\]
Equation (4), followed by the algebra automorphism, proves
\[
H\bigl(O(Lx,Mz)\bigr)=O(x,z).                          \tag{5}
\]
All three maps are invertible \(K\)-linear maps. The factors of \(H\)
are in the displayed order; multiplication by the unit is performed
before applying \(\sigma^{-1}\).

## Transform an arbitrary ordinary decomposition

Suppose, for any natural \(r\),
\[
O(x,z)=\sum_{t<r}\alpha_t(x)\beta_t(z)c_t,
\]
where \(\alpha_t,\beta_t\) are independent \(K\)-linear functionals and
\(c_t\in A\). Define
\[
\alpha'_t=\alpha_t\circ L,\qquad
\beta'_t=\beta_t\circ M,\qquad c'_t=H(c_t).
\]
Applying \(H\) to the decomposition evaluated at \((Lx,Mz)\), and
using its \(K\)-linearity and (5), gives
\[
O(x,z)=\sum_{t<r}\alpha'_t(x)\beta'_t(z)c'_t.           \tag{6}
\]
This preserves the exact number of slots and permits zero or repeated
factors and outputs. It is valid for every natural \(r\), including
the vacuous conditional case \(r=0\). It does not use tensor rank
additivity or any classification of optimal formulas.

There are exactly 1,536 matrices \(P\) with unit determinant.
Reduction modulo \(y\) gives an invertible two-by-two matrix over \(K\),
of which there are six. Each of its four entries has four independent
lifts to \(A\), so the count is \(6\cdot4^4=1,536\).
There are four choices of \(w\) and two displayed choices of \(\sigma\).
Thus the parameter scope of (6) has 12,288 entries. Some entries may
give the same formula or the same pair span; no distinctness assertion
is needed.

## Complete reconstruction inside a specified pair extension

This explains a possible construction use without asserting that it
succeeds. Form the actual six-by-six dyads of any formula in (6), and
let \(S\) be their linear span. Let
\[
K_k(i,j)=[i+j=k]\quad(0\le k<7),\qquad
T=S+\operatorname{span}\{K_0,\ldots,K_6\}.
\]
The slices \(K_k\) are the full seven-output residual target, not merely
the odd projection. Suppose \(T\) has dimension fourteen. For any actual
nonzero six-by-six dyad \(D\), put \(T_D=T+\operatorname{span}\{D\}\).
If the actual rank-one matrices contained in \(T_D\) span every \(K_k\),
choose an independent subset of those matrices spanning the target.
It has at most fifteen members, because \(\dim T_D\le15\).
Solving the seven target slice coefficient equations in this subset
then supplies a genuine ordinary residual formula with at most fifteen
summands. Appending the two canonical socle terms supplies a genuine
\(T_7(2)\) formula with at most seventeen summands.

Conversely, any formula with all dyads in this specified \(T_D\) has
its target slice span contained in the rank-one closure of \(T_D\).
This converse concerns the displayed space only. Failure for all dyads
and all 12,288 parameters would exclude that finite family of extension
spaces, not arbitrary residual formulas.

Since the base field is binary, two dyads have the same image in the
quotient by \(T\) exactly when their sum belongs to \(T\). Hence the
rank-one matrices in \(T_D\) are precisely the dyads in the zero
quotient fiber together with those in the fiber of \(D\).
Enumerating every pair of nonzero six-coordinate words covers all
3,969 actual nonzero dyads. This fiber description is an exact finite
method to test the stated reconstruction criterion. Cases with other
values of \(\dim T\) require their own stated reconstruction scope.

## Verification boundary

The companion read-only verifier checks the actual binary coefficient
formula (2), all parameter counts, actual inverse matrices, both
coefficient automorphisms and the exact decomposition transformation
(6) for the existing ten-term odd witness. These are identities and
ordinary odd formulas only. They assert no improved full residual or
\(T_7(2)\) upper bound. A construction requires its complete actual
triples, all 343 full coefficients and the genuine quotient witness
check. A finite failed reconstruction scope gives no unrestricted
lower bound.

