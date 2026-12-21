# The remaining semisimple weight-five branches

This is a necessary structural reduction, not an exclusion. Let x be
a semisimple rank-four point, W=ker(M_x), and suppose A has weight
five in an ordinary decomposition with at most eighteen terms. Pad
to eighteen slots. Near-tightness selects an opposite family B that
annihilates W on A's five active slots G. The existing centralizer
restriction lower bound is12 here, so B-live(W) is either12 or13.
This is exactly where the flag minimal13 argument stops applying.

## The12-live branch

If B-live=12, its zero-on-W set S has six slots and contains G. The
other twelve terms give a minimal restricted decomposition, because
the existing tensor-rank lower bound is12. Minimal pair-column
independence, as proved in the flag-frame packet, forces both opposite
A and C factors outside S to annihilate x. Hence C's x support lies
in S. Its weight is at least four. Weight four would be tight and
force its active slots disjoint from the A-active five, but S has
only six slots, so that is impossible. Thus C has weight five or six.

Write P_s=B_s for s∈S. All P_s lie in the four-dimensional ann(W).
The five columns P_s for s∈G have rank four because the A contraction
at x has rank four. The relation from contracting both opposite
positions at x is

`Σ_(s∈G∩support_C(x)) P_s = 0`.

If C has weight six, or has the same five-slot support G, this says
Σ_G P_s=0: the five columns form the all-ones-kernel projective frame
already classified in the flag packet. The extra P column on S\G is
still free in ann(W). The actual semisimple stabilizer and that extra
column must be included in a complete finite cover.

If C has weight five with a different support, the intersection has
four slots H. Their P columns sum to zero, and have rank exactly
three: rank at most three follows from the relation, while adjoining
the single G\H column gives rank four and therefore rank(H)≥3.
Both exceptional columns on S\H lie outside span(P_H), since each
five-slot active contraction must have rank four. This gives a finite
four-column projective frame in a three-dimensional subspace, together
with two outside columns. The latter can coincide. No claim is made
that these frames have yet all been queried or formally covered.

The restricted12-term tensor and these six complementary columns
provide a possible C12-plus-six residual encoder. It is a separate
query from the existing flag C13-plus-five encoder and needs its own
complete semantics, controls and formal coverage.

## The13-live branch

If B-live=13, its zero-on-W set is precisely G. The restricted
thirteen-term algorithm has only a12 lower bound, so its pair columns
need not be independent. A already annihilates x on those13 slots by
the definition of G; C is allowed to have additional x-active slots
there. Therefore the all-ones-kernel and common-x-support conclusions
of the flag packet are not justified in this branch.

The active five P columns still have rank four in ann(W), and the
near-slice matrix equations parameterize their opposite columns by
the unique one-dimensional kernel of P. Its nonzero relation may
have weight two, three, four or five if the columns are nonzero.
Only weight five gives the projective all-ones frames. Restricting
the13-live branch to those thirty flag frames would lose legitimate
unexcluded semisimple cases.

## Current implication

The reviewed rank-four pair cuts, mixed-centralizer cuts and proposed
plane65 point-weight-eight floors have not yet eliminated these two
semisimple weight-five branches. Accordingly they do not establish a
universal minimum-distance-six factor code, and the918 distance-six
catalogue remains conditional. The tight rank-four case has a separate
complete140-frame finite cover; the flag weight-five case has a
complete30-frame cover. Matching Lean verification of those new
coverage reductions remains pending, as does any global rank19 claim.
