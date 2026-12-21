# Prepared shared live13 and weight8 constraints

This packet is **not admitted**. The certified ordinary tensor-rank interval
remains18–19. Complete Lean proofs of the new mathematical premises and their
actual-tensor-to-CNF composition are required before admission.

The [emitter](../../../code/sl3_F_2/shared_capacity18_floor13.py) preserves the
first541,809 clauses of the [stronger shared packet](../shared_capacity18_stronger/README.md):
539,946 pencil clauses,1,128 common-radical pair exclusions,147 binary rank-four
pair exclusions, and588 mixed pair exclusions. It replaces only the prepared
plane tail, retaining every original frozen packet.

For each of three modes and eight planes, in mode-major order, it allocates
18 OR gates and a threshold13 counter for the plane-live count. These circuits
add4,176 variables and8,352 clauses. The packet then asserts24 positive live13
units, followed by72 positive weight8 units in mode-major, ascending-direction
order. The [analytic proof](../plane65_capacity13_18/README.md) identifies the
24 directions and explains the scope: at most18 terms over F2, with zero and
repeated factors permitted.

The complete packet starts at variable231,829 and adds146,184 variables and
550,257 clauses. Its proposed combined formula would have378,013 variables
and1,236,970 clauses. The [preparation record](preparation.json) pins the source,
finite data and packet hashes. Its packet SHA256 is
`22b59aafd41f51ea9d9325f5c8717e821aa728554723681ec9b2d428803280e7`.

A known D19 coordinate control passed every clause in1.162 seconds, from
2026-10-13 21:11:14.222798 to21:11:15.417550 UTC, with156,639 variables and
574,560 clauses. This checks the emission on a compatible known witness;
the new inequalities are asserted universally only at length at most18.

The [independent emission audit](verify_emission.py) regenerates the packet,
checks every source hash, compares the retained stronger prefix exactly,
and checks the96 final units against actual builder-returned counter rows.
It also confirms every auxiliary literal is newly allocated relative to the
current admitted formula. Its [record](emission_verification.json) reports a
passed emission audit, with mathematical Lean composition still pending.

```sh
python3 code/sl3_F_2/shared_capacity18_floor13.py --out .work/sl3_F_2/shared_capacity18_floor13_packet.json --control
python3 proofs/sl3_F_2/shared_capacity18_floor13/verify_emission.py
```

The admitted manifest still contains only the previously proved plane and
minimal-factor packets. Neither this preparation nor its positive control
establishes a global lower bound of19.
