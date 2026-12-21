# Supplementary seeds23/24 and keeper metadata review

PASS at2026-10-16 17:02:15UTC. Seeds23 and24 were both RUNNING at epoch21
with the same original controller/solver/checker identities recorded in the
authenticated baseline. Keeper476313/start196194329 retains all eight new
anonymous files by their original device/inode pairs. Every retained
descriptor is read-only and its position remains zero.

The separate audit source is
[verify_search_evidence_keeper_1655_20261016.py](../../../code/sl3_F_2/verify_search_evidence_keeper_1655_20261016.py),
SHA256 `a08db96a47ed74a96ee8682ce1327a42a60eae058a9bc3f9afbcfc3f9d592d05`.
Its complete receipt is
[independent_search_evidence_keeper_1655_audit.json](independent_search_evidence_keeper_1655_audit.json),
SHA256 `067db8d1bb9b02b571dd6a4a71911df2e3fb1235c489eedc1522e2be046d2c69`.
The run took0.151371 seconds and stdout equals the full receipt.

I read the fresh launcher, unchanged cached RAM driver, terminal-metadata
producer, baseline-authentication producer and unchanged keeper source.
The launcher is pinned as
`3b716d7e8e13706e31f6cfa9dcfb708aa630b7e5b2613dc0a09528ba9773975e`;
the keeper source remains exactly
`fbaffab712f440729268f280a2c31d2d5269d9e87005c9d58845a0194bd6f0c1`.
Both launch records authenticate the same five driver/helper source pins.
The controller command lines are the fresh launcher with seed23 or24. Solver
and checker CPUs are respectively24/25 and16/17, as recorded. Their process
start ticks match baseline and keeper launch metadata exactly.

The fresh per-seed STRICT executable paths are distinct from each other and
the historical shared executable. The launcher sets that module-level path
before calling the unchanged driver's main, and the driver's compilation
uses that path. The two new executables exist and are executable. This
source-level isolation prevents that compilation destination from overwriting
the old path; the old executable body was not reread or rehashed here.

The manifest remains byte-identical SHA256
`40b4d3219fdb435531641f5e96db7571697c56f263719572fa928223ae68703b`,
with21 admitted entries. Both new searches report1,282,879 variables,
3,513,931 clauses and full-formula SHA256
`a67c0f7b559a8f4e30a4fa6fde48cf2f0aef73e2681e7ae7bbc225da48bebc03`.
That hash is inherited from the authenticated baseline
`d980f640a0c6515fce7f5c3c3683e605c352c3f98ad0b3c8ef6a746e25c78b99`,
whose producer source was authenticated and read. This metadata-only audit
does not recompute the formula or anonymous axiom body. The axiom file sizes
remain78,040,933 bytes; the full formula includes its separate CNF header.

The immutable new keeper launch is
`4fe37759ed0b7f0b58dd30cc9e7ce5691d11a4408171203b852947707e6f02ef`.
Its exact baseline/out/status/release/seeds arguments match the live keeper
command line. All eight retained role names, descriptor flags, positions,
inodes and original controller references were checked via proc metadata
and stat; growing byte sizes are observations only. The release markers
remain absent.

The terminal seed21/22 report
`f8e3b5540d8ccb8ff4fee0fcdcf80493179a79c559a736b81ee2861e7e7454bf`
matches both immutable terminal status/event records. Each authoritative
result is UNKNOWN_TIMEOUT after its four-hour budget, with no decomposition
and no global rank claim. All six original21/22 identities have exited;
the new searches are fresh supplementary runs, not restarts of those
identities. Old keepers3058159,3211092 and3946349 are still alive and retain
their24 original anonymous inodes with read-only, zero-position descriptors.
The three admitted guard RAM holders2606401,3019015 and298599 and their
manifest-referenced anonymous files remain present. No old release occurred
as part of this review.

Only source files, JSON/event metadata, proc identity/CLI/fdinfo and stat were
read. No proof, clause/axiom or solver/checker log body was opened, read,
hashed, copied or written. No compiler, process command, signal, restart,
release marker or descriptor mutation was performed. The review does not
validate a terminal UNSAT proof. Neither timeout nor ongoing search changes
the ordinary global rank interval18–19.
