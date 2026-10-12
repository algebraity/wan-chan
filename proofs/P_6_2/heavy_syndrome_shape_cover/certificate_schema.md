# Heavy-shape finite witness schema

The [proof](proof.md) requires an exact finite cover for unmarked heavy sets of size at most five and marked heavy sets of size at most four. The binary certificate records every such set, with either a true occupied-sum violation or a two-sided invertible transport to a literal family. Native verification is reproducible evidence; the corresponding bounded-field and coverage theorems remain formal obligations.

The file starts with the ASCII line `TanukiHeavyShapeCover1`, including its newline, then a one-byte frame count ten. All other integers are unsigned little-endian. The first six frames are unmarked sizes zero through five; the next four are marked sizes one through four.

Each frame begins with a one-byte marked flag, one-byte heavy-set size and four-byte record count. The count must equal `binomial(31,k)` in an unmarked frame or `k*binomial(31,k)` in a marked frame.

Each record begins with a four-byte heavy-set membership word. A marked record then has a one-byte distinguished member. A one-byte witness kind follows:

* Kind zero has two one-byte actual points. They must be distinct members of the heavy set and their actual XOR sum must also be a member. This contradicts the proved heavy occupied-sum exclusion.
* Kind one has a one-byte family index, five one-byte forward-map basis-image columns and five one-byte inverse columns. Each column is an actual five-bit field vector. Both compositions must fix all five actual coordinate basis vectors. The forward map must carry the exact heavy point set to the literal indexed family's set, with matching heavy multiplicities; in a marked record it must send the distinguished triple point to `1`.

There is no footer or trailing data. Unmarked words are strictly increasing. Marked keys `(word<<5)|mark` are strictly increasing. Every word has exactly the frame's number of nonzero syndrome points, excludes point zero, and every marked point belongs to its set.

The family targets and their triple/double multiplicities are reconstructed from the unchanged authenticated classification. The canonical map orientation is from the actual source syndrome space to the literal target shape.

The complete certificate has 346,674 records: 206,368 unmarked and 140,306 marked. They contain 269,019 actual invertible transport witnesses and 77,655 occupied-sum violations. Exact array cardinality, domain membership and strict ordering prove coverage, rather than these totals alone.

An optional literal verification export uses natural fields for the membership word, marked point, kind, violation points and target-family index, with explicit five-column forward/inverse arrays. Unused witness fields may have empty/default values. Its finite checks must guard the witness type, bind every actual column and point, and compare chunk concatenation exactly to the binary records. Verification blocks should remain small; no giant flat-array lookup is a mathematical requirement.
