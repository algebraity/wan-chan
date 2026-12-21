# Independent lifetime for the two search evidence streams

The read-only external keeper now retains all eight original anonymous RAM
inodes: compressed proof, authenticated axioms, solver log and checker log
for each original search. Its immutable [launch record](search_evidence_keeper_launch.json),
[independent source and descriptor review](INDEPENDENT_SEARCH_EVIDENCE_KEEPER_REVIEW.md)
and [root observation](root_keeper_observation_0806.json) authenticate the
running keeper and original inodes. No search was restarted or signalled.

Reading the frozen controller and capture sources revealed that the
non-UNSAT cleanup path closes the original compressed-proof descriptor.
The separate [keeper](../../../code/sl3_F_2/retain_search_memfds.py) supplies
an independent lifetime through that cleanup. It uses read-only references
to the same inodes, leaves the capture positions untouched, and holds them
until explicit release. Its observation loop catches observation failures
without dropping the retained references. The live keeper is PID 3058159,
start tick 192950819; its release marker must remain absent.

The first launch attempt rejected the gzip writer's duplicate descriptor
before creating a launch record. The corrected selection authenticated
that all matching descriptors referred to the same inode and chose the
smallest descriptor. The failed prelaunch source and observation remain
preserved in scratch; the successfully launched source is frozen.

The independent review checked all eight read-only descriptors at position
zero and hashed both complete epoch-twenty formula bodies. Root checked its
seven immutable pins and the live inode continuity without repeating the
body hashing. The [dynamic observation](search_evidence_keeper_status.json)
records ongoing sizes and original process identities. This establishes
retention while the keeper lives. It does not validate a terminal proof,
gzip footer, LRAT replay or Lean certificate, and implies no new rank bound.
