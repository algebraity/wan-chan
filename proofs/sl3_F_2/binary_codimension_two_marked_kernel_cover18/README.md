# Binary codimension-two coefficient-kernel cover and supported-relation bounds

This is a proof-first binary linear-algebra lemma for the original H13/G0 form. It gives a complete necessary coefficient-kernel cover, not a marked-model catalogue or H13 exclusion. No computation precedes this proof. Ordinary binary tensor rank remains18–19; actual Lean and production are separate.

The application inherits only the [full-cross/marked-kernel structural form](../semisimple_full_cross_rank_two_marked_H12_H13_form18/README.md), SHA6f802f8b7308b7ab64260fa65ddeef1b73c891f5b7de1aee6245e50f1a4adf45, whose separate mathematical review is44c856f818e0961d452c039a961fb38b27c296d00b2f44c48ad51e5ee7a32301. Its [projected H13 necessary form](../semisimple_near5_thirteen_mu1_H13_projected_middle_capacity_form18/README.md), SHAa98821ba80e329e9dc1d40753159cd89ae7dc35983b1e65dd8a4840eb3a2200c, retains all original factor associations. No exploratory count is a premise.

## Original coefficient spaces

Let b_1,...,b_13 be the thirteen original nonzero restricted middle covectors in a four-dimensional binary space B, with span B. Put E=F2^13, beta(e_i)=b_i and D=ker(beta), so dim(D)=nine. Let the original first-value row space S have dimension seven inside D. For original full third covectors c_i, define

    Phi(d)=sum_i d_i (b_i tensor c_i).

The actual original tensor identity gives Phi restricted to S as an isomorphism onto the fixed seven-dimensional full-cross image L0. The structural lemma proves L0 contains no nonzero rank-one matrix. Neither Phi(D) subset L0 nor injectivity of Phi on all D is assumed.

Every possible S is the kernel of a surjection q:D->F2^2. Conversely the kernel of each such surjection is a seven-dimensional subspace of D. Two surjections have the same kernel precisely when related by postcomposition with an element of GL2(F2), whose size is(4-one)(4-two)=six. This postcomposition only changes quotient coordinates; it is not a physical tensor symmetry.

## Exact complete plane cover

Choose any basis of D. A surjection q is a pair of independent linear forms a,b in Ddual. Over F2, a plane M=span(a,b) has precisely three nonzero words a,b,a+b. Order all nine-bit words numerically. The loop

    one <= a < b < c=a XOR b <=511

visits each two-dimensional dual plane exactly once, by its two smallest nonzero words. Their common annihilator S is recovered exactly and every seven-dimensional S appears once.

There are511 choices of a nonzero a and510 choices of b outside its span. Each plane has six ordered bases. Therefore the complete unfiltered cover has

    511*510/six = 43,435

kernels. There is no arbitrary mark assignment, physical coordinate deletion, middle GL4 quotient or tensor-factor permutation in this statement.

## Repeated original middle columns

For each middle direction b appearing m_b times, let U_b be the subspace of E supported on those original indices with coordinate sum zero. It lies in D and has dimension m_b-one. The U_b form a direct sum because their original supports are disjoint.

If b_i=b_j and i differs from j, the nonzero relation e_i+e_j lies in D and Phi(e_i+e_j)=b_i tensor(c_i+c_j), of rank at most one. It cannot belong to S: otherwise injectivity of Phi restricted to S and rank-one-freeness of L0 would contradict each other. Thus every pair of repeated occurrences has distinct q images.

For m_b=three, U_b has dimension two and its three nonzero words are exactly the three pair differences. None can lie in ker(q), so q restricted to U_b is an isomorphism onto F2^2. For m_b=two it must be nonzero on its one-dimensional U_b. For m_b greater than four these distinct quotient images are impossible; the stronger projected point capacity already gives m_b at most three in this application.

Let n2,n3 count directions of multiplicity two/three, and r=n2+two*n3, the dimension of the direct sum U of repeated-difference spaces. If s is the number of occupied middle directions, r=thirteen-s. Extend any basis of U to one of D.

If n3 is positive, assigning q on each two-dimensional triple group gives six choices, on each one-dimensional pair group gives three choices, and on the remaining nine-r basis vectors gives four choices. Surjectivity is automatic from any triple group. Dividing by six gives exactly

    N(n2,n3)=6^n3 * 3^n2 * 4^(nine-r) /six.

If n3=zero and n2 is positive, there are3^n2*4^(nine-n2) maps satisfying all pair constraints. A rank-one map has one of three possible nonzero image lines; its value on each pair generator is forced to the nonzero vector of that line, while its remaining basis values have two choices each. Thus subtract exactly3*2^(nine-n2) rank-one maps, then divide by six:

    N(n2,zero)=(3^n2*4^(nine-n2)-3*2^(nine-n2))/six.

If n2=n3=zero, all linear maps are allowed initially. Subtract the three*(2^nine-one) rank-one maps and the one rank-zero map, giving

    N(zero,zero)=(4^nine-3*2^nine+two)/six=43,435.

These are exact counts of coefficient kernels meeting the repeated-pair restrictions only. They are independent of the actual positions of distinct middle directions. They do not assert the remaining supported-relation, full cross membership, affine C(x)=one, original AH, outside-source or full tensor equations.

## Every physical middle subspace gives a stronger necessary bound

For any physical U subset B let I_U be the original indices with b_i in U. Define

    D_U=D intersect F2^(I_U),
    ell_U=dim(L0 intersect(U tensor Vdual)).

Rank-nullity on the actual restricted middle map gives dim(D_U)=|I_U|-rank{b_i:i in I_U}. If d is in S intersect D_U, then Phi(d) lies in L0 intersect(U tensor Vdual). Injectivity on S therefore gives

    dim(S intersect D_U)<=ell_U.

Since S=ker(q), this is exactly

    rank(q restricted to D_U)>=dim(D_U)-ell_U.

A right side greater than two immediately excludes this middle multiset. A nonpositive right side adds no constraint. Unlike a projected occupancy bound using dim(U), this uses the actual rank of the occupied original middle columns. Repeated-pair/triple restrictions are the point-subspace instances of this same argument.

For the binary dual plane M with nonzero forms a,b,c=a+b, write Z_U=Ann_(Ddual)(D_U). The rank of q on D_U is the dimension of the image of M under restriction to D_U. Hence:

* A required rank at least two means M intersect Z_U is zero. Equivalently each of a,b,c is outside Z_U.
* A required rank at least one means M is not contained in Z_U. Equivalently a and b are not both in Z_U.

This yields a complete finite enumeration plan: compute each actual D_U and ell_U for all65 physical point/line/hyperplane subspaces; prefilter allowed nonzero dual words by every rank-two condition; enumerate a<b<c=a+b within that allowed set; reject any pair simultaneously annihilating a rank-one-required D_U. Each accepted dual plane gives its exact seven-dimensional S. All rejections are necessary supported-relation constraints. An empty complete cover would be an obstruction only after exact original hypotheses and all finite reconstruction/ordinary/separate/restored gates. A nonempty cover supplies possible coefficient spaces, not full factors or tensor decompositions.

## Scope and next steps

All labels remain the same thirteen original H occurrences. No unmarked repeated direction is declared impossible, no outside I factor or invisible middle/third lift is fixed, and C_h(x)=one remains an additional original affine condition for subsequent membership reconstruction. Any actual source normalizations or simultaneous slot-permutation reduction must later be explicitly bound to the full tensor. No exploratory census is consumed here, and no code, compiler, solver or negative producer is executed by this proof.

Root derived this quotient-plane count and annihilator filter while Agent2 independently organized the projected H13 census and supported-relation refinement. These shared mathematical contributions must be disclosed in later independent reviews. No H11/H12/H13 or global exclusion, extension-field transfer, actual Lean theorem or production clause follows from this lemma alone.
