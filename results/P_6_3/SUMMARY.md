# Ordinary tensor rank of P_6(3) is 15

**The ordinary tensor rank over \(\mathbb F_3\) of full multiplication of
two polynomials of degree less than six is exactly 15.** The lower bound is
an unconditional Lean theorem. A literal fifteen-term formula supplies the
matching upper bound. A separate CaDiCaL refutation also passed independent
RUP checking entirely in RAM.

The object is
\[
P_6(3):\mathbb F_3[x]_{<6}\times\mathbb F_3[x]_{<6}
\longrightarrow\mathbb F_3[x]_{<11},\qquad(a,b)\mapsto ab.
\]
All output degrees zero through ten are retained. In monomial coordinates
the tensor is \(T_{ijk}=[i+j=k]\), with format \(6\times6\times11\).
Ordinary formulas have independent arbitrary first and second linear
functionals and arbitrary output vectors. The lower bound permits zero and
repeated terms and covers every natural formula length, including zero.

## Mathematical certification

[Complete.lean](../../lean/P_6_3/rank_15_certification/Complete.lean) proves
`TanukiP63.RankFifteenCertification.Complete.no_fourteen` and
`full_polynomial_rank_exact_fifteen`, with no finite-certificate or outside
lower-bound hypothesis. The [genuine polynomial coordinates](../../lean/P_6_3/encoding_semantics/Polynomial.lean),
[linear-functional completeness](../../lean/P_6_3/encoding_semantics/LinearForms.lean),
and [zero-padding theorem](../../lean/P_6_3/encoding_semantics/ZeroPadding.lean)
identify this statement with ordinary tensor rank of the actual bilinear map.
The [analytic release review](../../proofs/P_6_3/rank_15_certification/analytic_release_review.md)
explains the complete argument and reconciles preserved historical notes
that described earlier pending obligations.

Suppose a fourteen-term formula exists. A proved existence normalization
produces another exact formula whose first input rows are nonzero and
projectively normalized. There are 364 possible rows. Four are evaluations
at \(0,\infty,1,2\); the other 360 fall into four explicitly checked colors.
Support means the number of summands active on an explicit first-input list.
Checked support bounds and annihilation identities give:

- Each evaluation row occurs at most twice, by its support-twelve list.
- Each nonevaluation row occurs at most once, by its support-thirteen list.
- Two distinct nonevaluation rows of the same color cannot both occur,
  by a common support-thirteen list annihilated by both rows.

Thus fourteen positions belong to eight disjoint classes with total capacity
\(4\cdot1+4\cdot2=12\), a contradiction. Zero-padding excludes every shorter
formula too. The four selected evaluation products used in normalization
do not impose equal input factors on the remaining summands.

The finite proof covers all 526 plane representatives, 946 compact and
10,706 same-color plane targets, 1,510 selected three-space sources,
13,800 three-space targets, 492 four-vector seeds, 16,218 same-color pair
records, 364 compact kernel records, and 48 actual product transports.
Whole-record cache equalities and bounded-index coverage connect every
checked case to its original field data. Transported source inclusion in
the target transfers support in the proved direction. Graph discovery,
Gaussian elimination, native enumeration and literature assertions supply
no theorem assumption. The [independent finite-scope review](rank_15_certification/independent_review.md)
and its [source/object bindings](rank_15_certification/independent_review.json)
check these boundaries.

The [fifteen-term witness](../../proofs/P_6_3/rank_15_upper_bound/witness.json)
uses three linear and three quadratic remainder evaluations, together with
the two leading output coefficients. Its [construction](../../proofs/P_6_3/rank_15_upper_bound/proof.md)
and [Lean witness proof](../../lean/P_6_3/rank_15_upper_bound/Witness.lean)
establish all 396 tensor coefficients and genuine products for every input.
A [fresh independent verification](rank_15_certification/upper_witness_verification.json)
also checked both interpolation inverse identities and all 531,441 ordered
input pairs. The equal input factors of this particular construction are
permitted by ordinary rank and are not a lower-bound restriction.

The [isolated release audit](../../lean/P_6_3/rank_15_certification/release_verification.json)
authenticates all 431 repository dependencies of the rank and final-packet
endpoints. It freshly compiled eleven semantic, index and endpoint modules
against 420 authenticated source/object pairs. Every exact-rank theorem
reports only `propext`, `Classical.choice` and `Quot.sound`. Lean is 4.34.1,
commit `5045d0056413266e57c625dcd7c365b10e377c52`; mathlib is pinned to
`d13f23b723b8a846827a245b89c10fc7d3f11612`. No admission, custom rank axiom
or `native_decide` premise supplies the result.

The [current release semantics](../../lean/P_6_3/rank_15_certification/release_semantics.md)
and [followup record](../../lean/P_6_3/rank_15_certification/release_followup_verification.json)
bind the final verifier and unchanged sources/objects. A separate
[theorem-type inspection](../../lean/P_6_3/rank_15_certification/endpoint_types_verification.json)
confirms the closed endpoint types. An optional replay of the entire imported
mathlib environment was stopped after the required checks passed; its
inconclusive result contributes no certification evidence.

## CDCL and independent RAM verification

The original twenty-worker search began at 2026-10-11 03:51:08.076932 UTC.
Its final retained snapshot at 12:49:25.652194 UTC was inconclusive, with
35,010 variables and 155,163 clauses. All recorded processes were absent
when [checked at 12:57:31.810921 UTC](rank14/process_observation.json).
Its exact stop time is unknown; the [archived record](rank14/result.md)
does not claim a solver conclusion or a resumption of those processes.

After the final analytic constraints were closed, Agent 1 ran a separate
one-worker certification. The same new worker received all seven reviewed
packets without restart. Packet seven adds exactly 112 Boolean class labels
and 7,322 clauses; its [concrete Lean extension](../../lean/P_6_3/factor_class_capacity/Complete.lean)
preserves all old primary and auxiliary values. [Fresh literal audits](rank_15_certification/emitter_verification.json)
check the actual complete ordered circuit and every applied packet.

| Event | UTC on 2026-10-11 |
| --- | --- |
| Separate certification search started | 12:57:08.423230 |
| Worker 0 returned inline-checked UNSAT, epoch 7 | 12:59:25.525987 |
| Certification portfolio stopped | 12:59:25.590209 |
| Independent RAM replay started | 12:59:29.469395 |
| Independent RUP verification finished | 13:00:11.025103 |

The final CNF has **35,122 variables and 162,485 clauses**, SHA-256
`cff2b24c7de410958ad00e0092b5e4706b8e22528774a5f00303e14d28662c1b`.
The [terminal manifest](rank14_certification/status.json) separately labels
the baseline hash. [Exact reconstruction](rank14_certification/reconstruction.json)
reproduces all seven packets and their current artifact hashes.

[Independent verification](rank14_certification/independent_ram_verification.json)
records solver exit 20, checker exit 0, all 162,485 authenticated original
clauses, 233,569 accepted derived clauses, and a verified empty clause.
The [RUP checker](../../code/C_6_2/rup_check.cpp) links no CaDiCaL code.
Original clauses are authenticated in a sealed memory file; derived events
travel directly through an anonymous pipe. No clausal proof is stored on
disk. A [recorded protocol repair](rank14_certification/protocol_maintenance.json)
drained duplicate solve commands while retaining the worker and its learned
clauses. The reproduction helper now publishes additions sequentially.

The clausal certificate has executable encoding, solver, compiler and RUP
implementation boundaries. The unconditional mathematical Lean theorem
does not depend on that external refutation. [Reproduction instructions](rank_15_certification/reproduce.md)
describe both checks and preserve frozen historical artifacts.
The [final Agent 1 audit](rank_15_certification/final_manual_audit.json)
authenticates the required evidence and release bindings.

## Literature and release scope

The reviewed [primary literature interval](published_interval/result.md) is
14–15. [Wang's retained author-preprint notes](../../references/P_6_3/wang_2026/notes.md)
identify the ordinary target and qualify the external lower certificate,
which is not a correctness premise here. The retained
[Barbulescu–Detrey–Estibals–Zimmermann source](../../references/P_6_3/barbulescu_detrey_estibals_zimmermann_2012/notes.md)
supplies symmetric fifteen-term constructions, hence an ordinary upper bound.
A symmetric-only search cannot establish the ordinary lower bound.
This result sharpens that reviewed interval without asserting universal
historical priority.

Earlier [C_6(2)](../C_6_2/SUMMARY.md) and [T_6(2)](../T_6_2/SUMMARY.md)
certifications remain separate. The four agent roles reviewed the current
proofs, formal semantics, solver evidence and literature against those
standards. Only this target was completed. README progress is now 3/30.
No commit or push was made.

[The publication bridge](publication_projection/bridge.md) separates historical
whole-file commitments from the current mathematical manifests. Search timing,
clause streams, decisive seeds and verified rank evidence are preserved.
