# Independent read-only search evidence keeper review

The external keeper is correctly holding the eight original anonymous RAM
inodes for both original rank-eighteen searches. The independent observation
passed in **0.377313 s**. This checks retention and authenticated input bytes;
it establishes no SAT, UNSAT, completed proof replay, or new rank bound.

The audit source is
[`verify_search_evidence_keeper_20261016.py`](../../../code/sl3_F_2/verify_search_evidence_keeper_20261016.py)
(`e3e5f4879abf0b2a5160ac93708c37cb0a16cbf4dc878d5c6da6bb4bdeaba223`).
Its frozen observation is
[`independent_search_evidence_keeper_audit.json`](independent_search_evidence_keeper_audit.json)
(`83d6cdb8420e2476650007122774f950be3bde29fcd7938904ef30f9210de04d`).
The reviewed keeper source is
[`retain_search_memfds.py`](../../../code/sl3_F_2/retain_search_memfds.py)
(`a6f26ec4aa769b88a457bc446add2a71bbaf50ff85ad29e337fae9817b9ff40f`).

## What was independently checked

The launch record and its exact epoch-twenty baseline were authenticated
before and after inspection. The keeper remains PID 3058159 with start tick
192950819. Both original controllers, solvers, and checkers have the exact
baseline PIDs and start ticks; both search statuses remain RUNNING at epoch
20, with 1,235,953 variables and 3,401,743 clauses.

For each search, the compressed proof, authenticated axiom body, solver log,
and checker log in the keeper have precisely the same device and inode as
the corresponding original controller descriptors. The eight inodes are
distinct. Each keeper descriptor has access mode `O_RDONLY`, position zero,
and the expected anonymous memfd name. Proof headers are gzip headers and
file sizes are at least their launch sizes. Both complete axiom bodies were
hashed incrementally with the exact DIMACS header: each is 75,343,287 body
bytes and gives full formula SHA-256
`8b1ad88603291b17f14b4ceb9826b10b7a3fb970d63cc52e08851573a7ca7de1`.

The auditor used separate read-only handles and `pread`; its handles and
the keeper descriptors stayed at position zero. No proof or clause bytes
were persisted. Only metadata and digests appear in the observation. No
process was signalled, no solver command was sent, and no release marker
was created, modified, or removed.

## Source semantics and limits

I read the complete keeper and its small imported `ram_cdcl` dependency.
The keeper opens existing `/proc/PID/fd/N` paths read-only, authenticates
their inodes and the full formula, and holds its own references. It neither
duplicates proof contents into another file nor depends on the original
controller staying alive. The matching duplicate gzip descriptors in one
controller are checked to refer to a single inode before choosing the
smallest descriptor number; the writer's shared position is untouched.
The ongoing observation loop changes metadata only, and observation errors
are caught while all retained descriptors remain open. This provides the
missing external lifetime for the non-UNSAT cleanup path in
`RetainedRoot.close`, which otherwise calls `CapturedRoot.close` and closes
the original proof descriptor.

Retention lasts while the keeper process and its references remain alive.
The release marker is absent. A later explicit release or process exit
would close those references. This review does not claim terminal stream
integrity, a final gzip footer, normalization, LRAT verification, or Lean
certificate acceptance. Those remain separate checks after a terminal
search result. No frozen controller, search state, admission manifest,
holder, primary receipt, or launch record was changed by this review.
