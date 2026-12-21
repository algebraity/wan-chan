# Literal support-certificate semantics

The [certificate](certificate.json) is addressed entirely by natural
indices. Every map has seven literal columns for each of P,Q,H and
their three inverses. A column's bit i is its coefficient at actual
monomial \(x^i\). Thus applying a map is the XOR of selected columns;
actual multiplication is the binary polynomial product cut off above
degree six. No wrapped addition or symmetric-factor convention is used.

Each node has an actual independent basis, dimension, integer support
bound and one of four rules. A child record consists of a nonzero
coordinate covector, an earlier node index and a map index.
That map's P sends the earlier node's space onto the actual parent
coordinate kernel. Its ordinary tensor identity pulls any exact original
formula back to an exact formula on the representative. All needed
kernel labels are explicitly present in their numeric order.

For averaging nodes, the child labels are all integers from one through
\(2^k-1\). For injectivity nodes they are exactly those labels whose
binary dot with coordinatePoint is one. The latter point is nonzero
in the parent basis. These scope equalities are the finite cover
conditions that make the universal induction valid.

For plane nodes, d and e are the two distinct valuations of the three
nonzero input points; their actual multiset is d,d,e. The reduced
dimension is \(7-d\) and the difference rank is \(7-e\).
Square-zero nodes additionally provide the reduced unit and its inverse,
the resulting nilpotent element, and inverse minor columns. The minor
has rows e−d through n−1 and columns zero through t−1. The read-only
verifier reconstructs it from actual quotient multiplication.

The existing generic pencil theorem takes slices I,I+N. When a plane
reduction has slices I,N, replace its two first-input basis points
a,b by a,a+b. The corresponding coefficient pair becomes
\((\alpha(a),\alpha(a)+\alpha(b))\). This pair is zero exactly when
the original pair \((\alpha(a),\alpha(b))\) is zero, so its active
term count is unchanged. This supplies the exact theorem interface
without any further pencil-rank premise.

A Nat-only literal export may assign method tags 0=point-average,
1=square-zero, 2=hyperplane-average, 3=injectivity. Arrays retain
their complete original order, including every child label/address.
Unused fields can be default zero or empty only under their guarded
rule tag. Reduced dimension and difference rank may be computed
from d and e instead of stored redundantly. Finite acceptance must
still establish all required bounds, sizes, independence, matrix
identities, exact kernel equality and child coverage before the
generic induction can use a record. Total getters outside the
bounded 441-map and 200-node scopes do not supply accepted records.

The [native verifier](verify.py) authenticates the finite data and
checks all these actual identities, without importing a discoverer,
rank routine, source proof tree or outside rank bound. The logical
lower-bound conclusion additionally requires the universal support
rules, generic square-zero theorem and ordinary coefficient-to-quotient
correspondence in the [complete proof](proof.md). No search constraint
or exact-rank conclusion is supplied by the literal data alone.
