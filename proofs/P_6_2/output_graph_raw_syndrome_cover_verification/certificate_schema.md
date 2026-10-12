# Exact raw-choice coverage schema

The [coverage proof](proof.md) establishes completeness from checked fixed-domain membership, strict ordering and exact binomial cardinality. The certificate supplies explicit conclusion witnesses for each raw choice. Native verification supports reproduction; formal use must prove the same finite meanings and coverage consequence.

The binary file starts with the ASCII line `TanukiRawSyndromeCover1`, including its newline, followed by one byte giving the fourteen-family count. Integers below are unsigned little-endian.

Each family begins with its one-byte index, a four-byte raw-record count and a one-byte coordinate-map count. Next come five bytes for each map's five actual basis-image columns. Each map must be an invertible coordinate permutation preserving that family's heavy multiplicities. Its image on an actual syndrome point is the XOR of its selected basis-image columns.

Each raw record starts with its four-byte singleton membership word and a one-byte witness tag. Words are strictly increasing within the family and belong to the family's full fixed-unit/exclusion/cardinality domain. The witness payload is:

* Tag zero: a one-byte map index and two-byte normalized-vertex index. The actual map must carry the raw singleton word exactly to that indexed word in the unchanged same-family classification.
* Tag one: a one-byte occupied syndrome point distinct from the distinguished triple. Its sum with the triple must also be occupied. This witness contradicts the stronger triple exclusion.
* Tag two: seventeen two-byte thirteen-position indicator words. They must be distinct, have exactly three bits, and each have zero syndrome for the literal thirteen columns reconstructed from the raw singleton set and family multiplicities. They contradict the triangle bound sixteen.

There is no footer or trailing data. The fourteen family shapes, normalized target arrays and singleton masses come from the authenticated unchanged classification. The required units and unavailable points are reconstructed from those shapes, rather than supplied as unchecked conditions.

The exact raw-choice binomial parameters are:

| Family | Available optional points `n` | Optional points chosen `k` |
| --- | --- | --- |
| Projective | 26 | 8 |
| Double 1 | 26 | 7 |
| Double 2 | 25 | 6 |
| Double 3 | 23 | 5 |
| Double 4 independent | 20 | 4 |
| Double 4 circuit | 22 | 3 |
| Double 5 independent | 16 | 3 |
| Double 5 circuit 5 | 15 | 2 |
| Double 5 circuit 4 | 18 | 2 |
| Triple 0 | 26 | 6 |
| Triple 1 | 25 | 5 |
| Triple 2 | 23 | 4 |
| Triple 3 independent | 20 | 3 |
| Triple 3 circuit | 22 | 2 |

The 2,731,613 records contain 2,486,508 transport witnesses, 243,901 triple-exclusion witnesses and 1,204 seventeen-triangle witnesses. Counts describe this saved certificate; exact coverage follows from membership, strict order and actual binomial equality, not from the totals alone.

The verifier reconstructs the fixed domains and source target lists, checks all five-column maps, all ordered words and every witness payload. It imports no census generator, matrix-rank routine, solver or outside code bound. Temporary compiled files belong in the repository's ignored `.work` directory. The raw certificate does not replace the separately checked direct transports, representative kernel bindings, color-minor meanings, six-map normalization or failed-tree covers.
