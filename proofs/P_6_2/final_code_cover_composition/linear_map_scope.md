# Linear-map scope of the assembled graph conclusion

Every graph map quantified in [the composition proof](proof.md) is an actual
linear map over `F_2`. In particular the displayed failed representative
conclusion means

\[
 \neg\exists F\in
 \operatorname{Hom}_{\mathbb F_2}(\mathbb F_2^8,\mathbb F_2^{11}),\qquad
 \operatorname{Necessary}(\operatorname{wt}\circ G,F).
\]

The arrow notation in that proof is shorthand for this linear-map type. This
is exactly the `Coeff →ₗ[F2] Packed` argument of the checked `Necessary`
predicate, the representative failure theorem and the final label-transfer
theorem. The initial graph supplied by the tensor bridge is linear, each
syndrome and position transformation is linear, and the final composition
with the inverse label map is linear. The finite trees examine basis images
and their forced linear combinations; they do not assert exclusion of
arbitrary nonlinear functions.

This explicit type convention changes no finite certificate or inference in
the composition. The original proof document is preserved at SHA-256
`95fddebf989d6c59152a182eb986e81dd1d382e74d328c767bf9f4776b8edf8a`.
