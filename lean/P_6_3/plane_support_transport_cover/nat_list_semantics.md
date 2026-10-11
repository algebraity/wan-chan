# NatListInclusion semantic correspondence

Status: byte-identical promotion of a complete scratch-kernel-checked generic
helper, with only propext, Classical.choice and Quot.sound. Public independent
rechecking and every concrete tensor-specific finite premise are recorded in
[nat_list_verification.json](nat_list_verification.json). No packet approval or exact rank result follows yet.

[NatListInclusion.lean](NatListInclusion.lean) formalizes the following implication.

The arbitrary-dimension row-product equation `source * P.transpose = W * target` is checked in natural residues and converted to equality of actual F3 matrices. Entrywise equality then gives `P.mulVec (source a) = combine target (W a)`. This exact source-image containment, the actual ProductTransport equations, output left inverse, numerical bound dominance and a universal source support bound imply the target support bound for every ordinary length14 formula with independent factors. The module checks no finite cover record, representative or tensor coefficient.

The analytic proof is [proof.md](../../../proofs/P_6_3/plane_support_transport_cover/proof.md).
All original public data and previously approved sources remain unchanged.
