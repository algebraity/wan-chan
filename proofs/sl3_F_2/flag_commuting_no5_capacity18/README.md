# Cached-counter guards for commuting FLAG five triggers

The [actual double-ten proof](../flag_near5_double_ten_residual18/README.md)
and [Lean formalization](../../../lean/sl3_F_2/flag_near5_double_ten_residual18/README.md)
exclude five-weight triggers at two distinct commuting physical FLAG
inputs, even when different factor modes trigger at the two locations.
Each trigger has two five modes; these mode sets intersect, reducing
the statement to the proved same-family double-ten contradiction.

The new [emitter](../../../code/sl3_F_2/flag_commuting_no5_capacity18.py)
uses the existing stage-seventeen point counters. For each of the
forty-two unordered commuting FLAG pairs and each of nine ordered
mode pairs, it adds

`inactive_x>=14 OR active_x>=6 OR inactive_y>=14 OR active_y>=6`.

At eighteen slots this is the positive-counter form of excluding
simultaneous weight five. The 378 guards introduce no new variables.
They use each cached stage-seventeen row's first two guard outputs,
which represent point weight at most four and at least six. The
radical-live counter is never used for either point condition.

Allocation, the radical bases and the entire stage-seventeen emitter
are pinned. All new clause literals are positive inherited counter
variables in `1106753..1143112`. The full model proof must carry the
same sorted actual decomposition and the same counter interpretation
through the prefix and this suffix; arbitrary existence of a satisfying
prefix assignment would not suffice.

Six intended controls cover all three modes. Each passes all 85,527
stage-seventeen clauses. A single five trigger satisfies the suffix;
two commuting five triggers at FLAG inputs one and two fail exactly
one suffix guard. These are circuit controls and do not assert full
tensor witnesses or CNF unsatisfiability.

Emitter SHA256:
`6f0ea4c3bbe7a5363f9e4c4c418e818cc7f1e8b9dcb9c4b86511f23b4566dcde`.
Packet SHA256:
`2e2058756a27fd482a120ce7c0b5fc69e22c17639594af3d211ef2e9b86dbe3d`.
The packet is `.work/sl3_F_2/flag_commuting_no5_packet18.json`.
Independent encoder review passes. The complete-CNF model bridge,
root byte/axiom audit and admission are pending. The global certified
rank interval remains eighteen to nineteen.

Stage18 was admitted after full Lean and root whole-byte/127-axiom audit. The original drivers failed before append; fresh13/14 passed the stage18 live audit. See the [current deployment report](../../../results/sl3_F_2/flag_commuting_no5_capacity18/REPORT.md) for the failure, fix and exact scope. Earlier preparation-pending wording is historical.
