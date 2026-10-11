# Exact sorted classification finite scope

[FiniteChecks.lean](FiniteChecks.lean) kernel-checks all seven original concrete table predicates: CodeLinks, IndexInverse, LookupRecovery, NormalizedLookup, ClassLinks, EvaluationIndexRecovery and LowerLinks. These bind the sorted 364 emitter rows to the actual original Compact/SameColor field rows, their inverse index permutation, all 729 lookup cases and the required support lower labels. The four evaluations are split explicitly into labels 4,5,6,7 in word order 1,243,364,455; the original SameColor evaluation sentinel 4 is not treated as an eight-class classifier.

[finite_verification.json](finite_verification.json) binds the checked source, object, unchanged-source hash and complete standard axiom report. The actual coefficient-word recovery and normalized-row completeness implications are the separately checked [Bridge.lean](Bridge.lean). These checks establish no hyperplane/pair support or tensor lower bound by themselves.
