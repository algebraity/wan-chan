# Constructive search with exact threshold counters

This search strengthens every sequential threshold counter with its reverse
implications, making its output bits exact. The original tensor equations and
the admitted exceptional-plane constraints are retained. The new counter
encoding has not yet received its own Lean semantic theorem. Consequently,
negative results from this search cannot establish a tensor-rank lower bound.
The certified interval is now18–19, established independently of this search.

The known D19 decomposition passed the strengthened encoding on
2026-10-13, from 19:45:03.499265 to 19:45:04.816648 UTC. Its formula had
238,850 variables and 957,439 clauses, including 250,283 reverse-counter
clauses and units fixing all factor coordinates. CaDiCaL returned SAT in
1.267 seconds. Every original clause and all 512 bracket coefficients were
checked. The compact audit is [control.json](control.json). SAT validation
uses the assignment directly; an incomplete LRAT stream on SAT is expected.

The [18-slot run](rank18/status.json) started at
2026-10-13 19:46:16.759536 UTC with 231,829 variables and 921,092 clauses,
including 234,433 reverse-counter clauses. Its formula SHA-256 is
`37c798f710392ba51c74c833c96add6649a217f6edd39c4188d6c6c613338b11`.
The run reached its original two-hour limit at21:46:29.539137 UTC as
UNKNOWN_TIMEOUT, elapsed7,212.693 seconds. The solver, checker and controller
are absent. It provides neither a witness nor a negative theorem. Its proof
stream stayed in RAM throughout.

The [driver](../../../code/sl3_F_2/strict_tensor_search.py) checks every SAT
clause, converts the trace coordinates back to the bracket, and checks all
512 coefficients. It labels any checked UNSAT result as pending encoding
semantics. The inherited formalizations are the
[generic tensor encoding](../../../lean/sl3_F_2/tensor_cnf_tau/README.md) and
[exceptional-plane packet](../../../lean/sl3_F_2/plane65_capacity18/README.md).
