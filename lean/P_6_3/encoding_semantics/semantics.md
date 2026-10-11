# Full ordinary polynomial multiplication over F3

**Status: CHECKED.** Both current public modules have successful unchanged-source
kernel compilations in [verification.json](verification.json), using Lean4.34.1
and the recorded mathlib revision. The printed theorem dependencies contain only
`propext`, `Classical.choice`, and `Quot.sound`. There are no admitted lemmas,
new axioms, or `native_decide` calls. This directory establishes the mathematical
target and complete coefficient representation; it does not certify a ternary
CNF emitter or any tensor-rank lower bound.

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
