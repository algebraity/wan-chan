# Certify all raw syndrome choices by cardinality and explicit witnesses

This is a finite coverage theorem for the exact fourteen-family domain in the [syndrome normalization](../thirteen_syndrome_normalization/proof.md). It avoids trusting a canonicalization algorithm or a native enumeration. Its application requires checked literal arrays and witnesses; it gives no tensor-rank result independently of the graph obstruction's other obligations.

Fix one family. Let `H` be its literal heavy-point set, `D` its doubled points and `p` its distinguished triple if present. Its singleton count is

\[
c=13-2|D|-3[p\text{ exists}].
\]

Let `Q` be the required complement-unit singleton set. Let `U` be the set of nonzero actual five-bit syndrome points, excluding every heavy point and every sum of two distinct heavy points. The normalized family construction gives `Q` contained in `U`. Write `C=U minus Q`, `n=|C|` and `k=c-|Q|`.

The raw singleton-choice domain is exactly

\[
\mathcal D=\{Q\cup A:A\subseteq C,\ |A|=k\}.
\]

Indeed a singleton set of size `c` containing `Q` and satisfying the fixed exclusions has unique remainder `A=S minus Q` in `C`, of size `k`. Conversely such a remainder gives the required singleton set. These two constructions are inverse bijections. Consequently

\[
|\mathcal D|=\binom nk.
\]

This is the usual exact cardinality of the `k`-element subsets of a finite `n`-element set. The required masks and all numbers `n,k` concern at most the thirty-one actual nonzero points. No heavy-shape or spanning condition is silently introduced into this raw domain. Its required units together with the fixed heavy span already supply the five unit directions.

## Coverage from a strictly ordered complete list

Represent a singleton set by its actual thirty-two-bit membership word, with bit zero absent. This representation is injective: equality of the words gives equality at every actual point, and hence equality of sets.

Suppose a checked array has length `binomial(n,k)`. Check every word belongs to `D`, and check the words are strictly increasing as natural integers. The corresponding map from array indices into `D` is injective. Its image is a subset of `D` with the same finite cardinality as `D`; therefore that image equals `D`. Every possible raw singleton choice occurs exactly once.

This argument does not require the list to equal the output of an executable combinations generator. It does not require testing all possible thirty-two-bit words, proving a ranking algorithm, or comparing every word to 120 canonical images. Exact length, checked domain membership and strict ordering suffice for exhaustive coverage.

For the fourteen literal families the raw counts are:

| Family | Raw choices |
| --- | --- |
| Projective | 1,562,275 |
| Double 1 | 657,800 |
| Double 2 | 177,100 |
| Double 3 | 33,649 |
| Double 4 independent | 4,845 |
| Double 4 circuit | 1,540 |
| Double 5 independent | 560 |
| Double 5 circuit 5 | 105 |
| Double 5 circuit 4 | 153 |
| Triple 0 | 230,230 |
| Triple 1 | 53,130 |
| Triple 2 | 8,855 |
| Triple 3 independent | 1,140 |
| Triple 3 circuit | 231 |
| Total | 2,731,613 |

The bounded finite family data must verify each count as its actual binomial value. These totals alone are not coverage certificates; the membership and strict-order checks are essential.

## Each raw record has one checked conclusion

Every row supplies one of three witness types.

A transport witness gives a literal normalized-vertex index in the same frozen family and five actual basis-image columns. Its map on a syndrome point is the XOR of the selected columns. The columns must define an invertible map; the witness must preserve the doubled-point set and distinguished triple, and carry the raw singleton set exactly to the indexed saved singleton set. Coordinate-permutation maps suffice, but proving a canonical minimum is unnecessary. This is an explicit valid syndrome transport into the saved domain.

A triple-exclusion witness applies only to a family with a distinguished triple point `p`. It supplies another nonzero occupied point `a!=p` for which `a+p` is also occupied. The occupied set is reconstructed from the raw singleton set and the literal heavy points. The stronger occupied-sum theorem in the normalization forbids this case.

A triangle-exclusion witness supplies seventeen distinct actual thirteen-bit indicator words. Each must have exactly three bits, and the sum of its three actual syndrome columns must be zero. Reconstruct those thirteen columns from the raw singleton set and the literal multiplicities, in a fixed sorted order. The seventeen words are distinct members of the set of zero-syndrome coordinate triples. Its cardinality is consequently at least seventeen, contradicting the proved bound sixteen.

The last witness requires no matrix-rank computation, exact triangle-count algorithm or weighted product-count formula. Each of seventeen actual three-position subsets is individually checked. The [generic code lemmas](../thirteen_syndrome_normalization/code_lemmas.md) establish the required triangle bound directly through an injection into a finite odd label slice.

Invertible syndrome maps and common permutations of the thirteen positions preserve zero-syndrome coordinate-triple counts. Thus these invalidity witnesses remain contradictions after the heavy basis normalization. They do not discard coloops, zero generator rows or repeated generator rows.

## Complete transport consequence

Take a singleton set satisfying every necessary family predicate. Exhaustive ordered-array coverage gives its exact raw record. Neither invalidity witness is possible, by the triple exclusion and triangle bound. Its row must therefore have a checked transport to a saved normalized vertex.

The separately checked direct transport for that vertex then carries it to an authenticated representative. Compose the two invertible syndrome maps. They preserve the heavy multiplicities, and carry the singleton points to the representative points. Matching equal multiplicities within each actual syndrome class gives a common permutation of the original thirteen coordinate positions. The representative's actual kernel generators and domain basis can then be used by the graph-code bridge.

This proves the needed complete finite transport coverage. It does not assert that either array lists exact linear-equivalence classes, nor that its coordinate-permutation witness is lexicographically minimal. Conservative additional saved cases are harmless if their bindings and failed graph certificates are also checked.

The exporter may discover these witnesses by enumeration, sorting and lookup in the original saved lists. None of those operations is a correctness premise. A verifier checks the array cardinalities, every word's domain membership, strict order and every witness conclusion. The frozen original classification, census and failed trees remain independent evidence and are not changed by this witness format.
