# Geometric factor-family sampling

This is a constructive relaxation with all 512 tensor coefficient equations
removed. It retains the generic lex ordering, contraction floors and
tight/near-tight radical constraints, together with the admitted rank-18 plane
packet. By default it also requires nonzero factors as a search ansatz;
`--allow-zero-factors` removes those 54 clauses. Negative outcomes
are not unrestricted rank bounds. A model is a tensor decomposition only if
its complete reconstructed bracket tensor passes the 512-coefficient check.

The [driver](../../../code/sl3_F_2/factor_family_sampler.py) removes exactly the
initial coefficient-gate clause block from the existing generic encoder and
checks that remaining clauses reference no variable belonging to that block.
Every retained SAT model must satisfy every original clause. Solver proofs
stay in RAM and no proof history is written to disk.

The D19 positive control, with all raw factors fixed and sorted, passed in
0.864 seconds. All clauses and all 512 bracket coefficients were checked.
This control used 238,850 variables and 637,005 clauses.

Two rank-18 seed searches began on 2026-10-13 at 19:33:08.731092+00:00 and
19:33:09.193438+00:00, with seeds 0 and 2 and a 300-second limit. Both have
231,829 variables and 620,281 clauses, formula SHA-256
`ad2a51e13573b6ccbb366bc434fe73137cd262b29886afb8d67774d2276fe565`.
Their current states are [seed 0](seed0/status.json) and
[seed 2](seed2/status.json). Both ended `UNKNOWN_TIMEOUT` without a model,
at 19:38:08.801453+00:00 and 19:38:09.276101+00:00. Elapsed times were
300.035 and 300.047 seconds. Their proof checkers correctly report incomplete
verification; neither stopped run provides a refutation or rank conclusion.

The positive-control audit is [control.json](control.json).

Fixing the first family to [702](fixed_inputs/family702.json) or
[709](fixed_inputs/family709.json) gives checked geometric refutations even
though those families passed the earlier separate geometric filters. With
nonzero factors required, [702](fixed702/status.json) was refuted in 0.810
seconds and [709](fixed709/status.json) in 0.760 seconds. Each formula had
231,829 variables and 620,425 clauses; the two runs completed between
2026-10-13 20:04:48.457043 and 20:04:50.059411 UTC.

Removing all 54 nonzero-factor clauses preserves both refutations:
[702 allowing zeros](fixed702_zeros/status.json) took 22.154 seconds, from
20:05:44.363713 to 20:06:06.554358 UTC;
[709 allowing zeros](fixed709_zeros/status.json) took 19.721 seconds, from
20:05:44.564651 to 20:06:04.323152 UTC. Each formula had 231,829 variables and
620,371 clauses. All four runs exited solver 20 and checker 0 with `VERIFIED`,
and their complete proofs were streamed through RAM.

Thus these two fixed families already fail joint geometric compatibility
across modes; no tensor coefficient equations or nonzero-factor assumption
are needed for the latter two refutations. This excludes only those fixed
families and suggests stronger filters for constructive seed generation.
