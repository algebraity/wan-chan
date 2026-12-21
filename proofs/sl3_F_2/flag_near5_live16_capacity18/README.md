# Positive FLAG five-to-sixteen search packet

For an actual ordinary eighteen-slot decomposition, any family of weight
five at a physical FLAG input has at least sixteen factors live on that
input's radical. The complete mathematical proof is in
[the strictness and parity argument](../flag_near5_commuting_strict_live16_18/README.md).
The actual all-FLAG theorem is
`Sl3Rank.Sl3.FlagStrict.five_own_live_sixteen`; tensor symmetry supplies
the three modes. Root freshly replayed its actual-decomposition interface
with the exact four inherited axioms and no new native premise.

The [emitter](../../../code/sl3_F_2/flag_near5_live16_capacity18.py)
adds one positive three-literal guard for every FLAG input and mode:

`inactive_at_x >= 14 OR active_at_x >= 6 OR own_radical_live >= 16`.

There are eighteen raw factor columns per mode. At weight five the first
two alternatives cannot hold, so the last gives the theorem's conclusion.
At any other weight, the intended counter extension supplies a bypass.
Every threshold literal is used positively. The inherited one-direction
counters imply their asserted lower bounds; their converses are needed
only to construct an intended extension, which the full Lean bridge must
prove.

Each factor is live on the radical exactly when at least one of its four
basis evaluations is nonzero. The emitter computes this OR with three
AND gates on negated literals, using De Morgan's law. All basis vectors
come from the pinned all-twenty-one-FLAG geometry. The circuit uses raw
variables 1 through 432 and fresh variables above the admitted prefix;
there are no free line witnesses or references to unrelated prefix
auxiliaries.

Allocation is mode-major, then FLAG-major. For each pair it computes the
eighteen point evaluations, active threshold counter through six, inactive
counter through fourteen, eighteen four-basis projections and ORs, and
finally the radical-live counter through sixteen. All sixty-three guards
are appended after the circuit clauses.

Starting at variable 1,106,752, the prepared packet ends at 1,143,112 and
adds 36,360 variables and 85,527 clauses: 85,464 circuit clauses and
sixty-three guards. Twelve explicit complete intended extensions cover
all three modes, bypass weights four and six, a triggered weight-five
radical-live-sixteen control, and a five-live negative intended extension.
The controls do not claim full tensor witnesses or CNF unsatisfiability.

The emitter SHA256 is
`eb90c0c451a9616d96cdd86db88caa4a1d58e80da0380e3d5a62183387fc6cc4`.
The prepared packet SHA256 is
`bd730420adf7b1ed232aebfebd669ba2b5e9828cb13aa6a381955d9b55a3cb6a`.
Its JSON lives in `.work/sl3_F_2/flag_near5_live16_packet18.json`.
The [independent encoder review](INDEPENDENT_REVIEW.md),
[exact full-CNF Lean bridge](../../../lean/sl3_F_2/flag_near5_live16_capacity18/README.md)
and [root full audit and admission](../../../results/sl3_F_2/flag_near5_live16_capacity18/REPORT.md)
now pass. Stage seventeen was admitted at 14:26:26.818362 UTC on
15 October 2026 and appended by both original searches. Historical
preparation fields in the frozen packet remain unchanged. The
global certified rank interval remains eighteen to nineteen.
