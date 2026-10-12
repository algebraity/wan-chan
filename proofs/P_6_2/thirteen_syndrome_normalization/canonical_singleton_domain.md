# Canonical syndrome families enter the raw singleton domain

Work with the original thirteen syndrome columns, after the checked invertible
heavy-shape transport and occupied singleton basis extension. No coordinate is
deleted. Write `O` for the occupied syndrome points, `H` for their heavy subset
and `S = O \ H`. For a syndrome point `p`, let `mu(p)` be the number of actual
column positions carrying that point.

The position fibers of different syndrome points are disjoint, and their union
over `O` is all thirteen positions: each position belongs to the fiber of its
own column, and to no other fiber. Counting this disjoint union gives

\[
13=\sum_{p\in O}\mu(p).
\]

For `p in S`, occupancy implies `mu(p)>0`, and absence from the heavy subset
implies `mu(p)<2`. Therefore `mu(p)=1`. Split the occupied sum into the disjoint
subsets `H` and `S` to obtain

\[
13=\sum_{p\in H}\mu(p)+|S|,
\qquad |S|=13-\sum_{p\in H}\mu(p).
\]

This proof uses actual position fibers. It does not count compressed output
rows or require them to be distinct or nonzero.

In an unmarked family there is no triple class. Every heavy multiplicity is at
least two, at most three, and not three, so it is exactly two. In a marked
family the unique triple point has canonical value one. Its multiplicity is
three, while every other heavy multiplicity is two by uniqueness of that
triple. Thus the heavy multiplicities are exactly the selected frame's literal
`heavyMass` values. Their sum and the preceding equation give the frame's
literal `singletonCount`.

Let `s` be the image of `S` under the actual five-bit syndrome encoding. That
encoding is injective, so `|s|=|S|`. Apply the raw exhaustive-domain theorem
directly to this finite set of points; there is no need to manufacture a new
thirty-two-bit word for it. That theorem supplies an already checked raw record
whose `pointSet(singletonWord)` equals `s`.

The fourteen finite frame identities needed for this application are:

1. `heavyRank` is the canonical heavy rank, and the positive `heavyMass` support
   is exactly the heavy point set. Each positive value is the multiplicity
   described above; the marked point, when present, is one.
2. `requiredWord` consists exactly of the coordinate units with indices from
   `heavyRank` through four. The occupied-basis extension makes each of these
   actual points a singleton, hence `pointSet(requiredWord)` is contained in
   `s`.
3. `excludedWord` consists exactly of all heavy points and the sums of pairs of
   distinct heavy points. It does **not** include zero merely by definition.
   These are the literal saved frame masks.
4. `availableWord` consists exactly of points outside the union of zero,
   required points and excluded points. In particular required and available
   sets are disjoint. Zero is excluded at this step even in the empty-heavy
   family.
5. `singletonCount = 13 - sum(heavyMass)`, and also
   `singletonCount = card(required) + optionalCount`. The literal available
   cardinality and `expectedLength` agree with
   `choose(card(available), optionalCount)`.

Each identity is a finite statement about fourteen frames and thirty-two
actual points. It can be checked directly from the literal values. Generic
cardinality or transformation theorems do not need to rediscover a canonical
orbit to use these facts.

No singleton point is zero, since every occupied column is nonzero. A singleton
cannot be a heavy point. It cannot be the sum of two distinct heavy points:
the checked heavy-sum theorem says that such a sum is unoccupied. Consequently
`s` avoids zero and every excluded point. Removing the required points from
`s` therefore leaves a subset of the literal available set. Its cardinality is
the frame singleton count, as proved by the fiber sum. Together with the
required-subset inclusion and the finite count identity, the generic
`choice_domain_member` theorem places `s` in exactly the raw frame's domain.

The stronger marked triple-sum exclusions are applied by the raw records'
separate true-violation witnesses. They need not be included in the static
available mask. Likewise a seventeen-triangle witness is a separate impossibility
branch. The static domain can be a conservative superset, since every record
is checked and every rejected branch has its own proved contradiction.

The exhaustive raw frame now supplies a matching record. A transport record
preserves this actual singleton point set and the canonical heavy multiplicities;
a triple or triangle record contradicts the respective checked generic code
lemma. This completes the canonical-family to raw-domain implication once the
finite frame identities and exhaustive record acceptances are supplied.
