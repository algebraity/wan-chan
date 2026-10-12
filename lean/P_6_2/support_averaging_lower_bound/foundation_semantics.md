# Generic binary support averaging foundation

`Averaging.lean` interprets every listed row as an actual linear combination of input polynomials and every activity flag as a nonzero actual restricted functional. It proves the double-counting inequality, strict-threshold support lower bound, support monotonicity for explicit combinations, and the disjoint active/inactive count inequality for arbitrary formula length. These generic facts have successful standard-axiom Lean checking in `foundation_verification.json` and depend on the genuine full-product support result.

The large saved plane and nested-subspace certificate is not asserted by this foundation. Its literal data, matrix identities, inclusion bridges and complete bounded scopes must receive separate kernel checks before the resulting rank lower bound or multiplicity constraints are approved.
