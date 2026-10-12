# Dispatch of saved-weight graph exclusions

Let `getRepresentative(j)` be the complete actual representative getter.
For every natural index j below 2,431, the accepted getter theorem identifies
its full record with the literal at block address `(j / 16, j % 16)`.
Applying the ordered-weight projection to this record equality identifies
the two weight functions at every coefficient index below 256. It leaves
the coefficient labels unchanged.

Consequently, exclusion of every necessary linear graph for the literal
record's ordered-weight array implies exclusion for the ordered-weight array
of `getRepresentative(j)`. This uses equality substitution under the same
existential quantifier over linear maps from the eight-dimensional coefficient
space into the eleven-dimensional output space. It does not assert invariance
under an independent reparameterization of the coefficient space.

For group g, let lo=64g and hi=min(64(g+1),2431). Split the finite interval
lo≤j<hi into its individual natural indices using balanced integer comparisons.
Each leaf proves j=k by the interval bounds and substitutes that equality.
The corresponding `GroupedCase####.no_ordered_weight_graph` theorem excludes
all necessary linear graphs for precisely the literal representative at
`(k / 16, k % 16)`. The preceding getter equality transfers this exclusion
to the actual total getter. Thus the group excludes saved-weight graphs for
every index in its entire interval, including the last interval of 63 indices.

After all 38 groups have been accepted, split 0≤j<2431 into those disjoint
intervals. Their union is exactly the original representative census. This
supplies the universal `SavedGraphsExcluded` premise of the final concrete
certificate constructor. A bounded subset of accepted groups supplies only
its stated intervals.

The accepted representative checks separately identify saved weights with
the natural weights of the actual ordered generators. The final constructor
uses that equality to exclude true-weight graphs. Raw syndrome coverage,
direct transport, representative and address acceptance, and the generic
code-cover argument remain separate components of the ordinary-rank proof.
Neither a single group nor a saved-weight dispatcher alone proves an exact
tensor rank.
