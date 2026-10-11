# Reproducing the P_6(3) decision problem

This is ordinary full polynomial multiplication over F3, with independently
arbitrary six-coordinate input factors and eleven-coordinate output factors.
The rank14 problem includes zero and repeated terms. A verified UNSAT result
excludes every ordinary rank at most fourteen by zero-padding; a SAT result
supplies a formula that still needs its own formal witness and lower bound.
The historical twenty-worker search retained no terminal conclusion. Its
recorded controller and workers were absent at the recorded
[process observation](process_observation.json); its exact stop time is
unknown. The [completed rank-fifteen certification](../SUMMARY.md) supplies
the unconditional Lean lower bound and a separate fresh CDCL certificate.

## Mathematical and executable interfaces

Read the [complete baseline semantics](../../../lean/P_6_3/encoding_semantics/semantics.md)
and [root formal audit](base_complete_formal_verification.json). The latter
freshly compiled the final Complete/ZeroPadding bridges and first packet;
older source/object compilations were explicitly authenticated by hashes.
Every theorem uses only Lean's standard logical axioms. For entirely fresh
checking with no compilation reuse, run from the repository root:

```sh
python3 code/P_6_3/verify_formalizations.py \
  --extra P_6_3/encoding_semantics/Complete.lean \
  --extra P_6_3/rank_15_upper_bound/Witness.lean \
  --recorded results/P_6_3/rank14/status.json \
  --output .work/agent1/P_6_3/fresh_review.json
python3 code/P_6_3/audit_encoding.py
python3 code/P_6_3/audit_projective_normalization.py
python3 code/P_6_3/audit_four_evaluations.py
python3 code/P_6_3/audit_tail_sorting.py
python3 code/P_6_3/audit_monomial_input_tail_support.py
python3 code/P_6_3/audit_endpoint_plane_tail_support.py
python3 code/P_6_3/audit_adjacent_tail_distinctness.py
```

Defaults use the pinned local Lean4.34.1 binary and mathlib revision recorded
in the audit; `--lean` and `--mathlib` can supply another matching installation.
Lean proves the actual polynomial object, ordinary coordinate completeness,
true ternary arithmetic, full auxiliary extension and packet normalization.
The executable audits compare the actual integer allocation and complete
ordered clause lists to these indexed mathematical circuits.

The sixth applied packet is [adjacent tail distinctness](../../../proofs/P_6_3/adjacent_tail_distinctness/proof.md).
Its [complete Lean theorem](../../../lean/P_6_3/adjacent_tail_distinctness/Complete.lean)
proves that the identical existing five-packet assignment satisfies the
3,276 additional primary-only clauses. All 364 actual compact kernel support
bounds and annihilation equations are closed. The [independent final check](adjacent_tail_distinctness_formal_verification.json)
and [manual approval](adjacent_tail_distinctness_manual_audit.json) distinguish
fresh final theorem checks from authenticated numerical leaf checks.
The [literal audit](../../../lean/P_6_3/adjacent_tail_distinctness/emitter_audit.json)
compares the exact retained Lean digit table, every ordered clause and all
531,441 possible pairs of one-hot rows. It adds no variables. All twenty
original workers acknowledged epoch six, as recorded in the
[process and input provenance](epoch6_constraint_application.json);
the resulting input has 35,010 variables and 155,163 clauses. This necessary
constraint alone makes no exact tensor-rank claim.

## Authenticating original clauses

```sh
python3 code/P_6_3/reconstruct.py \
  --manifest results/P_6_3/rank14/status.json \
  --packets .work/agent1/P_6_3/packets \
  --output .work/agent1/P_6_3/reconstruction.json
```

The optional `--packets` checks retained private originals byte for byte.
Without it, the public reviewed generators reconstruct them and verify the
recorded packet hashes. `--write-packets .work/...` may reproduce originals
for a separate run. No generated input or derived clausal proof belongs in
the public repository. Future approved packets will acquire explicit
reconstruction branches; an unknown packet is rejected.

## Independent RAM-only UNSAT replay

After a decisive UNSAT result and termination of the original portfolio:

```sh
bash code/P_6_3/build_replay.sh
python3 code/P_6_3/stream_verify.py \
  --manifest results/P_6_3/rank14/status.json \
  --seconds 0 \
  --output .work/agent1/P_6_3/independent_verification.json
```

The isolated build links the frozen generic replay driver from T_6_2 against
CaDiCaL3.0.1 and separately builds the C_6_2 RUP checker, which does not link
CaDiCaL. The replay driver accepts zero for an unlimited run. Authentic
original clauses live in a sealed memfd; derived proof events travel directly
through an anonymous pipe to the independent checker. Python captures only
ordinary statistics. Core dumps are disabled; solver diagnostics are retained
only as byte counts and hashes. Acceptance requires both solver result20 and
the independent checker's verified global empty clause. The replay reconstructs
the exact decisive epoch and defaults to the decisive worker's seed.

The separate final certificate has manual review and a summary linking the
actual mathematical proofs and these implementation boundaries. An external
RUP check is not an unconditional Lean proof term for numeric CNF UNSAT.

## Continuous portfolio and startup provenance

The original twenty CaDiCaL processes began at the UTC time in
[status.json](status.json), with no global time limit. Verified additions are
sent to those same workers without replacing or restarting them. For a new
separate portfolio, publish its first packet only after all baseline loading
acknowledgments have completed and a solve interval has started. The original
startup overlapped baseline acknowledgments with its first addition and queued
duplicate solve commands. Agent1 cooperatively drained those commands while
temporarily pausing the controller, then resumed all original solver processes.
[The maintenance record](startup_protocol_maintenance.json) contains the exact
PIDs, times and ordinary protocol acknowledgments; no solver was restarted.

Controls and ordinary worker logs remain private in `.work/agent1/P_6_3`.
Do not start additional solver threads alongside a running twenty-worker
portfolio. This historical portfolio is no longer present. The separate
one-worker certificate is reproduced by
[certify_rank14.py](../../../code/P_6_3/certify_rank14.py); its completed
replay and final mathematical proof are linked in the
[P_6_3 summary](../SUMMARY.md). Earlier certified targets are unchanged.
