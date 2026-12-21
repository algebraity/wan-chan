# Fixed-family resynthesis of 18-slot relaxation witnesses

All 28 supplied first-factor families were refuted by the full
verified trace-tensor encoding with the admitted plane constraint. Each proof
was independently checked as LRAT in RAM. This eliminates these fixed families;
it does not establish an unrestricted rank lower bound. The certified interval
remains 17–19.

The first 17 families, seeds 11–27, initially satisfied all 15,775 current one-mode cover constraints.
The exact inputs, counts, timestamps and formula hashes are in
[batch_verification.json](batch_verification.json). Every instance has 231,829
variables and 686,803 clauses: the unrestricted formula plus 144 units fixing
the first factor bits. Solver/checker times range from 0.760 to 1.463 seconds.
All solver exits are 20, all checker exits are 0, and every checker reports
`VERIFIED`. No LRAT history persists on disk.

The [driver](../../../code/sl3_F_2/upper_trace_family.py) uses the existing
[generic tensor encoding](../../../lean/sl3_F_2/tensor_cnf_tau/README.md) and
the complete [plane packet theorem](../../../lean/sl3_F_2/plane65_capacity18/README.md).
Arrays are sorted by their eight little-endian coordinate bits. Their first
factors are distinct, so this order agrees with sorting complete summands.
The full tensor coefficient equations remain present and both opposite
families are free. A separate tight-radical explanation is under review in
[the analytic proof](../../../proofs/sl3_F_2/tight_radical_orientation/README.md).

The known 19-term first family passed two positive controls. The smaller
bilinear encoding returned a decomposition in 4.767 seconds; the full generic
encoding returned one in 1.065 seconds. Every original clause and all 512
bracket coefficients were checked in both cases. Their compact audits are
[bilinear_control.json](bilinear_control.json) and
[full_control.json](full_control.json).

Four slower bilinear-only runs were stopped after the stronger encoding had
refuted their same fixed families. Those stopped runs remain unknown and have
separate stop-reason records. Three unrestricted persistent rank-18 searches
continue with their learned clauses intact.

To reproduce a family, write its recorded `trace_covectors` array under the
JSON key `lex_ordered_trace_A`, then run:

```sh
python3 code/sl3_F_2/upper_trace_family.py INPUT.json --full-tau --seconds 120 --cpu 26 --out .work/replay_family
```

Passing cover bounds alone is insufficient for a useful search seed. Further
constructive work incorporates the restrictions on opposite factors imposed
by rank-tight contractions.

Two later families, seeds 501 and 503, passed all 15,607 admitted cover bounds,
the domain dimension and Hall tests, and both homogeneous and affine tensor
span tests. They were also [refuted in the full encoding](stronger_family_verification.json),
in 0.960 and 0.961 seconds respectively, with independent RAM-LRAT checks.
Their [exact inputs](family_inputs501_503.json) remain available. These results
eliminate only those two orientations. Near-tight slice choices and constraints
on the other two modes are being examined for a shorter geometric explanation.

Nine further families, seeds 702, 709, 711, and 712–717, passed the admitted
cover, domain, Hall, tensor-span and near-tight choice filters. All nine were
also [refuted with independent RAM-LRAT verification](near_survivor_verification.json)
in 0.911–1.062 seconds. Each instance again had 231,829 variables and 686,803
clauses. The batch ran from 2026-10-13 19:49:39.907763 through
19:49:50.823910 UTC. The [fixed inputs](family_inputs702_717.json) permit exact
replay. Seven of these families had no tight slice, so tight-slice obstructions
alone do not explain these failures. These refutations eliminate only their
fixed families and do not change the certified rank interval.
