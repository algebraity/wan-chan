# Admitted positive two-eights guard packet

This packet was admitted at2026-10-14 13:59:21.513119 UTC after its complete
actual-tensor Lean model, exact full-formula comparison and independent parent
audit passed. The ordinary tensor-rank interval remains18–19. See the
[admission report](../../../results/sl3_F_2/two_eights_capacity18/REPORT.md).

The [mathematical implication](../regular_two_eights18/README.md) states:
in any at-most18-term actual decomposition, if a factor family is exactly
13-live on a special radical plane and has weight8 at two distinct points,
both opposite families are exactly14-live there and every opposite point
has weight at least9. The already admitted plane theorem provides live≥13
and point weight≥8 in all modes.

Consequently each actual decomposition satisfies these positive guards:

`live_A>=14 OR weight_A(x)>=9 OR weight_A(y)>=9 OR live_B>=14`

`live_A>=14 OR weight_A(x)>=9 OR weight_A(y)>=9 OR weight_B(z)>=9`.

If the first three alternatives fail, the admitted lower capacities force
the premise live13 and weights8,8; the new implication gives the last
alternative. The argument permits zero and repeated factors. For a canonical
actual assignment all positive thresholds receive their intended count values.
There is no use of a negative one-direction counter.

The [fresh emitter](../../../code/sl3_F_2/two_eights_capacity18.py) starts at
535693 and uses only raw variables1..432 and new auxiliaries. It allocates
16824 variables and39840 clauses, ending at552517. Combined with the five
previous admitted stages the formula has1665994 clauses.

Exact emission order is mode0..2, then the eight sorted physical point tuples.
For each plane, eighteen x/y evaluations and z XORs are interleaved term by
term. The full x,y,z threshold9 counters follow in that order; eighteen live
OR gates and the threshold14 counter follow. After all24 circuits, the emitter
appends all144 live14 guards, then all432 point9 guards. Guard order is
first-mode, plane, point pair01/02/12, opposite mode in increasing order, and
opposite point0/1/2 for the point guards. All guard literals are positive.

The frozen packet is `.work/sl3_F_2/two_eights_packet18.json`, SHA256
`afbe370193645c6238e4598a3897890a2ef7691acdd3d56cbfde22dadcb31dfc`.
Its [preparation audit](../../../.work/sl3_F_2/two_eights_preparation.json)
pins the sources and records a genuine D19 circuit control:18480 variables,
43008 clauses, all clauses checked in0.103 seconds at2026-10-14
13:21:09.357745–13:21:09.502163 UTC. This tests the circuit on that witness;
the proposed universal theorem has at-most18 scope.

The [complete formalization](../../../lean/sl3_F_2/two_eights_capacity18/README.md)
constructs a model for every actual18-term decomposition. The independent
parent audit checked exactly the same124 inherited axioms as the lower18
theorem and compared all emitted DIMACS bytes with the Python formula.
The full formula SHA256 is
`1b78686d1e69e6eecfb7a18fd1a56b3db6e773a20ebb5fb7dc6c6b9f478c5c73`.
Both active unrestricted solvers accepted epoch6 with their original process
identities and learned clauses retained.
