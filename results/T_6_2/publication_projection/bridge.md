The public [search manifest](../rank13/status.json) preserves the completed
ordinary rank-thirteen search's timing, all eight constraint packets, source
hashes, final counts, verification outcome, decisive seed and epoch, and
aggregate statistics. Process identifiers, CPU assignments and individual
operational status tables are retained only in private scratch storage.
The legacy integer `decisive_worker` is the CaDiCaL seed index; it is retained
alongside `decisive_seed` for replay compatibility.

[The additive bridge](bridge.json) distinguishes the historical raw digest
recorded in the unchanged [initial replay](../rank13/independent_verification.json)
and [accepted independent replay](../rank13/independent_ram_verification.json)
from the current public manifest digest. Those historical commitments refer
to the exact privately archived original bytes. They do not claim that the
new publication bytes have the old whole-file hash. The bridge also binds an
equal canonical mathematical digest for both JSON values and records exact
reconstruction of the original 11,028-variable, 207,651-clause input.

[The projection checker](../../../code/C_6_2/publication_projection.py) and
[bridge checker](../../../code/T_6_2/verify_publication_projection.py) reproduce
the comparison and authenticate the unchanged historical audit files.
[The verification record](verification.json) reports these checks. It makes
no new compiler or UNSAT-replay claim. The independently verified lower
bound and Lean-checked upper witness still establish ordinary rank 14;
the distinction between the external refutation and conditional Lean rank
bridge remains as stated in the [final audit](../rank13/final_manual_audit.json).
