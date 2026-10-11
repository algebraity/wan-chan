# Full ordinary polynomial multiplication over F3

**Status: CHECKED, complete baseline approved.** The public modules have
successful unchanged-source kernel compilations recorded in
[verification.json](verification.json), using Lean4.34.1 and the recorded
mathlib revision. The printed theorem dependencies contain only `propext`,
`Classical.choice`, and `Quot.sound`. There are no admitted lemmas, new axioms,
or `native_decide` calls. The polynomial, functional, one-hot, gate, chain,
full-circuit and zero-padding interfaces prove exact equivalence between an
ordinary full-polynomial formula of length at most14 and a baseline circuit
model. The separately reviewed [emitter_audit.json](emitter_audit.json) connects
every emitted integer literal and variable to this proved circuit. This
approval asserts no SAT/UNSAT outcome or tensor-rank lower bound.

## The actual object

[Polynomial.lean](Polynomial.lean) uses the field `F3 := ZMod 3`.
`InputPoly := Polynomial.degreeLT F3 6` is the actual polynomial subspace of
polynomials with degree less than six, including zero. `OutputPoly` uses degree
less than eleven. These are subspaces of the ordinary polynomial ring, not
quotient rings. `actualProduct` multiplies their underlying polynomials.
`product_mem_output` proves that this product lies in the output subspace by
expanding the 36 monomial products and checking that every degree is at most ten.
The four additivity/scalar theorems establish bilinearity in the two independent
inputs.

The mathlib linear equivalences `inputCoordinates` and `outputCoordinates`
identify these actual polynomial subspaces with `Fin 6 → F3` and `Fin 11 → F3`.
Their inverse polynomials are precisely the monomial sums recorded by
`inputPolynomial_eq_sum` and `outputPolynomial_eq_sum`. The injectivity theorems
ensure that equality of output polynomials loses no coordinate information.
Thus the output retains degrees zero through ten; coefficients of degrees six
through ten are part of the desired answer.

## Coefficients and ordinary rank

The tensor entry is `if i.val + j.val = k.val then 1 else 0` for input indices
in `Fin 6` and output index in `Fin 11`. There are 396 entries, of which 36 equal
one. `polynomial_multiplication` and `fullProduct_polynomial` identify this
coordinate tensor with the actual polynomial-ring product just defined. The
index test is ordinary integer equality, with no cyclic reduction or truncation.

For any natural length `r`, `coefficientExact u v w` asserts all 396 equations
`sum_s u_s(i) * v_s(j) * w_s(k) = tensor(i,j,k)`. The two arrays `u` and `v`
are arbitrary, separately quantified input covectors. The output array `w`
contains arbitrary eleven-coordinate vectors. The definition permits zero and
repeated terms and never asserts that `u = v`.

`coefficient_sound` expands both input evaluations and rearranges the finite
sums to recover every product. Conversely, `coefficient_complete` evaluates a
universal product formula at the two monomial coordinate basis vectors.
`genuine_polynomial_iff` combines both directions with the injective polynomial
coordinates. This is exactly the ordinary bilinear decomposition criterion.
In particular, proving a formula by checking the 396 entries proves it on all
729 by 729 input pairs without relying on a separate exhaustive product test.

## Complete functional and scalar representation

[LinearForms.lean](LinearForms.lean) proves `functional_as_dot` for every actual
F3-linear input functional and `output_functional_as_dot` for every actual
F3-linear output functional. Each proof expands a vector in its coordinate
basis and applies the functional's linearity. Consequently arbitrary linear
forms are represented by the coefficient arrays used above, rather than a
selected subclass of forms.

`scalar_complete` and `scalar_unique` identify actual field elements with the
unique digits in `Fin 3`, through the ring equivalence `ZMod.finEquiv 3` and
the proved natural-cast identity. These lemmas justify a subsequent ternary
coordinate representation independently in every input and output coordinate.
They do not identify F3 addition with Boolean XOR: the latter would be incorrect.
The one-hot domain, arithmetic-gate, summation, numbering, and auxiliary-extension
boundaries of an actual CNF require their own reviewed formal interfaces.

The matching analytic explanation is [the proof](../../../proofs/P_6_3/encoding_semantics/proof.md).

## Complete one-hot arithmetic and rank14 circuit

**Baseline approval: CHECKED, including both model directions.**
[Gates.lean](Gates.lean) defines the actual four domain clauses for each
three-indicator trit and the nine table implications for each fresh ADD or
MUL output. The exhaustive kernel proofs establish one-hot uniqueness,
all actual F3 table entries, decoding, and a fresh encoding for every field
value. In particular both coefficient2 and genuine F3 addition are retained.

[SumChain.lean](SumChain.lean) proves by induction that the fresh addition
states read as the sum of the initial term and all subsequent terms. Its
extension theorem creates a domain-valid state for every addition. The
rank14 specialization starts at term0 and adds terms1 through13, exactly
thirteen gates; it is neither a parity test nor a restricted sum convention.

[Circuit.lean](Circuit.lean) composes these interfaces over all396 entries.
Each of the504 shared pair outputs reads as u_s(i)v_s(j). Each of the5544
triple outputs reads as that pair times w_s(k). The5148 addition states
therefore sum all fourteen actual F3 contributions. Every final positive
indicator unit is equivalent, under its domain, to the desired tensor
coefficient: digit1 exactly when the ordinary integer equality i+j=k holds,
and digit0 otherwise. There are36 one-target and360 zero-target units.
`circuit_sound` derives every coefficient equation; `circuit_extension`
freshly supplies every pair, triple and sum state from any unrestricted
exact primary formula. `circuit_iff` proves the exact equivalence for fixed
primary indicators. Neither input family is identified with the other;
outputs remain arbitrary eleven-coordinate vectors, and zero or repeated
terms remain allowed.

[ZeroPadding.lean](ZeroPadding.lean) proves that appending zero terms preserves
all coefficient equations and extends any length r≤14 formula to length14.
[Complete.lean](Complete.lean) combines this with the polynomial bridge and
full circuit extension. Its `ordinary_polynomial_bound_iff_circuit` is the
complete existence equivalence for the ordinary full-polynomial rank bound14.
An UNSAT certificate for precisely this baseline would exclude every length
at most14 ordinary formula; this audit itself asserts no UNSAT result.

The remaining executable boundary is checked by
[audit_encoding.py](../../../code/P_6_3/audit_encoding.py), with its unchanged
source hashes and result in [emitter_audit.json](emitter_audit.json). This
independently constructs all expected primary indices, all fresh pair and
coefficient gate outputs in exact topological order, every domain and table
clause, and every final target unit. It compares the complete ordered clause
list and retained ordered gate records with `encode(6,14,retain_gates=True)`.
It also checks that auxiliaries are fresh, disjoint, cover the full variable
range and read only earlier variables. The result is34554 Boolean variables,
966 primary variables,11196 arithmetic gates and147232 clauses. This closes
the integer allocation bridge to the indexed Lean circuit. Agent4 separately
reviewed both public circuit sources against the emitter and found matching
topology, unrestricted factors, and complete auxiliary extension.

This approval covers the exact baseline emitter at the source hashes in the
audit. Every added normalization or pruning packet needs its own full proof,
Boolean semantic review and existence/model-extension boundary before use.
