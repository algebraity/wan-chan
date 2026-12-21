# Flip graphs for ordinary tensor decomposition

Manuel Kauers and Jakob Moosbauer, *Flip Graphs for Matrix Multiplication*, arXiv:2212.01175v1 (2022), ISSAC 2023, DOI 10.1145/3597066.3597120.

Primary source: <https://arxiv.org/abs/2212.01175v1>. The downloaded unmodified preprint is [paper.pdf](paper.pdf). Its arXiv license is [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), verified from the abstract page on 2026-10-13. Attribution and the license are retained here. This review is new work; the PDF is unchanged.

## Results examined

Sections 2–3 define rank reduction, two-summand flips and plus transformations. The identities use multilinearity and therefore apply to ordinary decompositions of any three-tensor, including the sl3(F2) trace tensor and bracket tensor. Their usefulness here does not depend on matrix multiplication being the target tensor.

Proposition 3 considers a set of summands sharing one first-mode factor and having linearly dependent second-mode factors. Eliminating one dependent factor and transferring its third factor to the other summands reduces the length. In characteristic two, if b_t = sum_{i in J} b_i and all the first factors equal a, then

    a⊗b_t⊗c_t + sum_{i in J} a⊗b_i⊗c_i
      = sum_{i in J} a⊗b_i⊗(c_i+c_t).

Zero resulting factors can be removed. This identity extends the pair-merging reduction currently implemented in `code/search/flipgraph.cpp`: the present code detects blocks of two equal factors, but does not directly test longer dependence circuits inside a block with one common factor.

The ordinary two-term flip identity changes (a,b,c), (a,b',c') to (a,b+b',c), (a,b',c+c') over F2. Its correctness can be checked by expanding the two outer products. Same-rank flips require a repeated factor in at least one mode. D19_F2 has nineteen distinct factors in each mode, so it has no such initial flip; plus transitions or larger residual replacements are necessary to leave it.

## Application and admission status

This paper supplies an upper-search move, not a stronger numerical rank bound on the bracket. A candidate obtained by any of these heuristics must reproduce all 512 bracket coefficients independently; the choice of heuristic is outside the trust base of that verification.

A possible universal lower-search restriction is that, in a minimal decomposition, the second and third factors within any block sharing a first factor must both be independent. The argument works in all six ordered mode pairs. It was sent to Agents 2 and 3 on 2026-10-13. It is **not admitted to CDCL** pending a written proof and semantic Lean verification. Existing rank17 distinct-factor restrictions, when available and verified, already make this restriction vacuous.

## Concrete follow-up

The existing small-neighborhood solver usually works with about five summands in ambient dimension eight. Most five-subsets of D19_F2 have five independent factors in every mode, so flattening alone prevents replacing them by four terms. A new pilot in `.work/literature_20261013/upper_neighborhood.py` compresses selected residuals to their actual factor spans, orders subsets by low dimensions, and searches larger subsets of inequivalent 19-term witnesses. All solver-negative statuses are explicitly unverified and do not establish new bounds.
