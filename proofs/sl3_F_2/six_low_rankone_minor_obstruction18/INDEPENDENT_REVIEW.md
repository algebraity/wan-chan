# Independent review of twelve retained-tight minor obstructions

**PASS, 14 October 2026.** The independent reconstruction in
`independent_audit.py` passed in 2.766140 seconds. It imports only owned
elementary tensor-array helpers, not the analytic verifier, generator,
polynomial routines, or Gaussian elimination. It writes only its own
`independent_audit.json`. Frozen analytic files were unchanged.

The reviewed data SHA-256 is
`f0f620852f51b771d4b9fbf15be8006a2ca0b7727f1ef86506a81ce25b36d931`;
the reviewed analytic verifier SHA-256 is
`ff49a959e833250bca9e58c0d9413309543a98cc476d7cc8bda8586240c9063f`.
The independent audit source SHA-256 is
`60f96b0b9485a6c1e6343089dc167512a48438b22c8a4c705c82d0da7f817da0`.
Full dependency hashes and all twelve case reports are in the audit JSON.

## Necessary domain and parameter hypotheses

The tight-slice implication is sound over a field. At a retained input the
six active rank-one terms give `M=B C^T` of rank six. Both six-column maps
are injective. Alternation gives `M y=0`, and injectivity of `B` gives
`C^T y=0`. The transposed contraction gives the same conclusion for `B`.
Thus both opposite slot factors annihilate every retained active input.
This proof requires neither nonzero factors as a separate premise nor
independence of factors in omitted slices. Its rank-six premise already
supplies the relevant active independence. Zero and repeated global
factors are allowed.

The audit independently rebuilt all 216 domain spaces from the actual
fixed code columns and retained active inputs. For every listed domain
basis its complete binary span equals the required annihilator. This
also supplies the annihilator basis over any characteristic-two field:
the binary row equations have unit-pivot elimination and unchanged rank.
Every scalar factor product in the domain is covered by the full ordered
`D_t tensor D_t` coefficient matrix, whose 2-by-2 minors necessarily vanish.

All twelve `(code,E)` pairs are distinct and equal the README's displayed
case set. Each `E` has exactly six distinct weight-six inputs. **No
contraction-rank premise on these omitted inputs is used.** The only
retained premise is rank six at every other selected weight-six input.

## Complete linear coverage and genuine square identities

All 1,088 necessary tensor equations were reconstructed from elementary
512-entry arrays. The two swap constraints are interleaved in coordinate
order; the final 64 entries are the first-two-input diagonal constraints.
Every stored source and reduced RREF row was replayed as its explicit XOR
of source rows. Pivot columns form an identity matrix, and each displayed
kernel vector has one in its own free coordinate and zero at the other
free coordinates. Every such vector satisfies every original equation.
These two checks prove the solution formula is complete; no inferred
nullspace dimension or exhaustive parameter enumeration is required.
Across the package, 2,692 RREF XOR certificates and 1,111 canonical free
vectors passed.

The independent polynomial expansion reconstructed all 12,654 ordinary
homogeneous minors, retaining distinct square and mixed monomial
positions. Every one of the 214 selected XORs cancels all mixed monomials
and leaves exactly its stated nonzero binary square coefficient mask.
All source hint lists have distinct indices within their bounds. No
Boolean replacement of a square by a variable occurs. A resulting
identity `sum l_i lambda_i^2=0` is
`(sum l_i lambda_i)^2=0`; Frobenius injectivity in a field gives the stated
linear consequence. Composition of the canonical free-coordinate
formulas is homogeneous, including both rounds in the first Code19 case.

These deductions hold over every characteristic-two field with the same
fixed binary first factors. They do not supply an extension-field code
classification.

## Contradictions and field scope

For each of the nine direct cases, the audit checked that the chosen
contraction input is retained. The radical basis is independent and has
dimension three or four. The 264 target entry certificates were
reconstructed in the parameters before the last reduction. Their
`(matrix row, radical vector)` pairs equal the **complete set**
`{0,...,7} times radical_basis`, with no duplicates or missing entries.
Every entry is the asserted XOR of the necessary linear square rows.
Hence these contractions have rank at most five or four, contrary to
their rank-six premise. These nine case obstructions hold over all
characteristic-two fields for these fixed binary factors. They do not
require a global rank-four floor.

For the other three cases, every final parameter generator has checked,
bounded coordinates in the displayed independent tensor image basis.
Every binary tensor in that span is listed once, including zero: eight,
four, and four tensors. All 16 leaves use a nonzero contraction input and
at least **six** independent annihilated radical vectors, giving rank at
most two and contradicting the stipulated nonzero-input minimum four.
The analytic verifier checks the weaker threshold five, but the frozen
data satisfy the README's stronger threshold six; the independent audit
checks six explicitly. These complete finite image leaves are asserted
over `F2` only.

## Limits

This independently validates all twelve conditional branch obstructions.
It does not validate a complete cover of every six-exception branch,
raise the global low-direction floor to seven, exclude rank eighteen
globally, or establish exact rank nineteen. Lean composition remains
pending. The certified global interval remains 18–19. No solver was run
and no outside-source constraint was admitted.
