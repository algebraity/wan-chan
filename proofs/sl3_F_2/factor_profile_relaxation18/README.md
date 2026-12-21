# Necessary-condition subformula

The full six-stage formula has an unconditional actual-model theorem and
an exact full DIMACS audit in
[two_eights_capacity18](../../../lean/sl3_F_2/two_eights_capacity18/README.md).
Every ordinary 18-term actual decomposition admits its full Boolean model
after the permitted term ordering.

The first 66,432 clauses are exactly the tensor coefficient equations and
their AND/XOR definitions. The
[relaxation driver](../../../code/sl3_F_2/factor_profile_relaxation18.py)
independently reconstructs that prefix and compares it with the full encoder.
It authenticates every admitted packet and the complete full formula hash
before deleting the prefix. All remaining clauses stay in the same order
with unchanged variable names. The relaxation has 552,517 declared variables
and 1,599,562 clauses.

An assignment satisfying a CNF satisfies every subformula obtained by
deleting clauses. Thus the same actual model satisfies this relaxation.
A verified negative could exclude rank 18 after the exact subset and proof
checker are instantiated in Lean. A positive merely supplies a profile
satisfying the recorded necessary constraints; the driver checks all 512
actual tensor coefficients separately to distinguish it from a witness.

No new mathematical premise or speculative constraint is added. Proof
histories are retained in RAM only. The certified rank remains 18–19 until
the necessary complete verification is done.
