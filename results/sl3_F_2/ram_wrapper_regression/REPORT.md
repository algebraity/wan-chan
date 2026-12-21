# SAT end-of-stream timing correction

The RAM verification wrapper now allows up to0.25 seconds for the solver to
publish its exit code when its proof checker exits first. On a satisfiable
formula the LRAT stream has no terminal empty clause, so an incomplete checker
can finish just before the solver reports exit10. Previously this timing could
misclassify a completed SAT control as VERIFICATION_FAILED.

SAT still requires solver exit10 and an assignment satisfying every input
clause. UNSAT still requires solver exit20, checker exit0, an explicit VERIFIED
result, and no NOT VERIFIED result. Unknown and incomplete negative streams
remain unproved. No live production search was restarted or modified.

After the change, all30 fixed-P synthetic controls passed every clause and all
512 target coefficients; see
[all_controls.json](../centralizer13_fixed_p/all_controls.json).
The [known negative regression](known_negative/status.json) also returned
verified UNSAT in0.102 seconds, from2026-10-13 21:34:26.448758 to21:34:26.557923
UTC, with3,251 variables and11,239 clauses. Its solver returned20 and checker0
with VERIFIED. It refutes only the same previously refuted fixed centralizer
ansatz and makes no new rank claim.
