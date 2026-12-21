# Shared middle capacity at a semisimple radical

This full proof precedes clean implementation. It supplies a short algebraic capacity argument for the binary rank18 campaign. The centralizer lemmas themselves hold over every field of characteristic two; they do not determine tensor rank over an extension field. The proposed binary finite gate checks actual coordinates, positive minors, transport and original-count applications. Primary, ordinary, separate, final root, actual Lean and production gates remain distinct. The global binary interval remains18–19.

Let k have characteristic two, V=sl3(k), x=diag(1,1,0), and tau(a,b,c)=tr([a,b]c). The trace pairing on V is nondegenerate: its annihilator in Mat3(k) is the scalar matrices. Indeed pairing with the off-diagonal units forces an annihilator to be diagonal, and pairing with the trace-zero diagonal differences forces its diagonal entries to agree. A scalar matrix has trace equal to its scalar because3=1 in k. Thus a scalar in V is zero. Cyclicity of trace gives tau(V,u,r)=0 exactly when [u,r]=0.

The actual radical at x is its centralizer

`W={diag(A,tr(A)): A in Mat2(k)}`.

Indeed commuting with diag(1,1,0) kills the two off-block parts, and the trace-zero condition determines the last scalar entry. This identifies W with the four-dimensional space Mat2(k).

## Full common centralizers of subspaces of W

Write a general element of V as the block matrix `(P,v; w,tr(P))`, with P in Mat2(k), v a column and w a row. It centralizes diag(A,tr(A)) exactly when

`[P,A]=0`, `adj(A)v=0`, `w adj(A)=0`.

Here adj(A)=tr(A)I+A in characteristic two. Adjugation is an invertible linear involution on Mat2, and commutes with change of basis.

For a nonzero A, the full centralizer in V has dimension at most four. If A is a nonzero scalar, its Mat2 centralizer has dimension four and adj(A) is invertible, so both off-block kernels vanish. If A is nonscalar, its Mat2 centralizer has dimension two. To see the latter without a normal-form assumption, choose a vector z such that z,Az form a basis. If no such z existed, each vector in a fixed basis would be an eigenvector and their sum would force the two eigenvalues to agree, making A scalar. A commuting operator is determined by its value on z, so its centralizer has dimension at most two, and I,A give two independent commuting operators. Each off-block kernel has dimension at most one, since adj(A) is nonzero. The total is therefore at most four.

Now let U be any two-dimensional subspace of W, identified with a two-plane in Mat2. Its full common centralizer in V has dimension at most two. If the common right and left kernels of adj(U) are both zero, only P remains. U contains a nonscalar matrix, so the preceding Mat2 centralizer bound gives dimension at most two.

If a common right kernel L is nonzero, it is a line. The two-dimensional adj(U) is contained in the two-dimensional space of all endomorphisms killing L, so these spaces are equal. Choose a basis with L=span(e1). Then adj(U) is the whole space of matrices with zero first column, and U is the whole top-row space span(E11,E12). Its Mat2 centralizer consists exactly of the scalars. The common right kernel of adj(U) has dimension one, while its common left kernel is zero. The full common centralizer therefore has dimension1+1+0=2. A common left kernel is handled by transposition. The right-kernel normal form also shows that both common off-block kernels cannot be nonzero simultaneously. This exhausts all two-planes over any characteristic-two field.

For a three-dimensional U in W, both common off-block kernels vanish: an adj(U) of dimension three cannot be contained in a two-dimensional fixed-kernel or fixed-left-kernel space. Its Mat2 centralizer consists of scalars, since a nonscalar commuting P would have a two-dimensional centralizer containing U, which is impossible. Thus the full common centralizer has dimension one. The same upper bound holds for U=W. In summary the common-centralizer dimension upper bounds for U dimensions1,2,3,4 are respectively4,2,1,1.

## Joint middle images

For any input subspace R of V, let M(R) be the joint middle covector image of tau restricted to V×W×R. Its annihilator inside W is

`U={u in W: tau(V,u,R)=0}`,

the common centralizer of R inside W. Hence dim(U)=4−dim(M(R)), and R lies in the full common centralizer of U. The preceding bounds give:

* If dim(R)≥2, then dim(M(R))≥2. Otherwise U contains a three-plane whose common centralizer has dimension at most one.
* If dim(R)≥3, then dim(M(R))≥3. Otherwise U contains a two-plane whose common centralizer has dimension at most two.
* If dim(R)≥5, then dim(M(R))=4. Otherwise U contains a nonzero vector whose full centralizer has dimension at most four.

These are statements about the entire joint middle image. They are not obtained by selecting different decompositions for individual inputs. No condition that R contain x is required.

## Same original factor partition

Suppose an ordinary expression for tau has an original disjoint partition I/H/G, with every B_I annihilating W. Let g=|G|. Put R=Ann(span(full C_G)), so dim(R)≥8−g. On the entire V×W×R block, the original I and G terms vanish in middle and third modes respectively. The same original H family supplies that whole block, so its middle span has dimension at least dim(M(R)).

Therefore its full original B_H restrictions to W must have rank at least two if g≤6, at least three if g≤5, and exactly four if g≤3. This does not assume independence of any G products or full C columns, an ordinary-rank lower bound for a further restriction, or any common-C condition. All invisible third lifts remain in the full C_G whose actual annihilator R is used.

If additionally the same original H factors satisfy sum_H A_h⊗B_h|W=0 and have full first rank s, the usual same-slot map argument gives

`rank(B_H|W) ≤ |H|−s`.

Indeed the middle map into the original H slot space has image contained in the kernel of its full first-column map. Combining this with the preceding lower bounds excludes every profile with g≤6 and |H|−s≤1, with g≤5 and |H|−s≤2, or with g≤3 and |H|−s≤3.

In the precise mu1 near-five form, the original C=x identity supplies the zero H relation: I dies through B_I|W, G has C_G(x)=0, H has C_H(x)=1, and tau(V,W,x)=0. With J13=H disjoint union G, the capacity bounds imply:

* H7/G6 has s≤5.
* H8/G5 has s≤5.
* H9/G4 has s≤6.
* H10/G3 has s≤6.

Only these full-first-rank profiles are excluded. Lower H first ranks, full H8/H9/H10, arbitrary SEM13 and the global rank18 problem remain separate. The H7 bound overlaps an existing selected-rank consequence; it is not counted as an independent new global bound. No zero-mu conclusion is inferred without checking its own original partition interface.

## Binary finite checks and proof boundary

For the actual binary x=64, W has basis(1,4,64,128). The finite gate must enumerate every binary U subspace of W in dimensions1,2,3,4, with counts15,35,15,1. For each it reconstructs all literal covectors tau(u,a,-), with a over the full input basis and u over a basis of U. It supplies a positive minor of rank4,6,7,7 respectively. Their common-kernel dimensions are consequently at most4,2,1,1. Exact observed ranks and all physical common kernels remain recorded as calibration data. All28 semisimple input/covector transports and the full trace tensor must be checked.

The universal block proof above is a mathematical argument beyond the finite35-plane check; neither a binary point enumeration nor its receipt establishes its extension-field scope. A separate mathematical review and later appropriate Lean formalization must preserve the arbitrary-field block argument if that scope is retained. The binary finite application may instead use its explicit complete subspace enumeration. No extension-field tensor-rank conclusion or new production clause is made by this document.
