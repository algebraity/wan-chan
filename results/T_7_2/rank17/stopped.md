# T_7(2) search stopped without a certified conclusion

The ordinary length-seventeen CaDiCaL run stopped at
2026-10-13T03:27:49.129605+00:00 through the controller's existing
stop protocol. All twenty solver processes exited with code zero,
and the controller exited. The final status is `UNKNOWN_STOPPED`.
No verified SAT or UNSAT conclusion was obtained.

The run began at 2026-10-12T04:36:58.460552+00:00 and lasted
82,250.669 seconds, approximately 22 hours 51 minutes. Its final
input has 12,645 variables and 177,112 clauses. Exactly ten verified
constraint packets were applied; the last was the
[alternating-output coupling](coupling_injection.md).
The ordered final DIMACS SHA-256 is
`0f2ca767c299af651042c8752606d511994c536328d229af8f98b6d96e251ea0`.

The [machine record](status.json) and [run record](result.md) retain
the actual times, counts, verification state and applied artifact
commitments. The [independent ten-packet input review](ram_replay_prefix_ten.md)
authenticates every ordered original clause and complete serialized input.
All mathematical proofs, constraint certificates and run records are
retained. Derived CaDiCaL proof clauses were consumed only in RAM.

The search is stopped pending stronger analytic constraints.
The verified bounds for the full tensor remain
`16 ≤ R(T_7(2)) ≤ 18`; see the [complete mathematical summary](../SUMMARY.md).
The stopped run establishes no additional rank bound.
