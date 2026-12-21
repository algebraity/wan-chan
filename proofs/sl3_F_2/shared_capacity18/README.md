# Prepared shared capacity constraints for length18

This combined packet is **not admitted**. It awaits all mathematical and
exact tensor-to-CNF Lean proofs. It prepares the universal constraints now
being developed toward excluding rank18; the certified interval remains18–19.

The [emitter](../../../code/sl3_F_2/shared_capacity18.py) retains the frozen
[pencil prefix](../pencil_capacity18/README.md) and shares its evaluation and
threshold literals across the new deductions. This matters because the live
controller permits raw inputs and newly allocated auxiliary variables; all
constraints sharing these counters must be admitted together.

The emission order is fixed:

1. All539,946 pencil clauses for10,795 planes and three modes.
2. The1,128 [tight-cluster exclusions](../centralizer_tight_clusters18/README.md),
   including the618 old pointwise and510 additional pairs.
3. All147 [rank-four clauses](../cross_mode_rank4_18/README.md), in high-mode
   order0,1,2 for each of49 directions.
4. All588 [mixed rank-four/rank-six clauses](../mixed_centralizer_tight18/README.md).
5. Fresh OR/counter11 circuits for all24 plane65 mode/plane counts:
   3,864 new variables and7,728 clauses, in mode-major order.
6. All24 positive pair clauses demanding at least one mode's plane-live
   count be11 or greater.

Starting at variable231,829, the packet adds145,872 variables and549,561
clauses. With the already admitted plane/minimal-factor formula, the proposed
total would be377,701 variables and1,236,274 clauses. No existing frozen
packet or admitted manifest prefix has been changed.

[preparation.json](preparation.json) records exact hashes. An actual D19 raw
coordinate circuit control passed every one of573,768 clauses in0.710 seconds,
from2026-10-13 20:53:25.200205 to20:53:25.942360 UTC, with156,279 variables.
The mixed inequality is stated for18 terms; this19-term control checks the
emitter against a known compatible witness and makes no general19 claim.

The [independent layout audit](verify_layout.py) records each actual evaluation
literal list and entire final counter row returned by the frozen pencil
builder. It compares all765 direction tables for both18 and19 slots with
the allocation-size calculation, and checks the pencil prefix byte for byte.

Regenerate the prepared packet and control with:

```sh
python3 code/sl3_F_2/shared_capacity18.py --out .work/sl3_F_2/shared_capacity18_packet.json --control
python3 proofs/sl3_F_2/shared_capacity18/verify_layout.py
```

Agent3 must supply one canonical sorted actual-tensor model satisfying the
entire appended state and an exact Lean emission comparison before Agent1
admits this packet. Successful preparation and positive controls are not a
rank19 proof.
