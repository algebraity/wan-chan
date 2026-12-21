# The regular affine four-exception code20 branch is impossible

In the canonical twenty-low-word code, suppose all weight-six input contractions
except possibly E={4,6,24,26} have rank six. Then no symmetric alternating tensor
with the selected eighteen columns can satisfy these hypotheses. In particular
this excludes the remaining regular affine-quad orbit from
four_low_rank4_reduction18. If an actual eighteen-term code20 family has exactly
four rank-four low inputs, their canonical set must instead be the distinguished
set {1,3,29,225}. No global rank-nineteen conclusion follows.

The obstruction holds in a full linear slot-matrix relaxation, stronger than
requiring actual products. It needs no physical semisimple quad geometry and
no distinctness or opposite nonzero/pair independence premise. All finite
consequences below are32 explicit XOR row certificates, not a256-case search.

## Tight constraints give fixed opposite domains

The canonical selected columns are

    q=[39,83,121,159,235,1,110,182,218,2,28,4,8,16,224,32,64,128].

Let Y be their twenty weight-six inputs. After simultaneous input pullback
and whole-term permutation the tensor is S=sum_t q_t tensor b_t tensor c_t,
symmetric and alternating. Every y in Y minus E has exactly six active terms
and contraction rank six. Tightness makes each active b_t,c_t annihilate y,
since y itself is in the radical of its alternating slice. Define

    H_t=span{y in Y minus E:q_t(y)=1}, D_t=Ann(H_t).

Both opposite slot factors belong D_t. data.json explicitly lists each retained
input set, support-span basis, domain and its basis. The following relaxation
therefore contains every actual tensor:

    S belongs L=sum_t q_t tensor (D_t tensor D_t).

Allow arbitrary matrices in D_t tensor D_t instead of rank-one products.
This weakens constraints; it introduces no invalid necessary condition.
The explicit basis outer products give156 scalar parameters theta_j and

    S(theta)=sum_j theta_j G_j.

## Symmetry forces a four-dimensional kernel at the retained input1

Swapping the first two or last two tensor positions and setting every
repeated-input coefficient to zero gives1088 homogeneous necessary equations
in theta. data.json records their coefficient rows and entry labels.

Choose the explicit four-vector input list K in data.json. Its vectors are
linearly independent. For EVERY row i of the contraction M=S(1,-,-) and EVERY
k in K, a checked XOR combination of those1088 necessary equations gives

    sum_j M_ij k_j = 0.

The32 certificates expose the corresponding parameter coefficient mask and
source-row indices. Replaying the source-row XOR gives exactly that coefficient
mask, with right side zero. Thus each displayed equation is a necessary linear
consequence, irrespective of how the certificates were discovered. No claim
about Gaussian elimination's exhaustive kernel is needed.

Consequently all four independent k lie in ker(M). The matrix has dimension
eight, so rank(M)<=8-4=4 by rank-nullity. But1 lies in Y minus E and hence its
contraction is required to have rank six. This contradiction excludes the
entire relaxed tensor space, and therefore every actual factor decomposition
in this branch.

The certificates were found from an eight-dimensional homogeneous alternating
tensor image. The proof does not enumerate that image or assume its completeness;
only the32 checked equations and the four-vector independence enter.

## Actual branch consequence and field scope

The complete previous quad cover leaves two code20 four-exception orbits.
This argument excludes the one represented by {4,6,24,26} without using the
other quad's proof or assuming opposite factor minimum six. Therefore if
exactly four weight-six words of an actual code20 family have physical rank
four, their set is the remaining orbit {1,3,29,225}. Its four words are the
unique code-point orbit whose active six selected columns have rank five.
That branch remains open; its two never-retained-tight slots require separate
analysis.

The generic fixed-column/domain linear argument and XOR certificates remain
valid over characteristic-two field extensions under the same retained rank-six
hypotheses: the source rows are binary, and the four vectors remain independent.
The finite binary code classification and actual physical point reductions
are separate premises and are not asserted over an algebraic closure.

verify.py reconstructs all domains and156 matrix generators, checks the32
scalar row identities against the actual tensor entries, and verifies the
four-vector independence. All earlier frozen data is preserved. This proof
awaits independent and Lean composition; the certified interval remains18–19.
