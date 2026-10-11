# WAN-CHAN auxiliary local-factor rank8 pilot

Status: **UNKNOWN (pilot limit)**.

Object: F4[epsilon]/epsilon^2 over F2, basis (1,theta,epsilon,epsilon*theta), theta^2=theta+1. This is an auxiliary factor of C6(2); this pilot by itself makes no UNSAT conclusion for C6.

Started UTC: 2026-10-10T23:31:19.332015+00:00. Stopped UTC: 2026-10-10T23:32:19.470803+00:00. One single-thread CaDiCaL3.0.1 worker, seed7, 60-second pilot. 1120variables and3584clauses. Worker19 of the baseline portfolio was temporarily paused and then resumed, keeping total CaDiCaL concurrency at20 and retaining its learned clauses.

Verification: no conclusive proof or witness. All proofs are checked inline in RAM; no proof bytes saved. Source: [local_factor.py](../../../code/C_6_2/local_factor.py), [encoder](../../../code/C_6_2/encode.py), [RAM replay](../../../code/C_6_2/verify_run.py). Known9-term local formula and lifted12-term C6formula passed all64/216coefficients and256/4096products before the pilot.

A local rank-8 SAT witness lifts to an explicit C6 rank-11 witness, which must then receive independent Lean and semantic verification. A local UNSAT result requires the [pure-support theorem](../../../proofs/C_6_2/pure_crt_factor_constraints/proof.md) and the exact CRT restriction/projection bridge before drawing a C6 rank conclusion. The pilot reached neither conclusion.

To reproduce this custom tensor, use the Python API rather than the default
cyclic target of `verify_run.py`:

```bash
PYTHONPATH=code/C_6_2 python3 - <<'PY'
from local_factor import tensor
from verify_run import run
import json
print(json.dumps(run(4, 8, 7, 60, tensor=tensor()), indent=2))
PY
```

Run auxiliary solvers only when enough of the 20 authorized solver slots are
available. This command regenerates the ordinary 4×4×4 multiplication tensor
over F2 and writes no proof bytes to disk.
