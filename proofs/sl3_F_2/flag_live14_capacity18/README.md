# Admitted flag radical-live guards

This packet was admitted at 2026-10-14T14:29:34.999490+00:00 after complete Boolean
semantics and an independent full-formula audit passed. The certified
ordinary rank remains 18–19. See the
[admission report](../../../results/sl3_F_2/flag_live14_capacity18/REPORT.md).

The [reviewed analytic proof](../minimal_restriction_live18/README.md) gives
two consequences for an ordinary 18-term decomposition. For any of the
21 flag directions x, write W for its four-dimensional contraction radical.
Its restricted tensor rank is at least 13.

If a family A has weight at least 6 at x, both opposite families are at least
14-live on W. Indeed, if B had exactly 13 live terms, the restricted
decomposition would be minimal and its pair products would be independent.
The zero contraction T(x,W,V) then forces A to be inactive at x on those
13 slots, giving 13 + weight_A(x) <= 18, a contradiction. The same argument
applies to C. This implication allows zero and repeated factors.

If A has weight exactly 4, tightness of the rank-four slice forces both
opposite restrictions to vanish on A's four active slots. The strict
restricted-rank argument forces each opposite family to be at least
14-live. Exactly 14 slots remain, so every remaining slot is live in both
opposite restrictions.

For each mode and flag, the emitter evaluates A(x) and the four listed
radical basis rows in each slot. It folds the four restriction evaluations
with three OR gates. It then constructs positive thresholds for active
weight 5, inactive weight 13, and radical-live count 14, in that order.
The final guards are:

`inactive_A(x) >= 13 OR live_B(W) >= 14`

`weight_A(x) >= 5 OR A_t(x) != 0 OR B_t|W != 0`.

The first clause expresses weight_A(x) <= 5 or the stronger opposite floor.
For the second, the known weight floor 4 makes failure of its first
alternative the tight case. A live slot satisfies its second alternative;
an inactive slot must satisfy the third. All threshold outputs occur
positively. This is compatible with the inherited one-direction counters.

The exact order is mode 0..2, then the 21 sorted flag records in
[data.json](../minimal_restriction_live18/data.json). For each of 18 slots,
the x evaluation precedes the four basis evaluations and the three OR gates.
The three counters follow after all slot gates. After all 63 circuits,
all 126 high-weight guards are appended, followed by all 2,268 tight-slot
guards. Guard order is mode, flag, opposite mode; slot order is increasing
inside each tight guard block. No old auxiliary variable is reused.

The [emitter](../../../code/sl3_F_2/flag_live14_capacity18.py) starts at
552,517 and adds 34,785 variables and 84,708 clauses, including 82,314 circuit
clauses. The admitted full formula has 587,302 variables and 1,750,702
clauses. The prepared packet SHA256 is
`b911b5ae3e98dd49ed42d9ea8f413f69ab6a8af5084a63a7f2edc8a1c6e1eeb2`.

The [preparation audit](../../../.work/sl3_F_2/flag_live14_preparation.json)
pins the frozen sources. The actual D19 circuit control passed all 88,596
clauses with 37,800 variables in 0.153 seconds, from 2026-10-14
14:08:38.270571 to 14:08:38.432574 UTC. All 18-specific guards were omitted
from that control. It checks circuit satisfiability on the known witness
and does not establish the universal mathematical implication.

The complete model uses exactly the same 124 inherited axioms as the lower-18
theorem. Its emitted full formula SHA256 is
`24b67d81b03226a32e58d94f48aabd9b9b36ad6c16861fdc772579162f955338`. Both live searches absorbed epoch 7 without restart.
