# Published ordinary interval sixteen to seventeen for P_6(2)

The reviewed primary literature reports ordinary tensor rank **16–17** for full multiplication of two degree-less-than-six polynomials over F2. This is the 6×6×11 tensor with every output coefficient of degrees zero through ten, and independently arbitrary input forms. Exact rank remains unresolved by this literature record.

Wang's version-11 [Theorem 2 and Table 1](https://arxiv.org/html/2603.07280v11) state ordinary lower sixteen and upper seventeen. The [local source notes](../../../references/P_6_2/wang_2026/notes.md) distinguish the manuscript from its separately MIT-licensed author certificate. Neither the outside lower assertion nor the author's certificate is a correctness premise for an injected search constraint. The [Montgomery attribution](../../../references/P_6_2/montgomery_2005/notes.md) supplies historical upper-bound context; its full paper body has not been retrieved.

Barbulescu--Detrey--Estibals--Zimmermann's [2012 primary Table 1](../../../references/P_6_2/barbulescu_detrey_estibals_zimmermann_2012/notes.md) reports symmetric length-seventeen formulas. Such formulas give ordinary upper seventeen; its symmetric restriction proves no ordinary lower seventeen. The unrestricted generator row reports exclusion at length fourteen, with no ordinary sixteen exclusion claimed there.

The repository separately has an [independently checked literal ordinary upper seventeen](../rank_17_upper_bound/result.md) with genuine full-polynomial semantics. Its correctness follows from the actual literal coefficient identities in Lean, without trusting an author's search or extraction routine. New lower-bound support/count arguments retain their own complete analytic proof and required Lean closure.

This is a literature review, so CDCL start/stop times, variables and clauses are not applicable; [result.json](result.json) uses null values. The [rank-sixteen search](../rank16/result.md) records its own events and verification boundaries. This bounded review claims no universal historical priority or absence of every other publication. No commit or push was made.
