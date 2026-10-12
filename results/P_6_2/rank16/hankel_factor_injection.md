# Hankel quotient rank-five factorization addition

**Verification: applied and checked. No terminal rank conclusion.**

In a normalized ordinary sixteen-slot formula, let `C` be its eleven-by-thirteen
tail-output matrix. Its columns span the eight-dimensional kernel of the
three actual evaluation covectors. Let `D` be the twenty-five-by-thirteen
matrix whose entries subtract two input-pair products of the same degree.
The exact target equations give `D*Cᵀ=0`, hence `rank(D)≤5`. This proves a
factorization `D=B*Z` through five arbitrary coordinates, including every
rank below five. No independence or nonzero condition is imposed on `B` or `Z`.

- Main search started UTC: 2026-10-11T13:19:53.153060Z.
- Packet published UTC: 2026-10-11T14:23:51.262923Z.
- Added UTC: 2026-10-11T14:24:02.751076Z.
- All twenty original processes' acknowledgments observed UTC:
  2026-10-11T14:25:01.979646Z; learning was retained.
- Search stopped: not stopped; no SAT or UNSAT result.
- Addition: 3,440 variables, 12,025 clauses and 32,175 literal occurrences.
- Complete epoch-seven instance: 21,203 variables and 282,302 clauses.
- Ordered complete CNF SHA-256:
  `df02e7dcbc394a3a9214c95028c84e7fe53d6046b37264fc1a52085052bd8713`.

The [analytic proof](../../../proofs/P_6_2/hankel_rank_five_tail_factorization/proof.md)
defines the actual 25-row quotient and gives the rank and extension argument.
The [complete Lean theorem](../../../lean/P_6_2/hankel_rank_five_tail_factorization/Complete.lean)
retains all six earlier packets and proves equivalence with ordinary
full-polynomial formulas of length at most sixteen. The [semantics](../../../lean/P_6_2/hankel_rank_five_tail_factorization/semantics.md)
explain its explicit tail right inverse, exact kernel span, zero-padded
factorization, and reuse of unchanged original pair-product atoms.

[Independent compilation](hankel_factor_formal_verification.json) freshly
checks all five new modules with 75 authenticated dependencies. The theorem
uses only Lean's standard logical axioms. The [literal audit](../../../lean/P_6_2/hankel_rank_five_tail_factorization/emitter_audit.json)
checks the 190 factor bits, 1,625 new AND states, 1,625 new XOR states and
every ordered signed clause. The [independent emitter review](../../../proofs/P_6_2/hankel_rank_five_tail_factorization/agent4_emitter_review.md)
checks row and base coverage, all 576 original pair identifiers and the
entire addition at three fresh-variable offsets.

[Injection metadata](hankel_factor_injection.json) commits to all approved
artifacts. [Exact reconstruction](epoch7_reconstruction.json) reproduces
every ordered original from the unrestricted baseline through this packet.
The [live result](result.md) retains the current verification state. Derived
proof bytes remain in RAM; a terminal refutation also needs independent replay.
