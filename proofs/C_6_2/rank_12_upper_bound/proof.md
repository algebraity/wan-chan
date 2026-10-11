# Explicit ordinary rank-12 upper bound for C_6(2)

**Status:** Approved in Lean, including all 216 actual-field coefficients and the genuine polynomial quotient correspondence. See [semantic verification](../../../lean/C_6_2/rank_12_upper_bound/semantics.md). This construction establishes an upper bound of 12; it does not establish that rank 12 is necessary.

## Object and statement

Let A=F_2[x]/(x^6-1), in the ordered monomial basis 1,x,...,x^5. A six-bit
integer m denotes the vector whose x^i coefficient is bit i of m. The same
mask denotes the linear functional a -> sum_i m_i a_i when used in an input
slot. All sums and products of coefficients are in F_2.

The following twelve triples (alpha,beta,w) satisfy

ab = sum_s alpha_s(a) beta_s(b) w_s

for all a,b in A. Thus the ordinary tensor rank of multiplication is at most 12.
The triples even happen to have alpha=beta; this additional symmetry is a
property of this witness and is not an assumption about ordinary rank.

| s | alpha mask | beta mask | output vector mask |
|---|------------|-----------|--------------------|
| 1 | 63 | 63 | 42 |
| 2 | 42 | 42 | 63 |
| 3 | 21 | 21 | 63 |
| 4 | 45 | 45 | 39 |
| 5 | 54 | 54 | 57 |
| 6 | 27 | 27 | 30 |
| 7 | 10 | 10 | 54 |
| 8 | 40 | 40 | 45 |
| 9 | 34 | 34 | 27 |
| 10 | 39 | 39 | 54 |
| 11 | 30 | 30 | 45 |
| 12 | 57 | 57 | 27 |

The machine-readable version is `witness.json` in this directory.

## Derivation of the witness

Let E=F_2[theta]/(theta^2+theta+1), which is a field because the quadratic has
no roots in F_2. Let D(K)=K[epsilon]/(epsilon^2). Define

Phi : A -> D(F_2) x D(E)

by polynomial evaluation at 1+epsilon and theta+epsilon in the two factors.
Evaluation descends to A: in the first factor (1+epsilon)^6=1, because
(1+epsilon)^2=1; in the second factor (theta+epsilon)^2=theta^2 and so
(theta+epsilon)^6=theta^6=1, since theta^3=1.

The evaluations are

Phi(a) = (a(1)+a'(1)epsilon, a(theta)+a'(theta)epsilon).

This follows by expanding each monomial modulo epsilon^2: its constant part
is the corresponding ordinary evaluation and its epsilon coefficient is its
formal derivative. Write its coordinates as

(u,v,U0,U1,V0,V1),

where a(1)=u, a'(1)=v, a(theta)=U0+U1 theta, and a'(theta)=V0+V1 theta.
In the monomial basis the six linear coordinate forms have masks

(63,42,45,54,10,40).

The inverse images of the six local coordinate basis vectors have masks

(21,63,20,5,45,27), respectively.

To check the inverse assertion, apply the six coordinate forms to each listed
mask: the resulting six-bit integer is respectively 1,2,4,8,16,32. Therefore
Phi is bijective, and since it is induced by evaluation it is an algebra
isomorphism. This is also the explicit Chinese-remainder isomorphism for
x^6+1=(x+1)^2(x^2+x+1)^2, with a choice of coefficient-field coordinates.

For dual numbers over F_2, define

m0=a0 b0, m1=a1 b1, m2=(a0+a1)(b0+b1).

The product is m0+(m0+m1+m2)epsilon. Thus the input-mask/output-mask pairs
in the basis (1,epsilon) are

(1,3), (2,2), (3,2).

For E in the basis (1,theta), the same three products produce

(a0+a1 theta)(b0+b1 theta) = (m0+m1)+(m0+m2)theta,

because theta^2=1+theta. The input-mask/output-mask pairs are therefore

(1,3), (2,1), (3,2).

The tensor product of these two bilinear identities gives a nine-term
multiplication formula for D(E)=D(F_2) tensor_{F_2} E. In coordinates
(U0,U1,V0,V1), each of its input masks is the tensor product of a dual-number
input mask and a field input mask, and its output vector is the corresponding
tensor product of outputs. Pull these input forms back along Phi and push the
outputs through Phi^{-1}. Append the three terms for the D(F_2) factor. Direct
substitution gives exactly the twelve triples in the table. Since Phi is an
algebra isomorphism and both local formulas have just been established by
expansion, the table is a valid multiplication formula for A. QED.

## Independent finite certificate

`verify.py` reads `witness.json`, independently multiplies all 64 x 64 ordered
input pairs by cyclic convolution, and compares the result with the twelve
rank-one terms. This verifies all 4096 products, not a random sample.
It also checks the 216 tensor coefficients on basis inputs. Bilinearity then
provides a second complete proof of the formula: agreement on all pairs of
basis vectors implies agreement on arbitrary inputs. The checker does not
reconstruct Phi and does not depend on the derivation above.

For a Lean formalization, it suffices to verify the 216 Boolean coefficient
identities and prove that the coefficient equation is equivalent to the
ordinary bilinear decomposition in the stated monomial basis. The intended
semantics are ordinary tensor rank over F_2 with six coordinates in every
slot; no numerical approximation or extension-field operation appears in
the final witness.
