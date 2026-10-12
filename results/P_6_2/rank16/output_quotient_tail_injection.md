# Complete quotient-output support addition

**Verification: applied and checked. No terminal rank conclusion.**

Every nonzero word in the eight-dimensional quotient of output covectors by
the three evaluation covectors has an explicit minor certificate for each
of its eight lifts. The minimum certified ranks force tail support at least
two for 6 words, three for 20, four for 81, five for 147, and six for 1.
These necessary inequalities hold for ordinary formulas with independent
input factors, including padded formulas of length below sixteen.

- Production search started UTC: 2026-10-11T13:19:53.153060Z.
- Packet published UTC: 2026-10-11T14:05:41.889211Z.
- Packet added UTC: 2026-10-11T14:05:55.606827Z.
- All twenty original processes' acknowledgments observed UTC:
  2026-10-11T14:13:48.870682Z; their learning was retained.
- Search stop: not stopped; no SAT or UNSAT result.
- Added variables: 3,211; added clauses: 144,040.
- Complete epoch-six instance: 17,763 variables and 270,277 clauses.
- Ordered complete CNF SHA-256:
  `dc99053e6014775b2626012b7b1ccb48cc414b473b576997d7b12e0fa069a0ca`.

The [analytic proof](../../../proofs/P_6_2/output_quotient_tail_support/proof.md)
and [finite certificate](../../../proofs/P_6_2/output_quotient_tail_support/certificate.json)
give actual Hankel contractions, degree-coordinate indices, and inverse
entries for all 2,040 selected minors. The [complete Lean theorem](../../../lean/P_6_2/output_quotient_tail_support/Complete.lean)
combines those checked minors with the normalized exact polynomial formula
and every previously applied packet. The [semantics](../../../lean/P_6_2/output_quotient_tail_support/semantics.md)
explain the actual covector lifts and subtraction of prefix terms.

[Independent compilation](output_quotient_tail_formal_verification.json)
freshly checked all 42 support modules and the standalone projection,
authenticating 33 earlier dependencies. The theorem uses only Lean's
standard logical axioms. [Literal mapping](../../../lean/P_6_2/output_quotient_tail_support/emitter_audit.json)
checks all auxiliary indices and every ordered clause. Independent
[emitter review](../../../proofs/P_6_2/output_quotient_tail_support/agent4_emitter_review.json)
and [formal binding review](../../../proofs/P_6_2/output_quotient_tail_support/agent4_formal_binding.json)
cross-check the standalone and complete encodings and certificate indices.

The [injection record](output_quotient_tail_injection.json) retains hashes of
all approved artifacts. [Epoch-six reconstruction](epoch6_reconstruction.json)
regenerates every original in order from authenticated code and artifacts.
[Live result](result.md) records subsequent search evidence. Derived proof
bytes stay in RAM; any terminal refutation requires independent replay.
