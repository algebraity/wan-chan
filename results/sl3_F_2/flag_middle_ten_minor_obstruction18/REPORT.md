# Two middle-ten classes excluded by static polynomial certificates

Representatives 3 and 27 of the reviewed middle-ten first-code cover are
excluded by explicit binary polynomial identities. The [full proof](../../../proofs/sl3_F_2/flag_middle_ten_minor_obstruction18/README.md)
retains every allowed full factor extension, covers every tight/near
orientation, and certifies the complete affine preimage of each matrix
relaxation. Successive XORs of product minors give affine consequences,
then the constant one. Boolean square reductions are explicit, so no
extension-field consequence is claimed.

Representative 3 needs one orientation and three minor rounds.
Representative 27 has all sixty-four orientations covered: fifty literal
capacity failures, four exact linear separators and ten minor
contradictions. This closes a class whose earlier bounded query timed out;
that query's recorded timeout remains unchanged. Actual symmetries transport
the two proofs to twelve of the sixty-four first lists.

The [independent review](../../../proofs/sl3_F_2/flag_middle_ten_minor_obstruction18/INDEPENDENT_REVIEW.md)
and [root replay](parent_audit.json) passed. Root replay ran from
2026-10-14T22:45:31.204947+00:00 to 2026-10-14T22:45:33.428649+00:00 (2.223672 seconds).
The independent checker used a different monomial-set representation and
checked 1,690 full domain sets, 23 complete affine systems and all 219
minor XOR identities. No solver or proof history was used. Reproduce with
the [parent auditor](../../../code/sl3_F_2/verify_flag_ten_minor_parent.py).

Every exclusion still needs the appropriate Lean certificate and actual
cover composition. No production cut or complete middle-ten obstruction
is asserted. See the [current campaign](../campaign_20261014/STATUS.md) for
subsequent class exclusions and the remaining local/global work. The
certified tensor-rank interval stays **18–19**.
