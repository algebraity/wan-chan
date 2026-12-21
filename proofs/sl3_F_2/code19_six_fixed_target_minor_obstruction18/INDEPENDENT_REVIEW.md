# Independent affine-preimage and raw-minor review

**PASS, 14 October 2026.** The owned independent audit passed in 0.281000
seconds. Analytic generators, polynomial routines, and Gaussian routines
were not imported. Frozen primary files were unchanged. The audit writes
only its own `independent_audit.json`.

Reviewed data SHA-256:
`927f7e1045aea81cd94e9806fbc87b12041f9c2eff60105634f77d8bf4c76712`.
Reviewed analytic verifier SHA-256:
`a639dee152d9738e97ad6113bc56d29a86d3cc910ffb0739f2a245df13c9f7e3`.
Owned audit source SHA-256:
`282f29a97086c3048385eecfe7e166da1ae27db887e3825d8e291ba0e8864f7a`.

The independent audit rebuilt all 18 annihilator domains from the fixed
canonical Code19 columns and retained weight-six inputs. Its 270 ordered
domain-matrix generators reconstruct the full 512-row tensor map. All
241 stored RREF rows were replayed as distinct bounded source-row XORs.
Their pivot columns form an identity matrix. The 29 displayed kernel
vectors have an identity projection onto the free coordinates and satisfy
all 512 original equations. This proves the complete homogeneous kernel
formula over any characteristic-two field without enumerating binary
assignments.

Each of the six distinct source labels and exact target tensors matches
the pinned positive-control input; no truncated `zip` comparison is used.
The particular 270-coordinate vector satisfies all target equations.
Subtracting that particular vector gives the complete 29-dimensional
affine solution formula. All 108 particular full slot matrices and their
3,072 summed tensor cells were independently reconstructed. These are
relaxed matrix realizations, with no rank-one assertion.

For each target the audit rebuilt all 948 ordinary affine minor
polynomials. Constant, linear, square, and mixed monomial positions remain
distinct. Each selected hint list is nonempty, has distinct indices within
the minor bounds, and XORs to exactly the constant one, with every other
coefficient zero. Thus all 5,688 reconstructed minors support six genuine
polynomial contradictions. There is no use of `z^2=z`, Frobenius, a Boolean
search, or factor nonzero assumptions in these fixed-target identities.

The claim is sound over every characteristic-two field for the stated
fixed binary first factors, domains and explicit targets. Tight retained
slices imply these domains by the separately reviewed injective
six-column argument. The positive-control GL8 equivalences identify the
six tensors as actual-bracket tensors; they do not classify all possible
selected first-factor arrays. This result is conditional on that fixed
factor/domain arrangement. It is not a global rank bound. Formalization
remains pending and the certified global interval remains 18–19.
