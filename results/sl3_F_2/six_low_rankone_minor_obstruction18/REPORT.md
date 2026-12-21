# Twelve conditional rank-one minor obstructions

All twelve listed selected-code configurations are excluded by independently
reviewed algebraic certificates. The certified ordinary tensor rank remains
**18–19**. A complete cover of all six-exception configurations and Lean
composition are still pending.

The [proof](../../../proofs/sl3_F_2/six_low_rankone_minor_obstruction18/README.md)
fixes one of the two canonical binary arrays of eighteen first factors and
six omitted weight-six inputs. Every other weight-six input is required to
have contraction rank six. The omitted inputs need no rank assumption.
Nine cases directly contradict a retained rank-six contraction. Three
cases reduce to sixteen binary tensors, each having a nonzero contraction
of rank at most two, against the actual minimum-four floor.

The method retains ordinary quadratic squares. XORs of rank-one minors
give squares of linear forms; their vanishing forces the linear forms to
vanish over a field. The nine direct cases therefore hold over any field
of characteristic two for these fixed binary factors. A separately reviewed
[common-radical supplement](../three_image_common_radicals18/REPORT.md)
now extends the other three cases using their complete parameter spaces.
Thus all twelve fixed arrangements are excluded over characteristic-two
fields. This does not extend the code classification or establish a lower
bound over the algebraic closure.

The [independent review](../../../proofs/sl3_F_2/six_low_rankone_minor_obstruction18/INDEPENDENT_REVIEW.md)
checks exact case coverage, complete free-coordinate formulas, 12,654 raw
minors, 214 square identities and every required radical entry. Root's
[fresh replay](parent_audit.json) ran from 19:53:51.589722 to
19:53:54.544149 UTC on 14 October 2026, taking 2.954430 seconds.
The [reproducer](../../../code/sl3_F_2/verify_minor_obstructions_parent.py)
checks the frozen data, verifier and independent-audit hashes before and
after replay. No solver ran; CDCL variable and clause counts do not apply.
No constraint from this package has entered production.
