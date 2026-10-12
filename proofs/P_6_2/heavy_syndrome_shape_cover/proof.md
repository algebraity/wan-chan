# Exhaustive finite transports for all possible heavy syndrome shapes

This is a witness-based version of the heavy-shape step in the [syndrome normalization](../thirteen_syndrome_normalization/proof.md). It removes the need to formalize abstract relation-space classifications. Every use still requires checked literal coverage, actual inverse identities and transport meanings. It is not an independent tensor-rank bound.

The [generic code lemmas](../thirteen_syndrome_normalization/code_lemmas.md) prove that every heavy syndrome point is nonzero, all are distinct, and the heavy set is sum-free: the sum of two distinct heavy points cannot be occupied. They also prove that with no triple there are at most five heavy points, all doubled; with a triple there are at most four heavy points, with exactly one distinguished triple point and all remaining points doubled.

## Exact finite domains

Let `U` be the thirty-one nonzero actual five-bit syndrome vectors. For each `k=0,...,5`, the unmarked domain is all `k`-element subsets `H` of `U`. Its cardinality is `binomial(31,k)`. For each `k=1,...,4`, the marked domain is all pairs `(H,p)` where `H` is such a `k`-element subset and `p` belongs to `H`. Its cardinality is

\[
k\binom{31}{k},
\]

because every eligible set has exactly `k` possible distinguished members.

The unmarked counts sum to 206,368; the marked counts sum to 140,306. The ten exact frame counts are:

| Domain | Heavy-set size | Records |
| --- | --- | --- |
| Unmarked | 0 | 1 |
| Unmarked | 1 | 31 |
| Unmarked | 2 | 465 |
| Unmarked | 3 | 4,495 |
| Unmarked | 4 | 31,465 |
| Unmarked | 5 | 169,911 |
| Marked | 1 | 31 |
| Marked | 2 | 930 |
| Marked | 3 | 13,485 |
| Marked | 4 | 125,860 |

Represent `H` by its actual thirty-two-bit point-membership word, excluding bit zero. The unmarked key is that word. The marked key is `(word << 5) OR p`. Both representations are injective on their stated domains.

For each frame, check that every record belongs to its exact finite domain, that keys are strictly increasing, and that the array length equals the displayed actual binomial value. The resulting injection from array indices into the finite domain has equal cardinalities, so it is a bijection. Thus every possible heavy set, and every possible distinguished member, is covered. This is the same cardinality principle as the [raw singleton coverage theorem](../output_graph_raw_syndrome_cover_verification/proof.md); no enumeration algorithm is trusted.

## Two possible witness conclusions

Each record gives either an occupied-sum violation or an actual invertible transport.

A violation supplies distinct actual points `x,y` in `H` whose sum `x+y` is also in `H`. These are three occupied heavy points. The already proved heavy-sum exclusion contradicts this configuration. The witness is checked through actual five-bit field addition, represented by XOR.

A transport supplies a family index, five basis-image columns for a binary linear map `M:F_2^5 -> F_2^5`, and five columns for an inverse map `N`. Each column is an actual five-bit field vector. Check both compositions on every one of the five actual coordinate basis vectors:

\[
NM(e_i)=e_i,\qquad MN(e_i)=e_i\qquad(i=0,...,4).
\]

Linearity and spanning of those basis vectors give `NM=MN=id`. Consequently both maps are invertible. This needs no native matrix-rank or inversion premise.

The transport must carry the record's exact heavy set to the selected family's exact literal heavy set. For an unmarked record, the target is an unmarked family with the same number of doubled points. For a marked record, it is a triple family with the same heavy-set cardinality and must additionally satisfy `M(p)=1`. These checks preserve all heavy multiplicities: doubled points map to doubled points, and the distinguished triple maps to the literal triple.

The literal targets are exactly:

| Family | Triple point | Doubled points |
| --- | --- | --- |
| Projective | none | none |
| Double 1 | none | 1 |
| Double 2 | none | 1,2 |
| Double 3 | none | 1,2,4 |
| Double 4 independent | none | 1,2,4,8 |
| Double 4 circuit | none | 1,2,4,7 |
| Double 5 independent | none | 1,2,4,8,16 |
| Double 5 circuit 5 | none | 1,2,4,8,15 |
| Double 5 circuit 4 | none | 1,2,4,7,8 |
| Triple 0 | 1 | none |
| Triple 1 | 1 | 2 |
| Triple 2 | 1 | 2,4 |
| Triple 3 independent | 1 | 2,4,8 |
| Triple 3 circuit | 1 | 2,4,7 |

There is no need to assert that an exporter chose a canonical matrix, or that these are exact linear-equivalence classes. The actual invertible map and exact point-set equality are the required conclusions.

## Full shape consequence

Take the heavy set of a hypothesized original thirteen-coordinate code. Its generic bounds place it in one unmarked or marked finite domain. Checked exhaustive coverage supplies its exact record. An occupied-sum violation is impossible by the generic code theorem. Therefore its record supplies an actual invertible map to one of the fourteen literal shapes, with the distinguished triple retained where applicable.

Compose the syndrome map with this invertible map. Its kernel is unchanged, all syndrome columns remain nonzero, and they still span the five-dimensional space. The heavy multiplicities now have the literal shape. That shape spans precisely its first `r` unit directions, for the stated heavy rank `r`.

Extend those `r` independent unit directions to a basis using occupied syndrome points. The occupied points span the full space. Every heavy point already lies in the initial unit span, so each added outside point is a singleton. The inverse basis map fixes the initial `r` units and hence every heavy point, and sends the selected singleton extensions to the remaining unit directions. This supplies the required occupied complement-unit singleton points used by the raw-choice cover.

The extension is a generic basis-extension argument after the finite shape transport; it does not reintroduce a heavy relation-space classification. All occupied-sum and triangle restrictions survive both invertible syndrome coordinate changes and common permutations of the thirteen positions.

The exporter may find inverses or select bases by native field calculations. Correctness instead comes from all exact finite domains being covered, each actual occupied-sum witness being true, and every saved transport passing its two inverse identities and literal point-set/multiplicity checks. Only these checked conclusions are used in the complete graph obstruction.
