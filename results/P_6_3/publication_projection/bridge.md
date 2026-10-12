The historical search and completed certification manifests now publish
their mathematical records without process identifiers, CPU assignments,
individual operational status tables, or raw protocol lines. Search timing,
constraint and source hashes, variable and clause counts, aggregate
statistics, and the certification's decisive seed and epoch are preserved.
The legacy `decisive_worker` integer is a reproducible CaDiCaL seed index;
it remains alongside `decisive_seed` for the unchanged replay reader.

[The additive bridge](bridge.json) authenticates each current public digest
separately from the old whole-file commitments in the unchanged
[final manual audit](../rank_15_certification/final_manual_audit.json) and
[independent RAM verification](../rank14_certification/independent_ram_verification.json).
Old commitments still identify exact privately archived original bytes.
For JSON records, the canonical mathematical digest is identical before
and after projection. The listed prose changes remove operational details
or add this publication link; mathematical claims and evidence remain intact.
The earlier repository inventory remains a historical snapshot.

The projected manifests reconstruct the exact ordered inputs: 35,010
variables and 155,163 clauses for the superseded six-packet search, and
35,122 variables and 162,485 clauses for the seven-packet certificate.
The former retains no terminal result and has unknown exact stop time.
The latter retains its verified UNSAT outcome. Removing operational data
does not infer a conclusion from the unfinished search.

[The projection checker](../../../code/C_6_2/publication_projection.py) and
[bridge checker](../../../code/T_6_2/verify_publication_projection.py) authenticate
the public mathematical values and all listed unchanged historical audits.
[The verification record](verification.json) checks exact comparison with
the private originals. No Lean source, formal audit, rank witness, emitter,
or independent refutation was changed, and no new compiler or solver replay
was needed for this projection. The [completed result](../rank_15_certification/result.md)
still establishes ordinary rank 15 with its original verification boundaries.
