# Select factor columns from actual Hankel quotient columns

**Verification: applied and checked. No terminal rank conclusion.**

The actual 25-by-13 Hankel quotient matrix has rank at most five. Its
factorization can be chosen with each of the five factor columns equal to
an actual quotient column, selected in nondecreasing tail-index order.
Repeated selections provide padding at lower rank; rank zero is included.
This restricts arbitrary choices of factor basis while retaining every
underlying ordinary formula covered by the preceding packets.

- Main search started UTC: 2026-10-11T13:19:53.153060Z.
- Packet published UTC: 2026-10-11T14:42:27.633100Z.
- Added UTC: 2026-10-11T14:42:46.233211Z.
- All twenty original processes' acknowledgments observed UTC:
  2026-10-11T14:43:56.411280Z; learning was retained.
- Search stopped: not stopped; no SAT or UNSAT result.
- Addition: 65 variables, 3,957 clauses and 11,219 literal occurrences.
- Complete epoch-eight instance: 21,268 variables and 286,259 clauses.
- Ordered complete CNF SHA-256:
  `3415532bc7aa209e2f72b8ab654f851b06f3088788b6447cefee24102ef5ed4a`.

The [analytic construction](../../../proofs/P_6_2/hankel_column_basis_selection/proof.md)
chooses a basis from actual columns, pads it, and gives all selector clauses.
The [complete Lean theorem](../../../lean/P_6_2/hankel_column_basis_selection/Complete.lean)
proves ordinary full-polynomial equivalence with the entire augmented
instance. The [semantics](../../../lean/P_6_2/hankel_column_basis_selection/semantics.md)
explain exactly what is retained: every pre-Hankel primary and auxiliary,
including all six earlier packets, and each old first quotient XOR state.
The factor bits and their dependent auxiliary values can be reselected.
Preservation of every arbitrary old factor assignment is not required.

[Independent compilation](hankel_column_selection_formal_verification.json)
freshly checks the three new modules with 80 authenticated dependencies;
all theorem axioms are standard. The [literal audit](../../../lean/P_6_2/hankel_column_basis_selection/emitter_audit.json)
binds every selector, original factor bit, first quotient XOR and clause.
The [independent review](../../../proofs/P_6_2/hankel_column_basis_selection/agent4_review.md)
also checks every one-hot pattern and the actual-index padding scopes.
The [formal binding addendum](../../../proofs/P_6_2/hankel_column_basis_selection/agent4_formal_binding.md)
authenticates both complete 83-module closures and the native correspondence.

[Injection metadata](hankel_column_selection_injection.json) retains exact
artifact commitments. [Epoch-eight reconstruction](epoch8_reconstruction.json)
reproduces every original clause in order. The [live result](result.md)
records subsequent evidence. Derived proof bytes remain in RAM; a terminal
refutation additionally requires independent replay before release.
