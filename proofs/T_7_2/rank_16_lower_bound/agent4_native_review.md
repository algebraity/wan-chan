# Independent mathematical and finite-data review of the lower-sixteen argument

The [independent native binding](agent4_native_binding.json) passed the actual
field, support-geometry and induction-rule checks for the
[200-node certificate](certificate.json). The [analytic proof](proof.md) has
no identified mathematical gap in its ordinary universal-support argument.
This review does not authenticate a closed Lean rank endpoint, produce a
search restriction or record a certified rank result. Those steps require
their own completed formal and executable correspondence.

The proof concerns ordinary multiplication in F₂[x]/(x⁷), with arbitrary,
independent first and second linear-form families and arbitrary outputs.
Support counts include the original labeled terms even when another factor
vanishes; repetitions and zero factors are permitted. Every node must be a
universal theorem for every exact formula. This quantification is essential:
each child isotopy may produce a different transformed formula, to which that
already established universal child theorem applies.

The point-average leaf rule is sound because each nonzero binary linear form
on a two-dimensional space evaluates to one at exactly two of its three
nonzero points. The actual contraction ranks of those points are `n,n,t`,
where `n=7-d` and `t=7-e`. Summing the three rank-one factorization bounds
gives `2*m(S) >= 2*n+t`. The independent checker reconstructs those actual
matrices for all thirty plane leaves.

For the ten square-zero leaves, restricting the second input and projecting
outputs to degrees d through six gives actual slices `L_u,L_v` on the
`n=7-d` coefficient space. Applying the recorded actual inverse of u gives
`I,N`, with `N=L_(v/u)`, `N^2=0` and rank t. The existing generic
[binary pencil theorem](../../../lean/T_6_2/square_zero_pencil_bound/Pencil.lean)
uses slices `I,I+N`. Replacing the second plane point b with a+b provides
that exact interface. The pair `(alpha(a),alpha(b))` is nonzero exactly when
`(alpha(a),alpha(a)+alpha(b))` is nonzero, so the original active-term count
is preserved. The checker tests the reduced slices, nilpotence, ranks,
actual inverse minors and all four binary coefficient pairs for every such
leaf. No T₆ tensor-rank bound or rank-additivity assertion enters this step.

At an averaging node of dimension k, a nonzero first form vanishes on exactly
one of the `2^k-1` coordinate hyperplanes. An inactive form vanishes on all.
Thus the support sum is exactly `(2^k-2)*m(S)`. Every required nonzero kernel
label occurs once in the certificate. At an injectivity node, the chosen
actual nonzero point a satisfies `a*1=a`, so exactness supplies a first form
with `alpha(a)=1`. That term is active on S and inactive on its own kernel,
which improves that kernel's lower bound by one. All possible covectors
whose dot product with the chosen coordinate point is one are covered.
The point and label coverage are checked explicitly for all three such nodes.

Each edge uses an actual invertible ordinary isotopy satisfying
`H((P*a)*(Q*b))=a*b` on the genuine seven-coordinate tensor. It carries
the earlier child space exactly to the selected parent kernel. The new
[independent checker](verify_independent.py) proves this finite equality by
containment and dimension, then checks support agreement for every one of
the 128 actual first covectors. This establishes the precise first-form
pullback correspondence, with no assumption of symmetric factors or an
outside orbit classification. All 2,941 child indices are strictly earlier,
so the four validated node rules support ordinary well-founded induction.

The independent implementation imports neither the original verifier nor
the certificate discoverer. It checks all 129,654 scalar entries of both
matrix inverse orders and all 151,263 scalar coefficients of the 441 actual
isotope identities. It also checks 100 actual plane/reduced contraction
ranks, 1,083 reduced-slice scalar entries, forty pencil-interface coefficient
pairs, 376,448 complete actual covector support transports, and 3,096 complete
coordinate-functional averaging cases. The thirty leaf rules, 167 averaging
rules and three injectivity rules all pass their exact coverage and numerical
induction inequalities.

The root is the actual full basis `[1,2,4,8,16,32,64]`. Its saved child bounds
are 120 times fifteen, six times fourteen and once thirteen,
whose weighted sum is `1897 > 126*15 = 1890`. This is the correct arithmetic
for the proposed support-at-least-sixteen endpoint. The eventual formal rank
claim must additionally combine the accepted universal support induction
with `m(A) <= r` and the genuine quotient-to-coefficient correspondence.
This native receipt alone does not supply that final kernel theorem.

From the repository root, reproduce the read-only finite checks:

```sh
python3 -B proofs/T_7_2/rank_16_lower_bound/verify_independent.py
```

The binding commits to the exact certificate, proof, stated semantics,
independent checker, original native verifier and existing generic pencil
source. It makes no certification claim for private generated Lean exports
or pending universal rank modules.
