# Prepared nonzero-factor clauses for minimal length 18

This packet is now **proved and admitted**. Its required unconditional lower
bound18 and actual18-term minimality/CNF semantics have been checked in Lean.
The [admission report](../../../results/sl3_F_2/minimal_factors18/REPORT.md)
records the exact clause comparison and injection. The certified interval is18–19.

Under that premise, a zero factor gives a zero rank-one summand.
Removing that summand would yield a decomposition of length at most 17,
contradicting the premise. Thus every factor of every term must be nonzero.
The [complete analytic argument](../minimal_factors18/README.md) records this
conditional deduction and its exact raw-bit clause interpretation.

The [prepared emitter](../../../code/sl3_F_2/nonzero18.py) adds one positive
eight-literal clause for each factor of each of the 18 summands. It uses
only raw variables 1–432, allocates no variables and adds 54 clauses. The
initial variable limit is 231,829, after the already admitted plane packet.
The frozen packet bytes retain their preparation metadata; the append-only
admitted manifest and linked report record its current admission status.

[preparation.json](preparation.json) records the packet hash and direct
circuit controls: all 57 corresponding clauses pass on D19 and all 60 pass
on D20 after converting their output factors to trace covectors. These are
controls of the raw-bit convention, not a proof of the length-18 premise.

Regenerate with:

```sh
python3 code/sl3_F_2/nonzero18.py --out .work/sl3_F_2/nonzero_packet18.json
```

The [precise minimality theorem and sorted encoder bridge](../../../lean/sl3_F_2/minimal_factors18/README.md)
were supplied by Agent3 and unconditionally instantiated before admission.
