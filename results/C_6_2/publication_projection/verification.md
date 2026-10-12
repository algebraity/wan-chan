The public search and calibration manifests retain the mathematical problem,
start and stop times, variable and clause counts, constraint and source hashes,
verification outcomes, decisive seed and epoch, and aggregate search statistics.
Process identifiers, CPU assignments and individual operational status tables
have been removed. The decisive seed is the index passed to CaDiCaL in
[search.py](../../../code/C_6_2/search.py).

[The verification record](verification.json) distinguishes each historical
whole-file commitment from the current publication digest. For each JSON
manifest, it also records a canonical mathematical digest that agrees between
the historical value and its publication projection. The reproducible
[projection checker](../../../code/C_6_2/publication_projection.py) compares an
original JSON manifest with its public projection and checks exact equality of
all retained data. Exact originals are retained in private scratch storage.
Historical verification records retain their original bytes and digests.

The changes preserve the result: ordinary tensor rank is 12. The Lean sources,
formal verification records, independent RAM refutation, explicit upper
witness, and their verification boundaries are unchanged. Removing operational
metadata supplies no new mathematical premise and requires no new refutation.
