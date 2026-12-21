# Complete physical GL8 queries for the two triangle-free factor codes

These two conditional full-tensor queries cover every actual eighteen-term
ordinary decomposition whose selected first family has weight at least
seven at all49 actual rank-four directions. They do not by themselves
cover arbitrary eighteen-term decompositions. All physical GL8 orientations
remain free, all opposite factor bits remain free, and no generic
whole-term lexicographic ordering is imposed. Solver outcomes and formal
coverage remain separate pending work.

The frozen encoder is `.work/analytic/triangle_free_code_gl8_query.py`.
Its code/data/dependency hashes and exact two actual/two synthetic-control
CNF digests are in `input.json`. Agent1 owns any solver execution and
promotion to canonical code paths.

## Complete code and term-permutation coverage

Every actual nonzero input contraction has rank four or six. If the
selected family has weight at least seven at all rank-four inputs, its
minimum weight is at least six. Actual rank18 minimality, from the
unconditional lower18 theorem, makes all original factor columns nonzero;
the actual tensor's conciseness makes their evaluation map injective.
The selected family therefore defines a full-support binary[18,8,>=6]
code.

The physical pencil argument in
[triangle_free_min6_residual18](../triangle_free_min6_residual18/README.md)
shows this code has no weight-six additive triple: any such triple would
contain an actual rank-four input of weight six. The complete336-lift
cover and
[two-class equivalence proof](../triangle_free_min6_equivalence18/README.md)
then make it coordinate-equivalent to one of the two fixed canonical
codes. A coordinate permutation is just a simultaneous permutation of
whole tensor summands. Apply it to all three factor families. The tensor
sum is preserved, while the first-family code acquires its canonical
column order. The opposite factors in that order remain arbitrary.

The linear identification between physical input V=F2^8 and the selected
canonical dimension-eight code is an arbitrary invertible matrix M. For
canonical code column q_t, the first factor is

    a_t = M^T q_t,
    a_t(x) = q_t dot (M x).

The query allocates all64 bits of M and encodes these equalities for all
18*8 first-factor bits. It allocates every8-bit B and C factor freely.
Any covered actual decomposition consequently extends the query's raw
variables and every coefficient gate.

## Fixed code order and omission of generic term lex

The canonical first columns have a specified fixed order. After applying
M, their concatenated A,B,C raw bits need not be lexicographically sorted.
Sorting whole terms would in general destroy that fixed code-column order.
Therefore the generic24-bit whole-term lex clauses are omitted completely.
No term-order symmetry is used to exclude a case. The complete code
classification already supplies the harmless whole-term permutation
needed to reach the fixed canonical order.

The encoder uses the generic tensor coefficient, point-rank and tight/near
slice-radical circuits, retaining stable raw factor IDs1 through432, and
omits only its term-order routine. This shifts generic auxiliary IDs,
but their maximum remains below the original generic base maximum225133.
Caller-supplied previously proved packets may refer to those432 raw bits
and to their own auxiliaries strictly above225133. They must be appended
before the fresh M/code-coupling variables are allocated. This explicit
allocation order prevents auxiliary-variable aliasing. No packet is
loaded automatically or admitted by this package.

## Tensor equations, branch guard and invertibility

All512 actual trace-tensor coefficients are imposed exactly. The generic
point-rank floors and mode-zero tight/near image implications are valid
necessary conditions already used by the certified full tensor encoder.
The actual target is symmetric, so its left and right slice radicals
agree, as required by those generic circuits.

The first-family branch condition is encoded directly on Mx. For each
of the49 actual rank-four x and each canonical code weight-six input y,
include the clause asserting Mx differs from y. Since the canonical code
has minimum six and M is injective, this is exactly first-family weight
at least seven at x. There are19 or20 forbidden y values respectively.
All first-family evaluations are otherwise determined by M and the code.

No determinant circuit is needed to constrain M. If M had a nonzero
kernel x, every a_t(x) would be zero, so the full tensor equations would
make the actual contraction at x vanish. Every actual nonzero contraction
has rank at least four. Thus any satisfying actual model automatically
has invertible M. The witness verifier independently checks rank(M)=8.

The omission of an explicit determinant never excludes an actual case;
the necessity direction uses the invertible M supplied by the actual
code isomorphism.

## Synthetic controls and actual witness verification

Each control fixes M to the identity, fixes all432 raw factors, and uses
the canonical first columns with deterministic opposite factors B=C.
The synthetic target is the exact sum of these eighteen displayed terms.
It is symmetric in the last two modes, making every mode-zero slice
symmetric and validating the generic tight/near radical controls.
The full512 coefficient equations and first-column/M relations are
checked independently before solver execution. The selected B vectors
span eight dimensions; their square products and their A/B pair products
are independent eighteen-element families. This gives nonzero actual
contractions in all modes and avoids zero-rank counter edge cases.

These controls omit the physical rank-four branch guards and actual
admitted packets; they validate the full coefficient and code-coupling
circuits, not an actual sl3 decomposition or the unresolved physical
orientation branch. Root's independent RAM checker must still check
all emitted clauses and verify the intended model after the controls run.

For any satisfying actual case, the verifier decodes all factors, checks
M invertible and all18 code-column identities, every branch weight,
all512 trace coefficients, and all512 original bracket coefficients
via the Gram conversion. An exact actual SAT model would thus give an
ordinary18-term bracket witness, subject to Agent1's final audit.

Two verified negatives, after full formal code/GL8/circuit coverage,
would prove only that every length-eighteen decomposition has some
rank-four direction of selected-family weight at most six. Symmetry
would transport that statement to all modes. It would not alone exclude
rank eighteen, since the rank-four low-weight branches remain open.
