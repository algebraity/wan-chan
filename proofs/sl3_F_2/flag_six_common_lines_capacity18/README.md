# Independent audit of the guarded weight-six common-line packet

The prepared [emitter](../../../code/sl3_F_2/flag_six_common_lines_capacity18.py) independently passed on 2026-10-14. It implements the already reviewed [FLAG slack-line theorem](../flag_slack_lines18/README.md) at eighteen slots: when a selected family has weight six at a FLAG input, each opposite family on the selected active slots projects to multiples of an arbitrary nonzero radical covector, each support contains at least two slots, and their intersection has even size.

The source SHA256 is `0eb0800a723adb581bd2d5de234ee551ab02fb66a86de143ba1e6ba0ebc53c7d`. The reviewed prepared packet is `.work/sl3_F_2/flag_six_common_lines_packet18.json`, SHA256 `89193e090ee613b226e1b964a942b436016c27128d7a1c2c9ecd0e03e59b59a4`. Its status remains `PREPARED_NOT_ADMITTED`; this audit makes no production or global-rank claim.

## Complete raw coordinates and existential choices

Raw factor bits are `24*t+8*mode+i+1`, for eighteen slots, three modes and eight coordinates. The independent replay reconstructs the actual twenty-one nonzero square-zero inputs from 3x3 matrices, all their rank-four contractions and their complete radical sets. The four displayed basis vectors of each radical have rank four and span that exact radical. Point and radical evaluations are full XOR equivalences on the unchanged raw coordinates.

Each of the 63 selected-mode/input pairs receives its own two arbitrary four-bit line vectors and two eighteen-bit marker lists. There are 504 free line bits and 2,268 free marker bits, all fresh. The two opposite lines may be different or equal. They are not normalized to a chosen nonzero mask. All 15 nonzero masks remain possible in each family. No full factor extension, factor nonzero premise or global minimum-weight assumption is introduced.

Under the exact-six trigger and at an active slot, each four-bit projection v is constrained coordinatewise to satisfy `v_j=marker AND line_j`. The three clauses are the complete equivalence, not just one implication. A nonzero-line guard then makes the marker precisely the nonzero-projection indicator on active slots. At inactive slots these projection clauses are bypassed; the marker can remain arbitrary. An exact AND with the selected active bit forms the support, so inactive markers cannot affect support counts or parity.

The two support-at-least-two guards and the even XOR of their intersection encode exactly the stated necessary support conditions. No unique-kernel or full-column-rank premise is additionally emitted. Those are part of the theorem's proof, not an independent restriction of the factor variables here.

## Positive one-direction counters and trigger soundness

These counters are deliberately one-directional. A prefix threshold variable z only implies the corresponding at-least predicate. In an interior step the clauses are

`z implies (previous_j OR input)` and `z implies (previous_j OR previous_(j-1))`.

Their conjunction is `z implies previous_j OR (input AND previous_(j-1))`. Induction therefore proves that a true threshold implies the actual count. Assigning every prefix threshold its actual truth value satisfies every defining clause and supplies an intended extension for every input list.

The trigger bypass is the positive disjunction `inactive>=13 OR weight>=7`. At exact weight six neither threshold can be true in any satisfying extension, so all relevant guards apply. At every other weight, at least one predicate is true; assigning intended thresholds makes the bypass true. In particular this packet imposes no weight-seven common-line condition. Using the intended counters also extends all support guards whenever the theorem's support bound holds.

Every application of a counter variable is positive. The independent replay checks that its only negative occurrences are its own defining clauses. It also checks all nineteen possible selected weights. This matters because arbitrary negated guards on one-direction counters would not support the same argument. Parity is an exact XOR output, so its negative final literal correctly enforces even intersection.

For any genuine full decomposition, the reviewed theorem gives the two actual nonzero lines and supports at every exact-six trigger. Assign those values, set arbitrary lines/markers to zero at nontriggers, and give all gates/counters their intended values. This satisfies the whole packet simultaneously. Conversely, at exact six any satisfying packet extension yields precisely the necessary lines, supports and parity. Thus no actual factor assignment is lost by the existential circuit construction.

## Exact packet and replay

The packet starts after variable 1,051,528 and ends at 1,085,998: 34,470 fresh variables and 104,679 clauses. The 27,531 guards split as 126 nonzero-line guards, 27,216 guarded projection clauses, 126 support guards and 63 parity guards. There are 56,106 preliminary evaluation/counter clauses and 77,148 total circuit clauses before the guard suffix.

[independent_audit.py](independent_audit.py), SHA256 `b2a4c44b074dc782313f4b6c62e983cdb1d7b8ae9735fc58faabbcebb8324b7d`, reconstructs every clause, variable identifier and record without calling the emitter's circuit helpers. It then compares the entire ordered packet with the frozen emitter output. Every new variable is either a unique declared free choice or a unique gate/counter output. Clauses mention only the 432 original factor bits and this fresh range; no earlier auxiliary variable is used accidentally.

The replay checks 94 local truth assignments, 1,344 actual contraction cells, all 252 counter definitions and their external polarity, and the exact guard counts. It independently constructs the three synthetic intended extensions with point-one weights `(6,6,6)`, `(6,7,8)` and `(5,7,8)`. They contain respectively 24, eight and zero exact-six events across all FLAG inputs and modes; all 314,037 clauses across the three controls pass. These are circuit controls, not actual bracket algorithms. A deliberately odd support-intersection control fails its parity guard.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_six_common_lines_capacity18/independent_audit.py`. Replay passed in 1.433 seconds; [independent_audit.json](independent_audit.json) records the result. No solver or proof-history write is performed. The source and prepared packet were not modified. Lean builder/semantic composition and parent admission remain separate, and the certified global interval stays 18–19.
