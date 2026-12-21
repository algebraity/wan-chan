# Strict ordinary radical-live bounds

`Strict.lean` proves the generic binary theorem: for a symmetric tensor,
`W` contained in the contraction radical at `x`, `x` in `W`, restricted
rank at least `rho`, and tight first weight `d`, the condition
`r < rho+2d` forces both opposite live counts to at least `rho+1`.
The restricted decomposition uses the existing kernel-proved absorption
lemma to eliminate any nonzero pair relation. No minimality of the original
decomposition, nonzero-factor premise, or distinctness is assumed.

`Active.lean` proves the stronger active-weight version: if
`r < rho+weight_A(x)`, both opposite live counts exceed `rho`.
If a radical restriction had only `rho` live terms, contracting its first
factor at `x` would give a pair relation. Absorption forces every live term
to be first-family inactive, leaving at most `r-rho` active slots.

`Main.lean` applies these results to the actual trace tensor. Tight flag4
gives opposite live14 for every ordinary length at most nineteen. Every
flag weight at least six gives BOTH opposite live14 at length at most
eighteen, including the weight-seven case. At length eighteen a tight
flag4 also makes every inactive slot live in both opposite restrictions.
The generic strict argument additionally gives rank4 tight opposite
live13 from the inherited centralizer twelve bound.

`Geometry`, `Records` and `Basis` kernel-check the exact four-vector radical
bases of all 21 sorted flag records from the analytic data and prove their
evaluation equivalence to the actual subspace live counts. These support
the positive inactive13/live14 and tight4 slot guards in
[`flag_live14_capacity18`](../flag_live14_capacity18/README.md).

Generic mathematical theorems use only the three standard axioms. Actual
flag theorems add only the existing `E12_t12` certificate; rank4 tight
live13 uses the existing `E12` and `H1` certificates. There are no new
native premises or `sorry`. `verification.json` records compilation and
source hashes. This formalizes
[`proofs/sl3_F_2/minimal_restriction_live18`](../../../proofs/sl3_F_2/minimal_restriction_live18/README.md)
within the existing binary tensor framework; it establishes necessary
conditions and does not settle ordinary rank18 versus rank19.
