# Independent mathematical review: full SEM cross and marked H12/H13 form

Verdict: PASS for the structural conclusions of the corrected full manuscript, README.md SHA256 `6f802f8b7308b7ab64260fa65ddeef1b73c891f5b7de1aee6245e50f1a4adf45`. I read every line of the original97-line paper and the exact ancillary scope correction. No finite code, executable catalogue, solver, compiler or negative verifier was run. This is a mathematical structural result, not a finite H12/H13 exclusion or an extension-field tensor-rank bound.

One qualification was requested and applied before this review froze: the optional binary FLAG point improvement now explicitly assumes a decomposition with at most eighteen slots. The compiled all_weights_ne_five statement in flag_near5_exclusion18/Main.lean, lines22–25, has precisely r<=18 as a hypothesis. The original README hash `d2b0e4d80f12206e2328374b10345c6a6b8cdeb0cfeac2357e5cd5a7e7fe5c81` is preserved by the author under `.work/sl3_F_2/marked_H12_H13_before_FLAG_slot_scope_20261016.md`. Only that sentence changed; the field-independent block/cross/marking argument was not corrected or weakened. This history is provenance, not a runtime input.

## Trace pairing and actual block model over an arbitrary characteristic-two field

The matrix trace pairing on Mat3 is nondegenerate over every field. The trace-zero subspace has orthogonal complement kI, and tr(I)=three=one in characteristic two. Thus kI meets sl3 trivially and the restricted trace pairing is nondegenerate. It legitimately identifies an actual commutator output space with its corresponding covector image without changing rank. No input/covector identification is silently substituted for an annihilator.

For x=diag(1,1,0), direct block commutation gives W=centralizer(x) consisting of diag(B,tr B). This is a four-dimensional copy of Mat2, and sl3 decomposes as W plus the upper and lower off-diagonal two-dimensional blocks. Cyclic trace makes tau alternating under exchanging any two arguments up to sign; characteristic two removes that sign. Whole-family permutations therefore preserve the same actual tensor.

The off-diagonal block formula is correct. For a=[[A,u],[v,tr A]], commutation with w(B) has top block[A,B], upper block(B+tr(B)I)u, lower block v(B+tr(B)I), and scalar lower-right block zero. The linear map J(B)=B+tr(B)I is the2-by2 adjugate in characteristic two. Its trace equals tr B and J squared is the identity, including over nonperfect or finite characteristic-two fields. Thus when u or v is nonzero, varying B makes the corresponding projected output surject onto a two-dimensional space.

When a lies in W, the only contribution is the Mat2 adjoint map. A nonscalar2-by2 matrix has a cyclic vector over the field itself: otherwise every one-dimensional subspace would be invariant, and evaluating two independent vectors and their sum forces one common eigenvalue and hence a scalar. A commuting endomorphism is determined by its value on that cyclic vector. Every possible value is uniquely obtained from alpha I+beta A, proving centralizer dimension two and adjoint rank two without diagonalizability or field-extension assumptions.

Consequently Gamma_a vanishes exactly for a in kx; every other Gamma_a has rank at least two. This proves that the actual full W-by-V first-slice image L0 has dimension seven and no nonzero rank-one matrix. Symmetry between its first and third arguments gives the full third coefficient span Ann(kx), also of dimension seven. These are linear-image statements, not lower bounds on unrestricted tensor rank.

## Restriction by at most one full covector and the middle slice floor

Restriction from V* to Ann(Q)* has kernel exactly Q. Therefore quotienting a full cross output by dim Q at most one can reduce its matrix rank by at most one. A full rank-at-least-two cross matrix cannot become zero, so its first-slice kernel remains exactly kx. The restricted cross image LQ still has dimension seven for every such physical Q. It need not remain rank-one-free; the paper explicitly preserves that distinction.

For nonzero w(B), its adjoint map preserves each of the three stated block summands. The W-block rank is zero for scalar B and two otherwise; both off-diagonal block ranks equal rank J(B)=rank B. Thus the exact rank formula is rank(ad_B)+twice rank(B). A nonzero scalar B is invertible and gives rank four. A nonscalar nonzero B has rank at least one and gives rank at least four. The commutator/trace-form argument consequently proves rank M_w at least four at every nonzero actual input w in W, over the field itself.

## Same original selected-middle span and the stronger point floor

If at most three original G slots remain and B_H fails to span W*, choose a nonzero w in W annihilating all B_H. Every I term is already middle-zero there, so M_w is supplied by at most three G rank-one terms. Its rank-at-least-four contradiction proves restricted H-middle rank exactly four. This proof does not require a finite point census or any H10/H11 negative.

At any nonzero w in W, the active original H/G columns must include at least one H column, since the actual rank exceeds the number of G slots. Because w centralizes x, x lies in the radical of that slice and its full third image is a subspace of E=Ann(kx), of dimension rank M_w. The active full C columns span a space containing that image, and the active H column has C_h(x)=one, so lies outside E. The active full C span has dimension at least rank M_w plus one. Its dimension is bounded by the number of active original B columns, proving the claimed selected point floor.

The equivalent original-first relation is also valid over the general field: contraction at third x gives the nontrivial relation sum over active H of B_h(w)A_h=zero, with at least one nonzero coefficient. Hence the active full A span, too, has rank at most the number of active B columns minus one. This verifies that the new floor belongs to the same small-G mu-one original-factor interface, rather than an inherited receipt with different H counts. At x it gives selected point weight at least five. The separately compiled binary FLAG improvement to at least six is now correctly qualified by the at-most-eighteen-slot hypothesis and actual FLAG membership.

## Full original AH rank and full third-factor span

If G has at most one slot and full A_H rank were at most six, its annihilator would have dimension at least two and would contain x. Choose a outside kx in it. On the full W-cross, I and H vanish and at most one G term remains, of matrix rank at most one. This contradicts rank Gamma_a at least two. Since every A_h kills x, the opposite inequality gives full rank exactly seven and first-value kernel exactly kx.

The full third flattening of the actual cross has coefficient image E. Original I vanishes on W, so span(C_H,C_G) contains E. Any H column takes value one at x and lies outside E, making that span all V*. Consequently rank C_H is eight for G empty and at least seven for one G slot. H is nonempty in the intended H12/H13 form; this qualification is retained. These statements leave the entire original factors intact.

## The correct artificial marked kernel

For n=12 or13, beta has rank four and the original first-value space S has dimension seven. The third-x identity gives S contained in ker beta, whose dimension is n-four, namely eight or nine. Thus imposing equality with this unmarked kernel would be false.

Write rho=n-eleven, distinguishing the number of auxiliary mark coordinates from the decomposition length. The quotient(ker beta)/S has dimension rho. Choose a quotient basis, define a map m zero on S and inducing an isomorphism of this quotient with k^rho, and extend it linearly to all k^n. The augmented map(beta,m) then has kernel exactly S. Its rank is n-seven=four+rho, the entire dimension of its codomain, so it is surjective. This supplies a valid marking for every original form over the given field, without a finite-field counting assumption.

The auxiliary columns s_h are coefficient marks only. They are not new physical factor coordinates, nor an enlarged tensor symmetry. Adding beta-row combinations to m or changing the auxiliary basis leaves S fixed but merely duplicates parameter choices.

With Q=span(C_G) of dimension at most one, I and G vanish on W times Ann(Q). The original same-column Psi therefore maps S onto actual LQ. Both spaces have dimension seven, so Psi restricted to ker(beta,m)=S is an isomorphism. Its inverse on every full actual first slice uniquely recovers the original first-value map. This proves a complete necessary marked parameter interface. It neither asserts Psi(ker beta)=LQ nor drops the missing one/two coefficient directions.

## Marked capacities and the H13 multiplicity consequence

For indices T with marked columns in a chosen marked subspace U_tilde, their supported kernel has dimension |T| minus the rank of those columns, at least |T|-dim U_tilde. It lies in S and injects under Psi. Its physical first-middle factors lie in the projection U of U_tilde, so its image lies in LQ intersect(U tensor R*). This proves the displayed marked capacity. Taking U_tilde=U directsum k^rho yields the unmarked projected upper bound dim U+rho+dim of that actual intersection.

If LQ is rank-one-free, a proportional pair of marked columns gives a nonzero supported two-coordinate relation. Its Psi image has physical matrix rank at most one because their physical b columns are proportional. Injectivity excludes zero and rank-one-freeness excludes the remaining possibility. A zero marked column is likewise impossible: its supported coordinate is in S and maps to zero because its physical b is zero. Thus marked columns are nonzero and projectively distinct; original b columns need not be distinct.

At H13/G0, Q is zero and L0 is rank-one-free by the universal block proof. Here rho=two. For a nonzero binary middle direction, U has dimension one and L0 intersect(U tensor V*) is zero. Its original multiplicity is therefore at most one+two=three. In F2 projective distinctness is literal distinctness of marked columns. This is a necessary capacity statement, not a classification or an obstruction to all such marked lists.

## Contributions, pending work and scope

Root authored this structural manuscript after the earlier relation-map and characteristic-two discussions; I independently checked each block/rank/kernel/capacity argument and identified the ancillary FLAG slot-count qualification. This is shared mathematical context with independent review, not independent discovery of all ingredients. No finite execution or accepted-source modification was part of the review.

The field-independent conclusions concern actual commutator slice ranks, original-factor spans, a necessary marked representation and its capacities. They do not transfer the special H11 unmarked equality to H12/H13, establish a complete marked-domain cover, exclude either higher H case, prove ordinary tensor rank nineteen over F2, assert an algebraic-closure or other extension-field tensor-rank bound, complete actual Lean, or admit a production guard. Every such gate remains separate. The ordinary binary interval remains18–19.
