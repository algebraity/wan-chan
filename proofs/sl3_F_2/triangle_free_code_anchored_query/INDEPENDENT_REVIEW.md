# Independent review of all twelve anchored queries

All twelve actual cases and all twelve synthetic controls passed the
independent source, hash, anchor and full-clause audit. The base encoder
is unchanged from its prior independent audit. The complete physical/code
point cover has also been independently checked in its separate proof
directory. Formal coverage and actual solver outcomes remain pending.

Source SHA256:
`cd8eaf20362adc87361d4cb1d2c3ffbe3c5a492099a3e91b8eca11c5f0571886`.
Input SHA256:
`3426b8e64f368def830ee5a650117a4d8b9c48c278ad1d9a02c51f49f796620b`.
Base source SHA256:
`f9367e65ac093af22845db9f54641bfc103382631578e487e3aad2e1f61faf70`.

## The added equations and existing evaluations

The wrapper adds eight linear units fixing Mx0=s. Their parity uses row j
of M and physical vector x0, with the correct sign for the j-th bit of s.
It adds eighteen units to the base encoder's existing first-family
evaluation gates at x0. The capture predicate checks the exact stable raw
row `24*t+1,...,24*t+8`; it cannot confuse an opposite-factor row or a fresh
M row. The temporary evaluation wrapper is restored after base creation.
Captured values are precisely a_t(x0).

The unit sign is q_t dot s, which follows from the audited coupling
`a_t=M^T q_t` and Mx0=s. Thus these eighteen units are redundant equations,
not a new slot normalization. Exactly six signs are positive because s
is a canonical weight-six input. The first-family tight slice is exposed
to the existing point/radical circuits without altering their convention.
All other matrix bits and opposite factors remain free. The wrapper does
not reinstate whole-term lex.

Caller packets are passed to the unchanged base builder. They are appended
before M allocation, as previously audited for actual tau. The existing
first-factor evaluation gates are captured before the packets are appended;
their meaning does not depend on suffix allocation. The inherited packet
proofs and variable provenance remain the parent's obligations. Both
temporary module patches require sequential builds or independent
processes, as in the intended parent workflow.

## Independent replay and controls

[independent_audit.py](independent_audit.py) rebuilt all twenty-four frozen
CNF hashes. It checked all312 actual and312 control anchor expressions as
Boolean polynomials. The first eight are the intended M-row evaluations;
the remaining eighteen are the intended stable raw first-factor
evaluations. Their polarities and six-active counts match every case.
The actual cases add exactly these26 units and the M-evaluation gates
to the previously audited base.

For each synthetic control the audit assigned all432 factor bits and64
M bits, then every gate and every sequential counter by its exact intended
value. The B=C construction makes mode-zero slices symmetric; selecting
the C side of each genuinely near slice satisfies the rank-image rules.
Every emitted clause passed. The twelve controls total7,490,230 clauses,
including all6,264 anchor/raw units. Their6,144 tensor coefficients were
recomputed from the displayed terms. Every decoded M is invertible and
sends its physical anchor to its specified code input. The actual
rank-four guards and admitted packets are explicitly omitted from these
synthetic controls.

Exact case hashes, dimensions and checks are saved in
[independent_audit.json](independent_audit.json). The full independent
audit took58.13 seconds and launched no solver. The parent's independent
RAM SAT-model/proof checks remain the solver-execution layer. Twelve
formally covered negatives would close the selected-family high-rank-four
branch, while leaving rank-four low-weight branches and unrestricted
rank eighteen unresolved.
