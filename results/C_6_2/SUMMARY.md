# Ordinary tensor rank of cyclic convolution over F2 in dimension six

## Result and problem

The ordinary tensor rank over F2 of multiplication in
A = F2[x]/(x^6 - 1) is exactly 12. In the ordered basis (1,x,...,x^5), the
tensor coefficients are T[i,j,k] = 1 when k = (i+j) mod 6 and zero otherwise.
Ordinary rank means the smallest r for which

    a*b = sum_(s=0,...,r-1) alpha_s(a) beta_s(b) gamma_s

holds for every pair of elements of A. The two linear forms in each summand
are independent; the lower bound covers asymmetric formulas, zero terms,
repeated factors and all possible output vectors. All scalars are in F2.

The project is WAN-CHAN, supported by TANUKI-CD. The four roles were CDCL,
analytic proof discovery, Lean formalization/semantic verification, and
literature review/independent finite auditing. No agent committed or pushed.

## Literature context

The reviewed literature reports the ordinary interval 11–12:
[Wang's author preprint, arXiv:2603.07280v11, Appendix A Table 5](https://arxiv.org/html/2603.07280v11),
revised 29 August 2026 and rechecked 10 October 2026. Its C6(F2) row is the
same ground field, quotient and ordinary bilinear problem studied here.
The twelve-term symmetric construction in Barbulescu–Detrey–Estibals–Zimmermann
(2012) supplies an ordinary upper bound as well. The lower-bound search never
assumed symmetry. [Current-source notes](../../references/C_6_2/wang_2026/notes.md)
and [the licensed 2012 source and notes](../../references/C_6_2/barbulescu_detrey_estibals_zimmermann_2012/notes.md)
document exact locations, attribution and redistribution permissions.

This result sharpens that reviewed interval. The search assessment does not
establish historical priority against every possible publication. External
lower-bound certificates were retained as literature candidates and were
not correctness premises of the project lower bound.

## The proof of the lower bound

The explicit CRT coordinates identify A with D2 × B, where
D2 = F2[delta]/delta^2 and B = F4[epsilon]/epsilon^2, both viewed as
algebras over F2. Write F4 = F2[theta]/(theta^2+theta+1). The coordinate map
and inverse are six-dimensional binary matrices, verified to be inverse and
to preserve every multiplication coefficient. This avoids assuming a
general theorem that tensor rank is additive across direct sums.

Over F2, x^6-1=(x+1)^2(x^2+x+1)^2. The forward map is evaluation at
x=1+delta and x=theta+epsilon, using bases (1,delta) and
(1,theta,epsilon,theta epsilon). Its rows are [63,42,45,54,10,40]; its
inverse columns are [21,63,20,5,45,27]. The formal proof checks these
particular matrices and all 216 multiplication coefficients directly.

First, every first input form in a hypothetical eleven-term formula is
supported entirely on exactly one CRT factor. The nonzero D2 masks are
[21,42,63]; the nonzero B masks are
[5,10,15,17,20,27,30,34,39,40,45,51,54,57,60]. A mask m denotes the form
whose value on a coefficient vector a is parity(m AND a).

For each of the other 46 masks, including zero, an explicit four-dimensional
subspace in its kernel has a multiplication-rank profile that requires at
least eleven terms. The finite certificates verify 690 invertible minors of
actual cyclic multiplication matrices. The three possible profiles each
have total required weight 74. A putative ten-column binary linear code must
have all ten forms nonzero: nine nonzero forms would contribute at most 72.
Each nonzero form contributes eight, giving total weight 80. Parity and
exact counting force a halfspace weight sum of
42, whereas every such code has halfspace sum divisible by four. Restricting
the formula to the kernel of a forbidden form would remove one term and
contradict this obstruction. This is the checked direct-subspace route;
the proof does not rely on unverified unit-transport or polynomial-gcd claims.
See [the pure-support proof](../../proofs/C_6_2/pure_crt_factor_constraints/proof.md)
and [its complete Lean semantics](../../lean/C_6_2/pure_crt_factor_constraints/semantics.md).

The main new local obstruction is that
H × B -> B, H = span_F2(1,theta,theta epsilon), requires at least eight terms.
Its six nonzero unit contractions have rank four and its remaining nonzero
nilpotent contraction has rank two. A hypothetical seven-term formula
therefore has one of seven explicitly classified first-form multisets.
The classification allows zero forms initially and permits repetitions;
it reorders whole summands by a permutation.

For each profile, choose a unit contraction with exactly four active terms.
The corresponding four output vectors form a basis. Apply its inverse
output-basis matrix M, retaining M times each native multiplication slice
in all equations. Four normalized output columns are now the identity;
the remaining three are arbitrary four-bit vectors. Every one of the
16^3 possibilities per profile is covered, including zero free columns.
The necessary basis conditions leave 904 cases in total (40 for one profile
and 144 for each of the other six).

Each case has explicit left relations on a 12-by-7 stacked matrix and
explicit XOR combinations of their coefficient equations. These identities
force both radical columns of M to vanish. That contradicts the proved
invertibility of M. The finite verification checks the relations and XOR
identities directly; a Gaussian-elimination or nullspace solver is not a
correctness premise. The complete argument is in
[the direct hyperplane proof](../../proofs/C_6_2/local_hyperplane_rank_8_direct/proof.md),
with [an independent column-space audit](../../proofs/C_6_2/local_hyperplane_rank_8_direct/agent2_audit.md)
and [the corresponding Lean semantic explanation](../../lean/C_6_2/local_hyperplane_rank_8_direct/semantics.md).

Now suppose B had a formula with at most eight terms. Because epsilon*1 is
nonzero, at least one first form is active on the radical. Precomposing that
form with multiplication by a suitable unit makes it the form with mask 4;
compensating the outputs with the inverse unit preserves the native tensor.
Restricting the first input to H kills the selected term, leaving at most
seven terms, which the preceding obstruction excludes. Thus B needs at
least nine terms. Its tensor-product Karatsuba construction gives nine.

Finally, D2 needs at least three terms: contraction ranks at inputs
1,delta,1+delta are at least 2,1,2, while each nonzero first form is
active on only two of these three inputs, so 5 <= 2r and r >= 3.
Restrict an eleven-term formula for A to each CRT factor and project outputs
to that factor. Pure first support means at least three terms must be in
the D2 group and at least nine in the disjoint B group. Eleven slots cannot
contain both counts. No purity premise for the second forms or output
vectors is needed for this last reduction. See
[the full lower-bound proof](../../proofs/C_6_2/rank_12_lower_bound/proof.md)
and [its final Lean formalization/semantic explanation](../../lean/C_6_2/rank_12_lower_bound/semantics.md).
[Agent 2's independent ten-step review](../../proofs/C_6_2/rank_12_lower_bound/agent2_review.md)
checks the semantic links across the whole lower-bound argument.

## The upper bound

The [explicit twelve-term witness](../../proofs/C_6_2/rank_12_upper_bound/witness.json)
combines three D2 terms and nine tensor-product Karatsuba terms for B using
the verified CRT coordinates. Each listed alpha/beta is a linear-form mask;
gamma is an output-vector mask in the monomial basis. The witness was checked
on all 216 coefficients and all 4,096 ordered input pairs. Its actual
quotient-algebra multiplication identity is formalized in
[F2Witness.lean](../../lean/C_6_2/rank_12_upper_bound/F2Witness.lean), with
[the construction proof](../../proofs/C_6_2/rank_12_upper_bound/proof.md)
and [semantic explanation](../../lean/C_6_2/rank_12_upper_bound/semantics.md).

## CDCL and verification record

The twenty-worker continuous portfolio started at
2026-10-10 23:22:45.708170 UTC and stopped at
2026-10-11 01:35:53.051970 UTC (7,987.344 seconds).
Worker 3, PID 704349, returned UNSAT at epoch 4 with solver exit code 20,
after the final packet was added at 01:35:50.765088 UTC. CaDiCaL's inline
LRAT checker accepted the global empty clause. The final input had 5,015
variables and 19,346 clauses.

The [independent replay](rank11/independent_replay.json) ran from
01:36:05.702102 to 01:36:05.904163 UTC on 11 October 2026 and returned
`UNSAT_INDEPENDENT_RUP_RAM_CHECKED`. The independent checker authenticated
all 19,346 original clauses and checked 55 derived clauses and 36 deletions.
Its strengthened-CNF SHA-256 is
`48e7b313addac544503d830f8fa73789299ee561bf0e954af3b310d4ba7b1125`.
The small replay refutes the incompatibility of the proved support counts;
it does not replay two hours of the earlier unrestricted search.

The unrestricted rank-at-most-eleven CNF has 198 factor variables and
4,716 auxiliaries, for 4,914 variables and 16,524 clauses. AND gates encode
the triple products and XOR chains enforce all 216 tensor coefficients.
The base problem allows every ordinary formula. Whole-summand ordering,
the verified 18-mask input and output restrictions, and finally the
verified CRT support counts were added incrementally. Worker identities and
learned clauses were retained. The count packet defines eleven membership
indicators and adds 924 clauses, bringing the strengthened instance to
5,015 variables and 19,346 clauses.

Every production worker checks its proof in the same thread using CaDiCaL's
RAM LRAT checker and checks the global empty clause before accepting UNSAT.
A fresh replay also streams positive-antecedent RUP proof events directly
through an anonymous pipe to an independent C++ checker, which links no
CaDiCaL code. Its authentic original clauses reside in a sealed memfd and
must be consumed exactly. Every accepted derived clause follows from actual
unit propagation; a checked empty clause and a closed, complete stream are
required. No CaDiCaL proof bytes are stored to disk. The independent replay
retains CaDiCaL stderr only as its byte count and SHA-256; the independent
checker's generic diagnostics are retained. Core dumps are disabled.
The host uses compressed RAM zram with
no disk backing.

The original portfolio controller was kept running throughout. It predates
the later stderr hardening; its logs were reviewed for proof-check failures
and contained no clausal proof diagnostics. The checked replay uses the
current hardened implementation.

The CDCL conclusion refutes the strengthened instance. Its connection to
the original rank problem comes from the Lean proof of every added necessary
constraint, including the final analytic support counts. The decisive rank
obstruction is the analytic/Lean chain above, and CDCL gives a checked clausal
refutation of its consequences. This distinction is part of the certificate.

## Reproduction and trust boundaries

The final theorem is
[`TanukiC62.Rank12.ordinary_rank_exact_twelve`](../../lean/C_6_2/rank_12_lower_bound/Final.lean).
Its dependency chain is:

| Step | Proof and semantic explanation | Main formal sources |
| --- | --- | --- |
| Actual quotient and ordinary coefficient equations | [Encoding semantics](../../lean/C_6_2/encoding_semantics/semantics.md) | [Quotient](../../lean/C_6_2/encoding_semantics/Quotient.lean), [linear forms](../../lean/C_6_2/encoding_semantics/LinearForms.lean), [Boolean/field bridge](../../lean/C_6_2/encoding_semantics/BooleanField.lean) |
| Necessary first-factor support | [Pure-support proof](../../proofs/C_6_2/pure_crt_factor_constraints/proof.md), [semantics](../../lean/C_6_2/pure_crt_factor_constraints/semantics.md) | [Exclusion](../../lean/C_6_2/pure_crt_factor_constraints/Exclusion.lean), [certificate](../../lean/C_6_2/pure_crt_factor_constraints/Certificate.lean) |
| All formula lengths below eleven | [Lower-eleven proof](../../proofs/C_6_2/rank_11_lower_bound/proof.md), [semantics](../../lean/C_6_2/rank_11_lower_bound/semantics.md) | [LowerBound](../../lean/C_6_2/rank_11_lower_bound/LowerBound.lean) |
| Seven-profile classification and complete H obstruction | [Profiles](../../proofs/C_6_2/local_hyperplane_profiles/proof.md), [direct proof](../../proofs/C_6_2/local_hyperplane_rank_8_direct/proof.md), [semantics](../../lean/C_6_2/local_hyperplane_rank_8_direct/semantics.md) | [Reordering](../../lean/C_6_2/local_hyperplane_profiles/Reordering.lean), [finite certificate](../../lean/C_6_2/local_hyperplane_rank_8_direct/Finite.lean), [closed H theorem](../../lean/C_6_2/local_hyperplane_rank_8_direct/LowerBound.lean) |
| B lower bound, exact CRT transport and group counts | [Full proof](../../proofs/C_6_2/rank_12_lower_bound/proof.md), [semantics](../../lean/C_6_2/rank_12_lower_bound/semantics.md) | [Wrapper](../../lean/C_6_2/rank_12_lower_bound/Wrapper.lean), [Local](../../lean/C_6_2/rank_12_lower_bound/Local.lean), [CRT](../../lean/C_6_2/rank_12_lower_bound/CRT.lean), [Transport](../../lean/C_6_2/rank_12_lower_bound/Transport.lean), [Counts](../../lean/C_6_2/rank_12_lower_bound/Counts.lean), [Final](../../lean/C_6_2/rank_12_lower_bound/Final.lean) |
| Exact rank-twelve witness | [Upper proof](../../proofs/C_6_2/rank_12_upper_bound/proof.md), [semantics](../../lean/C_6_2/rank_12_upper_bound/semantics.md) | [Actual-field witness](../../lean/C_6_2/rank_12_upper_bound/F2Witness.lean) |
| Every incremental Boolean constraint | [Sorting](../../lean/C_6_2/summand_sorting/semantics.md), [output support](../../lean/C_6_2/pure_crt_output_constraints/semantics.md), [count proof](../../proofs/C_6_2/crt_support_cardinality_packet/proof.md), [count semantics](../../lean/C_6_2/crt_support_cardinality_packet/semantics.md) | [Comparator](../../lean/C_6_2/summand_sorting/Comparator.lean), [Output](../../lean/C_6_2/pure_crt_output_constraints/Output.lean), [Clauses](../../lean/C_6_2/crt_support_cardinality_packet/Clauses.lean), [Link](../../lean/C_6_2/crt_support_cardinality_packet/Link.lean) |

The checked environment is Lean 4.34.1 (commit
`5045d0056413266e57c625dcd7c365b10e377c52`) with mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`, and CaDiCaL 3.0.1 at revision
`c60730422e758ef1cebe7aeddf2dda31c996bf04`. The C++ compiler is recorded in
[environment.json](rank11/environment.json). The fresh
[base source/artifact audit](rank11/base_artifact_verification.json),
[earlier constraint audit](rank11/constraint_formal_verification.json),
[Agent 3 closed-chain audit](../../lean/C_6_2/rank_12_lower_bound/verification.json),
and [final root audit](rank11/final_formal_verification.json) bind the exact
sources, checked artifacts, commands, tool versions and axiom output.
The [final binding review](rank11/final_binding_review.json) matches all 49
public Lean sources and their compiled objects to successful checks and
records the normal-only protocol review of all twenty production logs.
Auxiliary results are recorded separately for
[H requiring at least eight terms](local_hyperplane_rank_8_direct/RESULT.md)
and [the native local factor having exact rank nine](local_rank_9/RESULT.md).

Provide that Lean toolchain and a mathlib checkout at the stated revision,
including its dependency build artifacts. Lean binaries are available from
the [official 4.34.1 release](https://github.com/leanprover/lean4/releases/tag/v4.34.1).
Clone `https://github.com/leanprover-community/mathlib4.git`, check out
`d13f23b723b8a846827a245b89c10fc7d3f11612`, and run
`/path/to/lean-4.34.1/bin/lake exe cache get` from that checkout to obtain
the pinned library and dependency artifacts, as described in the
[pinned mathlib README](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/README.md).
The public verifier builds repository modules into
`.work/agent1/formalizations/olean` and sets `LEAN_PATH` to that output,
mathlib's `.lake/build/lib/lean`, and each dependency's matching build path.
It does not require the ignored Agent 3 launcher or preexisting project
`.olean` files. From the repository root, a fresh
mathematical verification can be run as follows (replace the tool paths):

```sh
python3 code/C_6_2/verify_formalizations.py \
  --lean /path/to/lean-4.34.1/bin/lean \
  --mathlib /path/to/mathlib \
  --recorded results/C_6_2/rank11/status.json \
  --extra rank_12_lower_bound/LocalUpper.lean \
  --output .work/repeated_formal_verification.json
python3 proofs/C_6_2/rank_12_upper_bound/verify.py
python3 proofs/C_6_2/local_hyperplane_rank_8_direct/verify.py
python3 proofs/C_6_2/local_hyperplane_rank_8_direct/agent2_columnspace_audit.py
python3 proofs/C_6_2/crt_support_cardinality_packet/verify.py
```

With `CADICAL_DIR` set to the stated CaDiCaL checkout containing its built
static library, regenerate the exact packet bytes and rerun independent
clausal verification:

```sh
export CADICAL_DIR=/path/to/cadical
python3 code/C_6_2/reproduce_constraints.py
bash code/C_6_2/build_replay.sh
python3 code/C_6_2/stream_verify.py \
  --packets .work/agent1/reproduced_packets \
  --output .work/repeated_independent_replay.json
```

The retained manifest's packet hashes must match reproduction. A successful
replay reports `UNSAT_INDEPENDENT_RUP_RAM_CHECKED`; its freshly generated
proof stays entirely in RAM. An external observer can repeat the
[checker calibration](rank11/ram_checker_calibration.json) with
`python3 code/C_6_2/stream_verify.py --calibrate-checker` and read the
[independent checker source review](rank11/ram_checker_review.md).

Lean verifies the mathematical statements about actual ZMod2 coefficient
equations and the AdjoinRoot quotient F2[x]/(x^6-1), including the genuine
power basis and completeness of linear-form coordinates. Printed final
axiom dependencies are restricted to standard propext, Classical.choice and
Quot.sound. No sorry, custom rank axiom or native_decide is used.

Lean compiler/kernel and imported mathlib artifacts remain trusted. The
Python variable-numbering and clause assembly, C++ executables, compiler and
operating system also remain implementation trust boundaries; the source
review, exact finite encoding checks, independent witness checks and separate
RUP replay address these boundaries without claiming the whole executable
has been proved in Lean. Source/olean hashes and timestamps make the exact
checked snapshot reviewable. The proof checker can be rerun from generated
clauses; a stored clausal proof is neither provided nor required.

The detailed run record is [rank11/result.md](rank11/result.md), with exact
packet hashes and worker history in [status.json](rank11/status.json).
Unused, unformalized exploratory arguments are retained locally in `.work`
and are not premises of this certified result. Literature artifacts are
retained only as permitted by their respective licenses.

The [complete manual review](rank11/manual_review.md) covers the mathematical
semantics, finite proof data, source/artifact bindings, independent proof
checker, final solver result, licenses and documentation links. The C_6_2
result is fully formalized, verified and ready for the human user to commit
and push. README.md is unchanged; no agent committed or pushed.
WAN-CHAN next studies T6(2) = F2[x]/(x^6), following ALGEBRAS.md.
