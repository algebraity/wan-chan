# Fifty-six actual SEM hyperplanes have restriction rank at least eleven

For each of the28 actual SEM inputs `x`, exactly two of the eight three-dimensional subspaces `H inside W_x` avoiding `x` are covered here. Their ordinary binary one-mode restrictions `T(H,V,V)` have rank at least eleven. The other six hyperplanes per input retain only the earlier pencil lower bound ten in this package.

This is an unconditional local restriction bound. It uses neither an at-most-eighteen full expression nor the analytic SEM12 closure, FLAG-no-five master, global optimality or minimum-six assumption. The finite covector cover is specifically over `F2`; no extension-field version of this classification is asserted.

## Four rank-ten pencils leave only three independent first covectors

Each covered hyperplane contains four distinct physical two-dimensional pencils of certified ordinary restriction rank ten. Suppose `T(H,V,V)` had an expression with at most ten ordinary terms. Restricting that expression to any of these pencils must leave exactly ten nonzero terms; otherwise it would contradict that pencil's rank-ten lower bound. Therefore every first factor is nonzero on every one of the four pencils.

There are seven nonzero binary covectors on `H`. The verifier lists all seven and tests their evaluations on all four pencils. Exactly three survive. These three covectors are linearly independent. Group the proposed ten terms by these three covectors, and choose their three dual physical input vectors in `H`. Contracting at one dual vector keeps precisely one group. Each such actual contraction has matrix rank four. Each group therefore requires at least four ordinary terms, so all three groups require at least twelve terms. This contradicts the assumed upper ten and proves ordinary restriction rank at least eleven.

The argument allows an arbitrary full second or third factor, repeated factors and zero terms from the outset. A zero first or opposite factor cannot survive the already tight ten-term pencil restriction, so it is discarded by that necessity rather than by an additional hypothesis. The proof does not classify the remaining ten- or eleven-term matrix products, invoke a solver, or normalize their physical coordinate lifts.

## Complete physical scope and SEM13 consequence

The data reconstructs all224 pairs `(SEM input x, avoiding hyperplane H)`. Exactly56 have four rank-ten pencils and the three-covector cover above. The remaining168 have one rank-ten pencil and six surviving first covectors; they are explicitly retained, not declared impossible. All56 covered cases store the three dual physical inputs and their full8-by8 contraction matrices of rank four.

In the canonical coordinates `x=64`, `W=[1,4,64,128]`, the two covered hyperplane normals on `W` are `7,15`. For example, at normal seven the hyperplane basis is `[5,65,128]`; the three allowed covectors on that basis have masks `[1,3,6]`, with dual physical inputs `[196,193,128]`, all of actual contraction rank four. Every other physical instance is checked literally, so no unstated automorphism cover is used.

As a consequence, in any expression of the actual SEM one-mode restriction with exactly thirteen selected radical-live factors, a covered radical covector normal can occur at most twice. If it occurred at least three times, restriction to its kernel would retain at most ten terms, contrary to the new lower eleven. This excludes the corresponding56 beta-one normal choices in the `mu=1`, point-six `P3/H3` branch, where the three `H` selected factors have that same normal. The other six beta-one choices per SEM input and the beta-zero selected-weight-ten branch remain open.

The verifier pins the physical arithmetic source, prior immutable geometry data and certified pencil table. Only actual geometry is read from the earlier small-support packet; its analytic decomposition conclusions are not premises of this proof. It checks all255 nonzero point ranks, all224 hyperplanes, all four-pencil witness lists, complete binary first-covector evaluation sets and all168 dual-point matrices. The final lower-bound argument is the grouping proof above.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_avoiding_hyperplane_lower11_F2/verify.py`.

Data SHA256: `eb36258d0cb552511deb14c5a87e8d0e2927ff7ae9690738dd2933cde0c8d14e`.
Verifier SHA256: `99c195aee7d2abf7979a57d6acaba76f926656e6ab7342d4e4c0bd7de22f5ddb`.

Primary freezing, ordinary replay and the independent review pass. The peer reconstructs the complete224 scope, all seven binary covectors,56 four-pencil cases and all168 dual contraction matrices. Lean composition remains pending. The certified global interval remains18–19.
