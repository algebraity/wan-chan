# A small finite matrix obstruction for the three-tight orbit14 profiles

This is a complete analytic exclusion of the four three-tight histogram
representatives in the conditional orbit14 extension route. It uses the
actual three-slice restriction, the already proved first-family plane65
live13/weight8 premise, and tight rank-six image containment. It does not
use opposite-family floors, orientation guards, near selectors, sorting,
nonzero original factors, or distinctness. It is not a global rank19 proof.

The complete18-histogram cover and its actual-automorphism six-case
reduction are in
[the fixed query](../regular_extension14_fixed_query/README.md) and
[the symmetry proof](../regular_extension14_fixed_symmetry/README.md).
Representatives0 through3 have outside weights6,6,6,8. Representatives4
and5 are excluded by the separate
[two-tight matrix obstruction](../orbit14_two_tight_rank_obstruction/README.md).

## The forced graph of summand groups

Use R=span(27,230), extension v=5, and the four affine inputs

    X=(5,30,227,248).

All their actual contractions have rank six. The first factor of every
retained term is nonzero on R and consequently evaluates to one on
exactly two of these four affine inputs. Regard the term as an edge
between those inputs. The five omitted first factors vanish on the
entire extension U=span(R,v), so they do not contribute to any of these
matrices. The four representative histograms specify every edge count.
Their three tight vertices form a triangle with edge counts2,2,1.
The unique vertex incident to the two count-two edges is called p;
the other two tight vertices are q,r. The fourth vertex is slack.

At a tight vertex the six opposite B columns and six opposite C columns
are independent, since their six products sum to a matrix of rank six.
Every subset of k such columns therefore contributes a matrix of rank
k; its complementary subset contributes a matrix of rank6-k. Both
column spaces are in the image of that actual contraction, equivalently
in the annihilator of its radical.

## Complete enumeration of a shared edge matrix

For a pair of tight inputs x,y let K_x,K_y be their actual radicals.
Every B and C column on their shared edge lies in

    L=Ann(K_x+K_y),

which the actual finite geometry verifies has dimension four. If the
edge has k slots, take their B columns b_1,...,b_k and C columns
c_1,...,c_k. For each actual contraction M_x choose any preimage u_j
with M_x u_j=b_j. Because the full tight B matrix is injective,
M_x=B C^T implies

    c_i dot u_j = delta_(i,j).

The value is independent of the chosen preimage because c_i
annihilates K_x. The same identities hold with preimages for M_y.
Thus every possible shared edge matrix occurs in the enumeration of
all ordered vectors b_i,c_i in the sixteen-element binary space L
satisfying both sets of duality identities.

For k=2 this gives192 ordered frames and32 distinct rank-two matrices;
each matrix has six frames. For k=1 it gives48 frames and48 rank-one
matrices. The finite verifier reconstructs all vectors and both
pairings directly from the actual matrices. It checks the exact ranks
of each shared matrix and both residuals. No choice of basis or a
representative list is used as a completeness assumption.

## The small rank contradiction

Let N_pq,N_pr be the rank-two shared matrices, and let N_qr be the
rank-one shared matrix. At the central tight vertex p, the first two
edge groups together have four slots. Necessity therefore gives

    rank(N_pq+N_pr)=4,
    rank(M_p+N_pq+N_pr)=2.

Among the32*32 ordered candidate matrix pairs exactly sixteen satisfy
these conditions, for each of the four actual cases.

At q the two shared tight-edge groups have three slots, so necessity
also gives

    rank(N_pq+N_qr)=3,
    rank(M_q+N_pq+N_qr)=3.

The corresponding two equations at r replace N_pq,M_q by N_pr,M_r.
For each of the sixteen central pairs, test every one of the48 complete
rank-one candidates on q-r. None satisfy both endpoint conditions.
Thus no triple of shared edge matrices is possible, contradicting the
original tight summand groups.

The finite leaf requires only1024 central-pair tests plus768 endpoint
candidate tests per case. Every test is a rank calculation on an
8-by-8 binary matrix. The second step checks every relevant candidate;
there is no search timeout, solver proof, or numerical tolerance.

## Scope and verification

`verify.py` regenerates the complete candidate spaces and checks the
entire finite contradiction. `data.json` records actual matrices,
radicals, ordered tight vertices, all candidate matrices, the sixteen
central pairs, and stage counts. `verification.json` pins source and
data hashes and records the complete replay.

The finite obstruction is conditional on the first-family R13/T8
histogram coverage and common-kernel extension choice. Other extension
orbits have actual local SAT relaxations, so this result does not
establish a universal plane-live14 bound. Generic Lean coverage and
finite-rank replay remain pending. No new solver constraint is admitted
by this analytic package.
