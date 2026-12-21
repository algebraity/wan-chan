# Finite affine twelve-cap classification query

The certified ordinary tensor rank remains **18–19**. This query has no
tensor or physical orientation equations. It tests only a finite
classification lemma: every subset of at least twelve nonzero vectors of
F2^5 without a zero-sum triple lies in a functional-one affine hyperplane.
The full Lean semantic model and refutation replay remain pending.

The [frozen specification](../../../../proofs/sl3_F_2/affine_cap12_query/README.md)
and exact source/triple/kernel tables were checked before solving.
The [positive control](control.json) passed every CNF clause and the decoded
cardinality, sum-free and affine conditions. The main query ran from
2026-10-14T18:02:18.266094+00:00 to 2026-10-14T18:02:18.981060+00:00 with 337
variables and 768 clauses. Its outcome is UNSAT_VERIFIED,
elapsed 0.715 seconds. Exact formula and proof hashes and
RAM handles are in [query.json](query.json) and [status.json](status.json).

The [driver](../../../../code/sl3_F_2/hold_affine_cap12_ram.py) streams
independent proof checking and retains a verified negative history in RAM
for Lean replay. No proof history is written to disk. No global rank bound
or production tensor constraint follows from this classification leaf alone.


Subsequent [Lean verification and parent audit](../REPORT.md) completed the
finite leaf with one explicitly recorded native-evaluation premise. The
classification composition remains pending; no production tensor cut was
admitted from this query alone.
