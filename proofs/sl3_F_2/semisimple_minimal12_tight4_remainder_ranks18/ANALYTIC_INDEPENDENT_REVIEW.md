# Independent analytic review

The generic rank bound and finite calibration pass independent review.
The audit reconstructs all forty-nine homogeneous formal products with
an independent monomial-set implementation, verifies all twenty-eight
factor fibres with squares retained, and recomputes all 756 SEM quotient
coefficients by flat three-by-three multiplication. All three quotient
flattenings have rank three. Exact hashes and timing are in
[analytic_independent_audit.json](analytic_independent_audit.json).

The proof correctly separates the column-relation kernel from the common
input annihilator. Minimality forces every selected live pair nonzero and
both opposite evaluations at `x` zero. The tight four block vanishes under
either opposite `W` restriction, leaving eight terms with nonzero selected
quotient factors and a concise alternating volume tensor. The vector
formal-quadratic identity therefore has its coefficient rows in the full
opposite column-relation kernel. A kernel of dimension at most one would
force every nonzero quadratic product into a single fibre, and hence all
opposite quotient covectors into a space of dimension at most two. This
contradicts the actual quotient's rank-three flattening. Interchanging the
two opposite modes proves both full remainder ranks at most six.

The same rank-three restriction proves that the input annihilator inside
`W` is exactly `span(x)`. Full rank at most six gives an input annihilator
of dimension at least two, so it contains an input outside `W`. The proof
does not choose that input or assert any matrix type for it.

No Boolean square identity, new FLAG-five exclusion, near-five trigger,
or classification of all twelve-term algorithms is used. All full factor
lifts remain free. This is a necessary remainder-rank condition; it does
not eliminate the entire tight-four branch or change the full tensor rank
interval.
