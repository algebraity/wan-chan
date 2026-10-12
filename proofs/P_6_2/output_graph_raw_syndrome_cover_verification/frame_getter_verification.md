# Literal frame and coordinate-map getters

The fourteen raw-choice frames and their ordered coordinate maps are unchanged.
An additive getter can give each frame its own literal record definition and
each coordinate map its own five-column literal array. A balanced natural-index
dispatcher selects these constants. Invalid frame indices return the default
frame; invalid map indices return the empty array, as in the original total
getters.

Before a fast checker uses these getters, the formal bindings must establish
that the fast frame equals the original frame and that each fast coordinate-map
value equals the corresponding original array getter. For a valid frame this
can be proved by bounded literal acceptance, then exact balanced dispatch. For
an out-of-range frame both values are the same defaults. Within a frame, the
map dispatcher selects the exact saved array for every index below its saved
map count; after that count it returns the original empty-array fallback. These
bindings include the same map order and exact count, so a row's map-index bound
continues to select the same actual transformation.

Substitution of these equalities into the original row predicate yields the
same Boolean acceptance proposition. Scalar frame fields, heavy multiplicities,
required and excluded points, cardinalities, map columns and all violation
witnesses retain their original meanings. The finite exhaustive-domain theorem
therefore receives the same predicate after the substitution. Native literal
authentication corroborates the exact exported data but cannot replace these
formal getter equalities or the actual row-predicate acceptance.
