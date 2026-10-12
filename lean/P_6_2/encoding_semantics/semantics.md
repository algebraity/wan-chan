# Genuine full binary polynomial multiplication and complete rank-sixteen circuit

**Status: CHECKED.** All eight public modules have successful unchanged-source
kernel compilations in [verification.json](verification.json). The final
[Complete.lean](Complete.lean) proves both directions between an unrestricted
ordinary formula of length at most sixteen and the exact indexed Boolean
circuit. All printed axioms are standard: propext, Classical.choice and
Quot.sound. The matching [analytic proof](../../../proofs/P_6_2/encoding_semantics/proof.md)
describes the same object and existence scope.

[Polynomial.lean](Polynomial.lean) uses actual F2=ZMod2, six input coordinates
and eleven output coordinates, with genuine polynomial degreeLT equivalences.
The tensor coefficient is one exactly when the ordinary natural equality
i+j=k holds. The product retains every output degree zero through ten.
`genuine_polynomial_iff` proves equivalence of all 396 coefficient identities
and equality with actual polynomial multiplication on every input pair.

[LinearForms.lean](LinearForms.lean) proves every actual linear input functional
is a coordinate dot product; the degreeLT equivalence transports that complete
representation to actual input polynomials. First and second covectors are
independently arbitrary and every eleven-coordinate output vector is allowed.
Zero and repeated terms remain valid. [ZeroPadding.lean](ZeroPadding.lean)
extends every smaller formula, including length zero, to sixteen positions.

[BooleanField.lean](BooleanField.lean) proves Boolean zero/one encoding covers
every field scalar and has an inverse. AND and XOR compute actual field
multiplication and addition. [Gates.lean](Gates.lean) kernel-checks the exact
three-clause AND and four-clause XOR truth tables. [Parity.lean](Parity.lean)
proves exact chain semantics, auxiliary existence, chain length and the
two-clause final parity comparison for both possible targets.

[Circuit.lean](Circuit.lean) retains all independently indexed primary bits.
Its shared pair gates compute u_si*v_sj; term gates multiply by w_sk. Each
coefficient starts at term zero, consumes positions one through fourteen in
fourteen XOR states, then compares the final state XOR term fifteen with the
actual target bit. The successor/castSucc indices cover exactly those fourteen
middle positions. `circuit_sound` decodes every model to an ordinary exact
formula. `circuit_extension` preserves any exact primary assignment and supplies
all pair, term and parity auxiliaries. `field_formula_extension` applies the
complete scalar encoding to every genuine sixteen-term field formula.

The resulting complete bound equivalences impose no normalization, selected
products, nonzero rows, ordering or symmetric-factor relation. They require
every one of the 396 coefficient circuits. The construction matches Agent 1's
agreed allocation: first input96 bits, second input96 bits, output176 bits;
then576 shared pair gates; then coefficient loops i,j,k, each with16 term
gates,14 XOR states and2 final parity clauses. This gives12,824 variables and
43,704 clauses, including368 primaries. Integer IDs, literal signs, loop order
and freshness are implementation links reviewed in the separate
[emitter audit](../../../code/P_6_2/audit_encoding.py).

The proof uses Lean4.34.1 and pinned mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`. Finite facts are ordinary kernel
decisions; there is no admission, native_decide or custom rank axiom.
[verify_formalizations.py](../../../code/P_6_2/verify_formalizations.py) rebuilds
the complete public import closure, binds source hashes before and after each
compile, and records object hashes and axiom output. Its `--build` option gives
independent checking an isolated object directory. Earlier failed scratch
attempts supply no accepted object or theorem record to this audit.

This baseline proves a satisfiability equivalence and supplies no lower bound
by itself. Agent 1 owns the persistent CDCL run and independent RAM proof
verification. Every subsequent packet needs its own proved necessity or joint
existence-preservation theorem before application to that run.
