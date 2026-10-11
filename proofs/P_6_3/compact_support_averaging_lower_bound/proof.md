# Nine finite seeds certify the support lower bound

Status: complete analytic route with native field-minor, finite-incidence and transport data; pending independent final certificate review and Lean closure. This is a smaller alternative proof of the [support-averaging lower bound](../support_averaging_lower_bound/proof.md). It does not use the Wang certificate or the completeness of a GL2 orbit catalog as a premise.

All formulas are ordinary formulas for the actual full product F3[x]_(degree<6)×F3[x]_(degree<6)→F3[x]_(degree<11). Their two input functionals are independent. Support on a list of input vectors means the number of positions whose first functional is nonzero on at least one listed vector. Zero and repeated factors are allowed throughout the inference. Every construction also applies to the second slot by exchanging inputs.

## Generic finite support rules

Every nonzero input contracts the multiplication map to an injective six-dimensional map, since the polynomial ring is a domain. Therefore at least six terms are active on each nonzero input. On a two-dimensional plane its four projective directions each need six active positions, and each nonzero restricted functional is active on exactly three directions. This gives a plane support lower bound eight.

For an independent input pair a,b, form the eleven-by-twelve matrix with columns ax^j and bx^j, 0≤j<6, in the actual eleven output coordinates. An invertible q-by-q minor proves the product output span has dimension at least q. The formula restricted to that plane expresses every such product in the span of outputs at its active positions, so the plane support is at least q. Combine the two bounds to obtain max(8,q). Both the input pair's independence and the output minor can be checked directly over actual F3.

For n=3,4,6 define the following explicit projective coordinate list: each nonzero row is scaled to have highest nonzero entry one, and every row of that shape is included exactly once. The list lengths are 13,40,364, respectively. For a row h with highest nonzero index d, its kernel basis consists of e_j−h_j e_d for all j≠d. This basis is independent, annihilated by h, and spans its entire kernel: when h·x=0, x=Σ_(j≠d)x_j(e_j−h_j e_d).

The finite count properties used below are exact:

* every nonzero three-coordinate functional is nonzero on twelve of the thirteen listed kernel planes;
* every nonzero four-coordinate functional is nonzero on thirty-nine of the forty listed kernel three-spaces;
* every nonzero six-coordinate functional is nonzero on 363 of the 364 listed kernel hyperplanes.

Zero functionals are active on none. These properties follow because the only kernel list on which a nonzero functional vanishes is its own projective kernel. They can also be checked exhaustively for all 27,81,729 coordinate functionals, respectively. Such a check is finite field arithmetic, not a count of Boolean assignments with values two ignored.

## The nine four-dimensional seeds

Each seed is an explicit independent list E of four actual input vectors. Use the forty coordinate kernel bases above to embed forty three-spaces in span E. In each of those three-spaces use the thirteen coordinate kernel bases to embed thirteen actual planes. The certificate supplies the actual plane pair and an invertible minor of its product coefficient matrix. It assigns each plane lower bound max(8,q).

If A is one of the embedded three-spaces and its thirteen plane bounds sum to z, then 12·support(A)≥z by the first finite count property. Assign its lower bound ceil(z/12). If these forty three-space bounds sum to y for the seed, then 39·support(E)≥y by the second count property. These double-count identities hold term by term for every actual formula, including terms that vanish on the seed; summing then gives the stated inequalities.

The eight nonevaluation seeds in the certificate have sums of three-space lower bounds

476,475,476,476,475,476,474,476.

Every one exceeds 12·39=468, so its support is at least thirteen. The ninth, an evaluation-hyperplane seed, has sum 435, exceeding 11·39=429, so its support is at least twelve. The certificate contains all seed bases, all forty local three-space records per seed, all thirteen referenced plane bounds per record, and every actual field minor. The assigned support bounds are justified by the displayed finite inference, rather than by a catalog assertion about restricted rank.

## Actual polynomial transports and complete containment cover

For an invertible two-by-two matrix g over F3, homogenize an input polynomial to degree five, substitute the two homogeneous variables by g, then dehomogenize. Let P_g be the resulting six-by-six input coefficient matrix. Apply the same substitution at degree ten to obtain the eleven-by-eleven output matrix Q_g. Homogeneous multiplication gives

(P_g a)(P_g b)=Q_g(ab)

for all inputs. Both matrices are invertible. In the finite certificate every one of the 48 matrices has explicit field inverses; each product identity is checked at all 396 actual tensor coefficients. By bilinearity these coefficient identities establish the displayed product identity at every actual input pair.

Consequently support lower bounds transport to P_g E. Given an exact formula for ab, its evaluations at P_g a,P_g b and output compensation by Q_g^(-1) give another exact formula. Its first support on E is exactly the original first support on P_g E. Thus every formula has support at least the seed bound on its transported input list. The same argument holds for second support.

The certificate includes one record for every one of the 364 normalized nonzero ambient input rows h. Each record supplies a seed index and a group index and checks h·(P_g E_j)=0 for all four seed basis vectors. The explicit kernel-basis identity above therefore proves P_g span E≤ker h. Support is monotone under subspace inclusion, so ker h has at least the seed's support bound.

The supplied records cover all 364 rows directly. The records for h words 1,243,364,455 use the support-twelve seed. Every other record uses a support-thirteen seed. Completeness is a finite equality of the list of covered words with the complete normalized projective list, not an assumption that some independently described 23-orbit classification is complete. Arbitrary unnormalized nonzero input rows define the same kernel as one of these rows, by scaling.

## Full lower fourteen and rank-fourteen consequences

Every formula consequently has first support at least thirteen on 360 nonevaluation hyperplanes and at least twelve on the four evaluation hyperplanes. The third count property gives

363r≥Σ_h support(ker h)≥360·13+4·12=4728>13·363=4719.

Hence every exact ordinary formula has r≥14. This includes arbitrary zero padding and arbitrary independent functionals, and makes no symmetric-algorithm or literature lower-bound assumption.

At length fourteen a factor in a nonevaluation projective class occurs at most once, and a factor in one of the four evaluation classes occurs at most twice, because all its copies are inactive on the corresponding kernel. These bounds apply separately to first and second factors. No factor in either input or output slot can be zero: such a summand contributes zero, so replacing its first factor by zero preserves exactness; then the total hyperplane support is at most 13·363, contradicting 4728. This avoids requiring a formal deletion/reindexing lemma.

In a simultaneously proved four-evaluation normalized formula, the four selected terms use each evaluation input class once. Therefore all ten unselected first factors are distinct, and all ten unselected second factors are distinct. This is a distinctness theorem on two independent lists, not an assertion that the lists coincide or can both be sorted by separate permutations. Only a whole-triple permutation justified by the existence normalizer may impose an ordering.

Before any Boolean use, Agent3 must close the actual minor/support argument, the three finite count properties, the seed inference, all transport identities/inverses, the complete containment cover, scalar class normalization, and the particular clause/cardinality/order interface. A Python certificate by itself is not a Lean proof term. The lower-fourteen theorem does not determine whether the exact ordinary rank is fourteen or fifteen.
