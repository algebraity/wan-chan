# Near-tight orientation intersections and choice graphs

Let an18-term binary decomposition of the symmetric trace tensor have fixed first covectors a_t. Write M_x=τ(x,-,-), d_x=rank M_x, w_x=#{t:a_t(x)=1}, and R_x=ker M_x. For each slot let R_t be the span of every R_z for which w_z=d_z and a_t(z)=1, and put L_t=R_t^⊥. The checked tight-slice radical theorem gives b_t,c_t∈L_t.

Call x near-tight when w_x=d_x+1. The checked near-tight-slice radical theorem says that either all b_t with a_t(x)=1 annihilate R_x, or all c_t with a_t(x)=1 annihilate R_x. Choose one of these two alternatives for each near-tight x. This is a single choice shared by every active slot at x. Since M_x is symmetric, annihilating R_x is equivalent to lying in im M_x; the proof below can equally use annihilators and needs no image-completeness calculation.

For each slot t active at near-tight x, if

    span(R_t ∪ R_x)=F2^8,

then whichever alternative is chosen, the selected opposite factor at t vanishes. The term is therefore zero. This detects forced zero terms without fixing a choice.

For two near-tight directions x,y active at the same slot t, suppose

    span(R_t ∪ R_x ∪ R_y)=F2^8.

If their alternatives both select b, then b_t annihilates this full span and b_t=0. If both select c, likewise c_t=0. Thus, unless slot t is a zero term, the choices at x and y must be different. Create a graph whose vertices are near-tight directions, labelling an edge x-y by every slot t that certifies this full-span condition. A nonzero slot forces every edge bearing its label to join opposite choices.

The independently established rank lower bound17 implies an18-term decomposition has at most one zero term: deleting two zero terms would give a decomposition with at most16 terms. For each possible exceptional slot e, discard only edges all of whose labels equal e. Every other edge still has a nonzero certifying slot and must join opposite choices. If this graph contains an odd cycle, alternating the two choices around that cycle is impossible. If a forced zero slot differs from e, that candidate exception is already impossible. If every possible exception e is excluded by either two forced slots or such an odd cycle, the supplied first family admits no18-term decomposition.

This proves a necessary orientation condition for a fixed first family. It supplies no unrestricted tensor-rank lower bound. The at-most-one-zero version uses rank≥17; after rank≥18 is independently established, every factor of a minimal18-term decomposition is nonzero and a single forced slot or a single odd cycle suffices.

Finite certificates identify the exact first family, actual contractions and radicals, the tight and near-tight directions, full-rank span witnesses and odd cycles. Gaussian elimination is used only to discover witnesses; a final checker can verify the listed vectors have binary rank8 and belong to the stated kernels, and verify odd-cycle edge labels directly. The near-tight theorem is already formalized in `lean/Sl3Rank/SliceRadical.lean` as `Decomp.near_tight_slice`; the new choice-graph composition is requested separately. No new clause is admitted here.

## Stronger version using mandatory nonzero slots

If slot t is active at any tight direction z, its outer product is necessarily nonzero. Otherwise the rank-d_z contraction would be represented by fewer than d_z rank-one matrices, contrary to its rank. Thus both opposite factors at t are nonzero, with no global tensor-rank assumption.

Every choice-graph edge labelled by such a tight-active slot is therefore mandatory. An odd cycle using only tight-active labels directly excludes the family, without allowing an exceptional zero slot or invoking rank≥17. Similarly, a forced zero at a tight-active slot directly excludes the family. The verifier records `mandatory_nonzero_slots`, a mandatory odd-cycle witness, and `excluded_unconditionally` separately from the weaker at-most-one-zero graph audit.

For seed501, the three near directions34,21,104 form a triangle whose three edges are all labelled by the same tight-active slot1. For seed503, the directions15,9,76 give the same obstruction at tight-active slot3. Each triangle forces that slot's selected opposite factor to zero by the two-choice pigeonhole principle, contradicting the tight matrix-rank argument. These provide compact analytic explanations for the independent fixed-family SAT refutations. The18 genuine19-term positive controls have no mandatory obstruction and their actual opposite factors directly supply compatible near choices.
