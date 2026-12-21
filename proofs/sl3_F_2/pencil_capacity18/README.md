# Shared-counter encoding of all certified pencil inequalities

This packet uses the existing pencil inequality for every decomposition of
the actual trace tensor, in all three raw factor modes:

```text
wt(x) + wt(y) + wt(x+y) >= 2 R(tau restricted to span(x,y)).
```

The mathematical theorem and the 70 orbit certificates already appear in
[PencilWeights.lean](../../../lean/Sl3Rank/PencilWeights.lean). The
[expanded data](data.json) lists all 10,795 planes and witnesses indexed into
the exact existing Lean orbit and automorphism tables. Generation verifies
the orders of all 70 representatives and all 336 automorphisms. Each witness
has the form `orbit_index * 336 + automorphism_index`, for the existing
`rlow_le` theorem. Source hashes are recorded in the data.

Let d(z) be the elementary contraction matrix rank, which is 4 or 6. These
values come directly from the actual tensor. No length-17 flag weight floor
is used. For a plane with lower bound R set
`k = 2R - d(x) - d(y) - d(x+y)`. For each nonnegative triple j with sum k-1,
append the clause

```text
[wt(x) >= d(x)+j_x+1] OR
[wt(y) >= d(y)+j_y+1] OR
[wt(x+y) >= d(x+y)+j_xy+1].
```

If all three intended thresholds were false, their weights would sum to at
most `sum d + sum j = 2R-1`, contradicting the verified pencil inequality.
When k<=0 no clause is needed. This argument is valid at any decomposition
length. It also allows zero and repeated factors.

The [Python emitter](../../../code/sl3_F_2/pencil_capacity18.py) starts after
the current approved rank-18 formula at variable 231,829. For each mode, it
iterates over directions 1–255 in order. It evaluates the 18 raw covectors by
the inherited XOR builder, then builds one sequential counter exposing its
whole final row. The counter clauses match `Sat.counterRows` exactly. The
existing `counterRows_spec` proves all final threshold values simultaneously.
Direction limits are 8 on 49 directions and 10 on 206 directions. After all
direction tables for that mode, planes are processed in sorted point order;
triples j are ordered by j_x then j_y. Input variables are preserved.

The packet adds 142,008 variables and 539,946 clauses, including 186,648
pencil clauses. The admitted total, including the54 minimal-factor clauses,
is373,837 variables and1,226,659 clauses.
Its prepared JSON SHA-256 is
`a1d8137abbb3d9aecce27d2a1654272174c2896146960a4e96ea403db96fc538`.
The complete tensor-to-CNF theorem, unconditional semantic audit and exact
byte comparison passed in Lean. The packet was **admitted** at2026-10-13
21:26:08.186227 UTC; the [parent admission report](../../../results/sl3_F_2/pencil_capacity18/REPORT.md)
records its complete state and documented certificate trust basis.

Both known decompositions pass positive controls on every encoded clause:
D19 uses 152,127 variables / 563,577 clauses and passes in 0.710 seconds;
D20 uses 161,814 variables / 586,776 clauses and passes in 0.712 seconds.
These controls fix every raw factor bit, converting output factors through
the verified Gram map. They test the original pencil bounds at their valid
lengths; they do not assert that the special rank-18 plane improvement holds
at length 19 or 20.

Reproduce the preparation and controls with:

```sh
python3 code/sl3_F_2/pencil_capacity18.py --write-data
python3 code/sl3_F_2/pencil_capacity18.py --out .work/sl3_F_2/pencil_packet18.json
python3 code/sl3_F_2/pencil_capacity18.py --positive-controls
```

No new global tensor-rank claim is made.
