# Independent review of the compressed orbit14 query

The eighteen-case histogram cover and compressed encoder are sound under
the explicit common-kernel orbit14, plane65 live13/point8 and regular
orientation premises. No domain loss, tensor-equation discrepancy or
near-selector polarity error was found. This review makes no new rank
claim and starts no solver. Matching Lean coverage remains required.

The frozen encoder SHA-256 is
`48f3b8103c38362c7e80aa47d731fa5702cc13c4560084d5d5896792703415a8`;
the [`input.json`](input.json) SHA-256 is
`f9a2b53869fac1416027a1d0d20716f861754d3a900b8ecdaf8285ecc3fb4949`.
Independent code and exact output are
[`independent_audit.py`](independent_audit.py) and
[`independent_audit.json`](independent_audit.json).

## Complete histogram and parity partition

For U=span(27,230,5), the four inputs outside R are5,30,227,248. Direct
actual packed-matrix computation confirms rank6 at all four, with the
recorded two-dimensional radicals. Every retained first factor is
nonzero on R and is active at exactly two of those four inputs. Thus
their four family weights sum to26, and each is at least6.

Their only possible multisets are6668 and6677. The first factor's
weight parity is linear in the input. An R profile(3,5,5) has all three
point weights even, so all four outside weights share their parity.
They cannot all be odd since their sum would be at least28. This gives
6668. For(4,4,5), the R profile is8,9,9. It gives two even and two odd
outside weights, whose minimum sum already equals26, forcing6677.

An independent enumeration used all nonnegative triples with sum13 and
three R weights at least8, rather than the encoder's profile catalogue.
For each profile it enumerated every alpha-one count from0 to its color
count and evaluated

`w(v+r)=sum_c [k_c if c(r)=0 else n_c-k_c]`.

There are precisely18 valid histograms: four for each of the three
ordered(3,5,5) profiles and two for each ordered(4,4,5) profile. This
matches every frozen pattern and weight vector. Ordering complete terms
by alpha inside a fixed R-color block retains every decomposition.
Further sorting of opposite pairs inside an identical complete U
restriction is also valid; all its tensor coefficients and cut
memberships are identical within that block.

## Exact domains preserve all tight factors

For a six-active rank6 slice, both active opposite column matrices have
rank6 and their images are the actual matrix image. Since the actual
slice is symmetric, both factor families annihilate its radical. A slot
active at multiple tight affine directions must annihilate the span of
all corresponding radicals. Conversely every vector in the annihilator
is allowed by these necessary conditions; imposing the tensor equations
later supplies any additional restrictions.

For all324 slots across the18 cases, the independent audit enumerates
the allowed physical covectors from0 through255, converts them to the
actual fixed opposite input basis and compares the complete allowed
set with the span of the stored domain basis. Each basis is independent
and spans exactly that set. The five outside slots have the full
eight-dimensional opposite-factor domain and are retained in all floor
and orientation counts. They have first-factor value zero on U and
therefore contribute zero to its tensor cells.

The twelve6668 cases use216 domain coefficients, and the six6677 cases
use240. No factor nonzero or distinctness assumption was introduced.
The audit also expands every emitted factor coordinate as a Boolean
polynomial and matches its independently reconstructed linear domain
combination:5,184 coordinate identities.

## All192 tensor equations and near guards

The three target matrices are independently reconstructed from actual
commutators and trace on the full physical opposite basis. For every
case the audit forms all192 actual coefficient-error polynomials from
the fixed first U coordinates and reconstructed opposite factors.
It compares them with the emitted assertion gate polynomials. Constant
zero equations are checked as identities; nonconstant assertions and
any constant contradiction are checked against the emitted unit or
empty clause. This accounts for all3,456 equations and reproduces all18
frozen DIMACS hashes, variable counts, clause counts and parameter lists.

At a seven-active rank6 slice, Sylvester's inequality gives that the
two opposite column ranks have sum at most13. Each is at least6, so
one is exactly6 and annihilates the actual radical. A free selector
therefore preserves every possible near factorization. In the source,
selector true imposes annihilation on B and false on C. The audit
independently reconstructs the physical evaluation polynomial at each
radical generator, checks every guard with its correct sign, and
matches all336 nontrivial guarded linear conditions across the six
cases. Conditions already identically zero in a tight domain are
correctly omitted. Neither side is chosen unconditionally.

The R floor counters and all-mode weight8/weight9 orientation choices
are preserved. Their intended values and valid choices exist for every
actual selected decomposition by the explicitly stated premises.
At-least-one orientation choices suffice; additional pairwise
exclusivity is unnecessary. The compressed reconstruction keeps all
opposite R coordinates and applies no independent opposite GL2 change.

## Actual control and limitation

The transformed D19 control uses actual PC.aut index17. Its R-color
counts565 and alpha-one counts344 give outside weights11,7,6,8. It
contains sixteen retained first-U terms and three first-U-zero slots;
the same general generator represents its tight and near domains.
The independent audit reconstructs the trace covectors from the actual
matrix trace pairing, applies the listed simultaneous automorphism,
verifies all512 full trace-tensor coefficients, and reproduces the
adapted factors, first U values and sorting. All192 restricted cells
agree with the actual target.

After evaluating all gates and intended counters, the audit chooses
valid members of18 orientation groups and the one near selector and
directly checks every20,068 control clauses. All280 fixed domain
coefficients and the control digest match the frozen input.

The query describes a necessary three-dimensional restriction together
with auxiliary global R floor data. SAT need not extend to the full
tensor. Refuting this packet can exclude the orbit14 common-kernel
branch after formal coverage; the three other extension orbits remain
separate SAT restriction branches and do not disappear through this
local refinement.
