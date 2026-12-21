# Full SEM cross rank and the marked middle interface for H12/H13

This is a proof-first structural lemma, with no finite code or numerical exclusion. It repairs the coefficient-kernel interface for H12/H13 rather than transferring the special H11 equality. The argument is over any field k of characteristic two. Its intended immediate use is the binary search; no tensor-rank bound over an algebraic closure is asserted.

Let V=sl3(k) with tau(a,b,c)=tr(a[b,c]), and fix x=diag(1,1,0). The trace form on V is nondegenerate: on Mat3 its orthogonal complement to the trace-zero hyperplane is kI, and tr(I)=three=one in k, so that complement meets V trivially. Thus a commutator image and the corresponding covector image have the same dimension. Characteristic two and cyclic trace make tau invariant under all whole-family permutations.

The radical W of M_x is its centralizer in V. Explicitly

`W={w(B)=diag(B,tr B):B in Mat2(k)}`,

of dimension four. Write N=Ann(W) and E=Ann(kx); both are full covector spaces, of dimensions four and seven respectively. Physical inputs and covectors remain distinct. In the binary unit coordinates used elsewhere, x=64 and W has ordered basis[1,4,64,128].

## Every nonzero full cross matrix has rank at least two

For a in V let Gamma_a:W -> V be b -> [a,b]. The corresponding full cross matrix is tau(a,-,-) on W times V. We prove

`Gamma_a=zero iff a in kx; otherwise rank Gamma_a >=two`.

First suppose a lies in W, say a=w(A). Then Gamma_a(w(B))=diag([A,B],zero). If A is scalar this is zero and a is a multiple of x. If A is nonscalar, the centralizer of A in Mat2 has dimension two, so rank(ad_A)=two. For completeness, a nonscalar two-by-two matrix has a cyclic vector v, with v,Av independent: if every vector were its own eigenvector, applying A to two independent vectors and their sum would force A scalar. Any matrix commuting with A is determined by its value on v, and every such value is supplied by a unique alpha I+beta A. This proves the centralizer assertion over k itself.

Now write an arbitrary a in blocks as

`a=[[A,u],[v,tr A]]`,

where u is a two-column and v a two-row. For w(B), its commutator has upper off-diagonal block `(B+tr(B)I)u` and lower off-diagonal block `v(B+tr(B)I)`. The map J:B -> B+tr(B)I is the two-by-two adjugate linear map and is an involution in characteristic two. If u is nonzero, B -> J(B)u surjects onto k^2; if v is nonzero, B -> vJ(B) surjects onto the two-dimensional row space. Either projection proves rank Gamma_a at least two. These cases exhaust a outside W and establish the assertion.

Consequently the full cross first-slice space

`L_0={tau(a,-,-)|_(W times V):a in V}`

has dimension seven and contains no nonzero rank-one matrix. Its first-slice kernel is exactly kx. By symmetry between the first and third inputs, its full third coefficient span is exactly E=Ann(kx).

If Q is any covector space of dimension at most one, put R=Ann(Q). Restricting a full cross matrix to W times R composes its output with the quotient V* -> V*/Q. A nonzero full cross has rank at least two and hence cannot become zero after a quotient by at most one dimension. Therefore

`L_Q={tau(a,-,-)|_(W times R):a in V}`

still has dimension seven and first kernel kx. No claim that all its nonzero matrices still have rank two is made; some may now have rank one.

## Every nonzero middle point in W has full slice rank at least four

For w(B) in W, the adjoint map on V preserves the direct block decomposition into W, upper off-diagonal two-columns and lower off-diagonal two-rows. On W its rank is zero when B is scalar and two otherwise. On each off-diagonal summand its rank equals rank J(B), which equals rank B for every two-by-two B. Thus

`rank M_(w(B)) = rank(ad_B on Mat2)+two*rank(B)`.

For a nonzero scalar B this is four. For nonscalar nonzero B it is at least two+two=four. This proves the universal full slice lower four on every nonzero point of W, without enumerating binary points. Trace-form identification is used only after the commutator rank is computed.

## Consequences for the same original H/G families

Suppose an original decomposition of tau is partitioned as I disjoint H disjoint G, every B_i for i in I vanishes on W, and every A_h,A_g kills x. Assume also C_h(x)=one on H and C_g(x)=zero on G. These are the precise same original families; no local model is identified with a full decomposition.

If G has at most three slots, the restricted H middle columns span W*. Otherwise a nonzero w in W annihilates all B_H. Original I and H vanish at that middle input and only at most three G terms remain, giving rank M_w at most three, contrary to the preceding rank-four lemma. Thus rank(B_H|W)=four.

There is also a new selected-family point floor at EVERY nonzero w in W. Its full slice M_w has rank r at least four and uses only B-active H/G slots. At most three slots are G, so some active slot is H. Since x lies in the radical of M_w, its full third image lies in E=Ann(kx). The active C columns span that image, but an active H column has value one at x and lies outside E. Their span has dimension at least r+one. Hence the number of active original B columns is at least

`B_weight(w) >= rank(M_w)+one`.

Equivalently, contraction of that slice at third x supplies a nonzero coefficient relation among the active full A columns. The point floor is a new structural consequence of this small-G mu-one interface, not a claim inherited from the earlier whole-H10 receipt. In particular B_weight(x) is at least five. Over F2, for a decomposition with at most eighteen slots, at an actual FLAG point in W the separately compiled no-FLAG-five theorem improves this to at least six; that improvement is not part of the field-independent algebra here.

If G has at most one slot, the full original A_H rank is exactly seven. It is at most seven since every A_h kills x. If it were at most six, some a outside kx would annihilate every A_h. Evaluating the full W-cross at first a kills I and H and leaves at most one rank-one G matrix, contrary to rank Gamma_a at least two. Thus the original first-value map F:V -> k^H has rank seven and kernel exactly kx.

The third flattening on V times W times V has full coefficient image E. Hence span(C_H,C_G) contains E. Any H column has value one at x, so it lies outside E and that span is all V*. For G empty this gives full rank C_H=eight; for G of size one it gives rank C_H at least seven. In the intended H12/H13 forms H is nonempty.

These deductions are universal for the stated original-factor interface. They do not use an ordinary restriction rank thirteen, binary projective counts or a solver result.

## The correct marked coefficient kernel

Now take n=|H| equal to twelve or thirteen and G of size at most one. Let beta:k^n -> W* send a coefficient word to the same original restricted B_H linear combination, and let S=F(V) be the original first-value row space. The third-x identity gives S subset ker beta. We have

`dim S=seven; dim ker beta=n-four`.

Thus equality holds only for H11, which is not the current case. Put r=n-eleven, so r=one at H12 and two at H13. Choose a linear map m:k^n -> k^r whose restriction to ker beta induces an isomorphism `(ker beta)/S -> k^r`. Such a map is obtained by choosing and extending a basis of this quotient. Then the marked middle map

`beta_tilde=(beta,m):k^n -> W* directsum k^r`

is surjective, has dimension-four-plus-r image and has kernel EXACTLY S. Its columns are the original b_h paired with auxiliary marks s_h. These marks are coefficient parameters; they are not physical tensor-factor coordinates or an actual GL_(4+r) tensor symmetry.

Let Q=span(C_G), so dim Q<=one, and R=Ann(Q). Define Psi(d)=sum_h d_h b_h tensor(C_h|R) using the ORIGINAL b_h,c_h, not the auxiliary marks. Original I and G vanish on W times R, and therefore Psi(S)=L_Q. Both spaces have dimension seven, so Psi|S is an isomorphism. Every original full first-value row is recovered uniquely by

`F(a)=(Psi|_(ker beta_tilde))^(-1)(tau(a,-,-)|_(W times R))`.

Conversely every original form produces at least one such marking and satisfies this exact operator identity. Hence the marked system is a complete necessary parameter cover for the original H12/H13 first factors. It does not discard the missing one/two coefficient directions or falsely impose Psi(ker beta)=L_Q. Adding beta rows to marks or changing their auxiliary basis preserves the marked kernel, but is merely a redundancy of parameters; it is not a tensor symmetry.

## Marked capacity and the H13 rank-one-free specialization

For a subspace U_tilde of W* directsum k^r, let T be the indices whose marked columns lie in U_tilde. Let U be its projection to W*. The supported relation subspace in ker beta_tilde has dimension at least |T|-dim U_tilde. Its injective Psi image lies in `L_Q intersect(U tensor R*)`. Thus

`|T| <= dim U_tilde + dim(L_Q intersect(U tensor R*))`.

In particular, for all original middle U,

`#{h:b_h in U} <= dim U+r+dim(L_Q intersect(U tensor R*))`.

If L_Q contains no rank-one matrix, no two marked columns can be projectively proportional: the corresponding supported two-coordinate relation maps to a rank-one or zero matrix, contradicting rank-one-freeness or injectivity. The ORIGINAL b columns may repeat and must not be declared distinct.

At H13/G0 take Q=zero. The universal full L_0 has no nonzero rank-one matrix, r=two and each nonzero binary middle direction can occur at most THREE times by the point capacity. The marked columns themselves are distinct in W* directsum F2^2. This is a necessary parameter constraint, not a finite H13 obstruction or a classification of its possible markings.

The field-independent cross/rank/marking arguments above are the only new conclusions. Complete marked-domain coverage, any finite H12/H13 negative, actual Lean assembly, production admission, global binary rank nineteen and any algebraic-closure rank remain open. The ordinary binary interval remains18–19.
