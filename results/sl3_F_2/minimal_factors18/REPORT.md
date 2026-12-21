# Admitted nonzero-factor constraints for length18

All54 nonzero-factor clauses are admitted as necessary conditions for an
ordinary18-term decomposition of the actual sl3(F2) bracket. They add no
variables. The certified interval remains18–19; this is a consequence of the
completed lower18 proof, not a further rank improvement.

The [complete Lean semantics](../../../lean/sl3_F_2/minimal_factors18/README.md)
prove that deleting a zero term contradicts lower18, and construct a single
sorted assignment satisfying the full tensor CNF and all54 raw clauses.
The unconditional check imports the certified lower18 theorem in RAM. Its
[audit](../../../lean/sl3_F_2/minimal_factors18/verification.json) ran from
2026-10-13 20:40:50.685501 through20:41:17.273416 UTC, in26.588 seconds,
with both compilation exits0 and no sorryAx. Lean emitted every clause;
the emitted list equals the frozen Python packet exactly.

The [parent admission audit](parent_admission.json) independently checks the
source hashes, complete axiom lists, packet hash and all54 clauses. It also
regenerates the entire augmented CNF. At admission20:43:30.940794 UTC, the
formula had231,829 variables and686,713 clauses, SHA-256
`e2e0f3125952f28df54f7c6214cbdac3330aded286ee896ff8aa1b657fd7886d`.
The packet uses only raw DIMACS variables1–432 and permits repeated factors.

The existing seed2 and seed1 searches accepted the packet at20:43:42.227560
and20:43:45.715629 UTC respectively, reaching epoch2 without a restart.
Their solver/checker PIDs remain913487/913486 and1036532/1036531. The first
search's older controller still reports its original base hash under
cnf_sha256; the parent audit supplies the complete current formula hash.
Both use independently authenticated proof streams in RAM. No completion
result is asserted here.

The original seed0 completed its two-hour limit before this admission as
UNKNOWN_TIMEOUT; it received no new constraints after stopping. A new seed3
search begins from the full admitted formula and retains future packets
without restarts. Its live state is recorded separately under tensor_cnf_tau.
