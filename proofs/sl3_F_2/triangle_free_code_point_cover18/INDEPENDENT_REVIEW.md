# Independent review of the twelve-case point cover

The cover is complete and its composition convention is correct. Every
actual decomposition in the selected-family high-rank-four branch can be
transported to one of the twelve equations Mx0=s. This does not presume
that a particular direction in the original decomposition is tight.

For each canonical code, every weight-six code input has an explicit
invertible input map H and a coordinate permutation pi satisfying
`pi(E(z))=E(Hz)` on all256 inputs, with Hy=s. This is an actual automorphism
of the coordinate code. The chosen representatives cover1+18 inputs for
the nineteen-word code, and4+16 for the twenty-word code. No external
automorphism program or catalogue is required for this implication.

A physical weight-six input has rank six under the selected rank-four
branch guard. The inherited plane65 point-weight-eight theorem excludes
the24 special points. The remaining182 inputs have explicit actual tensor
maps phi taking one of5,6,25 to that input. Pulling back all three factor
families along phi preserves tau. Applying pi to whole summands preserves
the tensor sum and gives selected-family evaluations
`pi(E(M phi z))=E(H M phi z)`. The resulting orientation is therefore
`M'=H M phi`, and M'x0=s exactly. The physical guard is preserved because
phi preserves contraction ranks and pi preserves word weights. Opposite
families remain free. No whole-term lex condition is imposed.

[independent_audit.py](independent_audit.py) rebuilt the336 actual maps and
the complete182-point set from direct contraction ranks and the special
plane orbit. The three physical orbits have84,42,56 elements and are
disjoint. Every recorded map/inverse and every source pin was checked.
It checked all39 code-point maps on9,984 codeword identities and all182
physical maps on93,184 actual tensor coefficients. The complete Cartesian
case list has exactly twelve elements. All checks pass; exact results are
in [independent_audit.json](independent_audit.json), with data SHA256
`52669d7b19b716e5d832ea6a36562483bb6ed5eb70eb71e699d2b7c371c383cd`.

The result is a complete conditional symmetry cover. Generic Lean
composition remains pending, and no tensor-rank exclusion follows from
the finite maps alone.
