# Independent review of the corrected compact orientation query

The frozen corrected encoder passes independent review. Its source SHA256 is
`61e0856e46a5cb27a0b983ccb454ebbb87ffb930b4bab3d1825c6cf534e0ac3a`;
the frozen input SHA256 is
`f88eb6feffb4b0da4da905204dcf55dd479600afab18c4466f53a53bdcda8870`.
The formula is a conditional placement relaxation for one selected family.
It contains no opposite families and no tensor coefficient equations.

[independent_audit.py](independent_audit.py) reuses the frozen builder with a
separate gate tracer and independently evaluates all controls. It does not
call the encoder's `intended_model` or `verify`. It rebuilds all36 actual CNF
hashes and all30 positive-control hashes, checks980522 control clauses,
323850 physical pencil incidences and1470 radical live counts. The replay
passes in7.42 seconds and records [independent_audit.json](independent_audit.json).

The first128 raw variables are exactly the unrestricted row-major M and N
matrices. All2304 inverse cells across the36 formulas are checked as exact
GF2 polynomials `sum_k M_ik*N_kj`, with the diagonal/off-diagonal unit signs
checked separately. A square right inverse over F2 is an inverse, so these
equations cover every GL8 placement without additional normalization.

All107406 forbidden placements are checked symbolically. Each eight-literal
clause is precisely `Ny != x`, with negative literals at the one bits of x.
The forbidden sets are exactly the rank-four/special points for canonical
weight-six inputs and the special points for canonical weight-seven inputs.
All576 anchor bits are exactly `Mx0=s` and `Ns=x0`. The complete twelve-anchor
transport proof was independently checked in `triangle_free_code_point_cover18`;
the compact query adds no further symmetry quotient.

Corrected stage1 enforces only the inherited own-plane live floor thirteen.
The selected codes have minimum six and no weight-nine word. Stage0 makes all
special point weights at least eight, so the sole special profile below
thirteen-live is8,8,8. Each weight-eight forward-membership flag is exact on
the listed code inputs, and each plane gets the clause forbidding three true
flags. The audit checks all576 such flags and192 plane clauses across stages.
Flags appear negatively, so extra true values can only impose additional
constraints; assigning each its intended membership value extends every
allowed placement. The admissible own profile8,8,10 is retained. The
cross-family two-eights theorem is not used to impose a same-family live14
bound.

Stage2 remains separately pending formal composition. All42336 expressions
`q_t dot M w_j` are checked symbolically, and each four-input OR is checked
by its De Morgan gate structure. All588 final units refer to threshold14 of
the eighteen corresponding live literals. The independently reviewed
`selected_rank4_radical_live18` theorem supplies their conditional necessity;
the shared positive-threshold helper supplies counter semantics. No converse
threshold use or opposite-family premise is introduced.

Every control uses a genuine invertible physical placement, not a synthetic
tensor. The actual eighteen selected covectors are reconstructed as
`a_t=M^T q_t`; direct evaluations verify every10795 intrinsic pencil floor,
all special point floors, and all49 selected radical floors. The two known
seed placements and their ten anchored transports satisfy even the stronger
special live14 condition, but that stronger observation is not used for
universal coverage. These controls demonstrate feasible code placements;
they are not ordinary tensor decompositions.

Stage0 and corrected stage1 are ready for Agent1's bounded RAM queries within
the stated conditional scope. Stage2 awaits the selected-radical formal bridge.
Any negative still needs formula semantics and anchor coverage before use.
No global rank result follows from this audit, and the tensor interval remains
eighteen to nineteen.
