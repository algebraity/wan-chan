# Actual two-eights implication at length at most eighteen

`Main.lean` proves `Rec.plane65_two_eights_le18` for the actual trace tensor,
all eight regular common radical planes, and every distinct pair of their
three points. If the first factor family is thirteen-live and those two
point weights are eight, both opposite families are fourteen-live and all
their point weights are at least nine. Color permutations give all three
modes. Ordinary zero and repeated factors are included; padding extends the
eighteen-slot argument to every length at most eighteen.

This formalizes the argument in
[`proofs/sl3_F_2/regular_two_eights18/README.md`](../../../proofs/sl3_F_2/regular_two_eights18/README.md).
`Blocks` and `Defect` derive the actual rank-one colors and radical-defect
inequalities. `Witness` and `SharedDefect` establish both shared-point
weight-ten floors. `Parity` proves even joint counts in the five-slot
blocks. `Histogram`, `Normalize`, `JointCounts`, `Guards` and `ActualLines`
translate these facts to `Arithmetic.Conditions`; its proved Presburger
conclusion gives the opposite fourteen-live profiles. `Pairs` transports
all three choices of distinct directions, and `Padding` preserves all
counts under added zero summands.

The generic theorems use only `propext`, `Classical.choice`, and `Quot.sound`.
The actual theorems add exactly the existing seventy pencil certificates,
the same basis used by the admitted plane13 bounds. There is no new native
premise or `sorry`. `verification.json` records the compiled theorem and
source hashes. The separate `two_eights_capacity18` directory supplies the
fresh CNF model; production admission requires its exact whole-prefix audit.
This implication does not settle whether the ordinary tensor rank is 18 or 19.
