# Separate generic full-domain factorization review

PASS, 2026-10-16. The read-only source/artifact audit took 0.001577 seconds.
The accepted primary source build took 2.219460 seconds; no build, exporter,
producer or solver was rerun here. The primary receipt is
`lean/sl3_F_2/semisimple_minimal12_point_seven_eight_obstruction18/domain_factorization_verification.json`,
SHA256 `ca6c0f53c51e93b1169da7de93979795c0e4c633c8125d5565b578bf40eaa31d`.

The full source and reproducer were read. Over an arbitrary field, apply
`1=B*L+R*C` to the same full vector v. Since C*v=0, multiplication gives
v=B*(L*v). Expanding the latter product is the displayed finite sum of the
same B columns with coefficients L*v, proving membership in their span.
The Lean proof implements precisely these two steps. It assumes no rank,
independence, nonzero factor, binary finite cover or projected-to-full lift.

All eight frozen pins are authenticated, including source, tools, compiler
and Mathlib manifest, accepted object and log. Both printed public axiom
sets are exactly the standard three; there is no native premise, `sorryAx`
or rejected object. Subject bytes are unchanged.

The caller must still supply the actual full-coordinate factorization and
derive every required zero evaluation from the same original decomposition.
This generic lemma supplies neither that calibration nor an actual finite
domain cover, whole seven/eight exclusion, tensor-rank theorem or admission.
Its arbitrary-field linear algebra is not an extension-field rank claim.

The frozen separate audit source is
`ebce26e9c6fd161c9845d8d3d2c8d5dfd2b3147b423c1401d4b3f9be47637593`
and its receipt is
`51c8451cc998ee289b3589479b9e8ad7bd2635a128302d31e97d1b5b0e8903de`.
