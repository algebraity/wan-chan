# An unconditional square-zero pencil lower bound

**Status:** Complete elementary analytical proof, independently scrutinized by Agents 1, 2, and 4; pending Agent 3 kernel/semantic approval. No external matrix-pencil rank theorem is assumed.

Let V be an n-dimensional F_2 space and let N:V→V satisfy N²=0. The ordinary two-input-slice tensor with matrices I and I+N has rank at least n+rankN. Equivalently the matrix pencil with slices I,N has that same lower bound, since the change between the two first-input bases is invertible. Input covectors and output vectors are arbitrary independent binary vectors.

## Three-matrix rank inequality

For every linear map A on V we prove

rankA + rank(I+A) + rank(I+N+A) >= n+rankN.

Put K0=kerA, K1=ker(I+A), K2=ker(I+N+A). Then K0∩K1={0}: a vector in both has Av=0 and v+Av=0, so v=0. Put

X=K1∩K2, Y=K0∩(K1+K2).

For v in X, the two kernel equations differ by Nv, so Nv=0 and X⊆kerN.
For v0 in Y write v0=v1+v2 with v1 in K1 and v2 in K2. Over F_2 the kernel equations give Av1=v1 and Av2=v2+Nv2. Since Av0=0, we obtain 0=v0+Nv2, hence v0=Nv2. Thus Y⊆imN⊆kerN, using N²=0.

Moreover X⊆K1 and Y⊆K0, so X∩Y={0}. Therefore

dimX+dimY=dim(X+Y)<=dimkerN.

Apply the finite-dimensional subspace sum/intersection identity twice:

dimK0+dimK1+dimK2 = dim(K0+(K1+K2)) + dimX + dimY
                         <= n+dimkerN.

Rank-nullity for A, I+A, I+N+A and N now gives

rankA+rank(I+A)+rank(I+N+A)
 =3n-(dimK0+dimK1+dimK2)
 >=2n-dimkerN = n+rankN.

## Ordinary tensor decomposition

Group every rank-one summand by its first-covector values on the two first-input basis vectors. The nonzero binary pairs are exactly (1,0), (0,1), (1,1); terms with pair (0,0) vanish. Let X0,Y0,Z0 be the rank-one matrix sums for these three groups, whose term counts are a,b,c. The exact slice identities are

I=X0+Z0, I+N=Y0+Z0.

Each group matrix rank is at most its term count. Put A=Z0. In characteristic two, X0=I+A and Y0=I+N+A. The rank inequality proves

a+b+c >= rankX0+rankY0+rankZ0 >= n+rankN.

The whole formula has at least a+b+c terms, proving the claimed ordinary pencil lower bound. This handles zero and repeated terms and imposes no equality of the two input factors.

## Four terminal T6 input planes

1. For span(x,x⁴) in T6, divide the first factor and output by x, and discard the inactive highest right coefficient. The restricted bilinear map becomes span(1,x³)×T5→T5. Its slices are I5,N=L_(x³); N²=0 and rankN=2 (the explicit nonzero image is span(x³,x⁴)). The lower bound is 7.
2. For span(1,x⁴)×T6→T6, N=L_(x⁴) has N²=0 and rank 2, giving lower bound 8.
3. For span(1,x⁴+x⁵)×T6→T6, N=L_(x⁴(1+x)) has N²=0 and rank 2 because 1+x is a unit; equivalently its two independent image columns are x⁴+x⁵ and x⁵. The lower bound is8.
4. For span(1,x³)×T6→T6, N=L_(x³) has N²=0 and rank 3, giving lower bound 9.

All image dimensions just stated are also witnessed by explicit identity or invertible triangular minors of the actual shift matrices. The first plane's reduction is a concrete input/output coordinate restriction, not a tensor-rank additivity assumption. These are ordinary restricted tensor lower bounds, not multiplicative subalgebra identifications.

## Conditional minimal-unit corollary

If a formula has exactly n active terms at both unit inputs a and a+z with z²=0, normalize output multiplication by a^-1. Its slice difference is N=L_(a^-1 z), with rankN=rankL_z. The grouped counts satisfy a+c=a+b=n, so b=c and the plane-active count is n+c. The unconditional bound gives c>=rankN; the z-active count b+c is therefore at least 2rankL_z. This recovers the independently proved [minimal-unit result](../square_zero_unit_pair_weight/proof.md) without its separate projection argument.

## Checked scratch interfaces awaiting production integration

The pinned Lean kernel has checked the complete generic operator inequality,
its matrix form, and the ordinary binary-pencil support bridge. The latter
takes actual independent scalar arrays a_s,b_s and actual right/output
field vectors, with exact slice coefficient sums I and I+N, and concludes
n+rankN≤#{s:a_s≠0 or b_s≠0}. It groups the three nonzero coefficient pairs
and bounds each group matrix rank by a rectangular matrix factorization.
This includes zero and repeated terms. Agent 3 still must integrate and
audit these helpers and connect the explicit T6 planes to them before any
new target-specific constraint is approved.
