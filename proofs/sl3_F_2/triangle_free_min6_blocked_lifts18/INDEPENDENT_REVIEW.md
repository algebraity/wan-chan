# Independent review of the two blocked lift-completeness CNFs

The frozen encoder passes independent source, normalization, flag and control
review. Its source SHA256 is
`6c70276d03c6e64fb67ee2d52ac923952984dddb1cc0fa831231aa01b7908fd1`;
the input SHA256 is
`b354ae84c27d68ccb2840d0f9a530a9eb1af5e9b747c00a58bbb4194a3a222ff`.
The two blocked formulas have1122 variables/9867 clauses and1144/10081.
They describe normalized binary codes, not actual tensor decompositions.

The inherited reduction to the two [12,7,4] residual types was independently
checked earlier. Adding the chosen weight-six word to each lifted row fixes
one of its six support-coordinate forms to zero. Original projectivity makes
the remaining five forms nonzero and distinct; permutation sorts them. The
two explicit residual generator matrices have nonzero distinct columns, which
also cannot coincide with a support column because their chosen-word bit is
zero. These35 bits therefore retain every relevant normalized code. No
physical GL8 restriction or generic whole-term lex order is introduced.

The shared comparator scans the reversed seven-bit rows, hence orders forms
by numerical value. Its full AND/XOR gate truth tables and the separate
non-equality clause make the adjacent relation strictly increasing. The
independent audit checks all16384 input pairs for this comparator.

For residual message x, the two lift weights are w_R(x)+j and w_R(x)+6-j,
with j the count of the five evaluated forms. Both residual generators are
even and have minimum four. At weight four, minimum six is exactly j in
{2,3,4}; at weight at least six it is automatic. The source forbids exactly
the539 invalid weight-four patterns across the two formulas. It adds no
unproved low-word count or additional physical premise.

The254 weight-six flags are checked symbolically against their residual
messages. Every flag has the complete32-row equality truth table, so it may
be used negatively. At residual weight four the two flags are j=2 and j=4;
at residual weight six only the unshifted flag j=0 is possible. The chosen
word is true and the zero word false. Every other known-impossible flag is
false. The3147 emitted six-triple clauses are exactly the complete planes
whose three flags are not known false. The seven-bit parity disjunction is
exactly oddness of the full code, since the residual rows and chosen word
are even. Oddness and projectivity are inherited necessary facts for this
classification branch, not deductions from the blocked list.

Every stored ordered lift gives a distinct35-bit assignment. All336 appended
blocking clauses are checked literally: each is false exactly on its own
raw assignment. Hence any new normalized odd, minimum-six, triangle-free
lift outside the list extends to the blocked CNF with its exact intended
gates. Conversely each blocked-CNF model decodes to such an omitted lift.
An independently verified UNSAT proof, together with formal circuit and
normalization semantics, can replace the large enumeration completeness
leaf. This review does not assert that those solver negatives already exist.

[independent_audit.py](independent_audit.py) reuses the frozen builder with
separate gate traces and model evaluation; it calls neither the encoder's
model helper nor its verifier. Both blocked hashes and both fixed positive
control hashes match. All336 listed assignments pass every unblocked clause
and fail only their own blocking clause, with6646080 clause checks and86016
direct flag-weight checks. This audits the new formulas without rerunning the
completed lift-cover enumeration. It passes in2.62 seconds and writes
[independent_audit.json](independent_audit.json).

The specification is ready for Agent1's RAM proof runs and Agent3's requested
semantic bridge. No solver was run by this audit and no global tensor rank
claim follows; the ordinary interval remains18–19.
