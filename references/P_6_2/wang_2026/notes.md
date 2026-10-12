# Wang (2026): ordinary P_6(2) published bounds and certificate

Reviewed 11 October 2026. Chengu Wang, *Automated Lower Bounds for Bilinear Complexity over Finite Fields*, [arXiv:2603.07280v11](https://arxiv.org/html/2603.07280v11), revised 29 August 2026. The [current primary record](https://arxiv.org/abs/2603.07280) still identifies v11 as the latest version. This is a preprint.

Section 1 defines ordinary bilinear algorithms with independent input forms. Theorem 2 proves the lower bound 16 for the full product of two degree-below-six polynomials over F2. Table 1 and Appendix A, Table 4 list the interval 16–17 and attribute upper 17 to [Montgomery (2005)](../montgomery_2005/notes.md). This is the 6-by-6-by-11 tensor, with every output degree 0 through 10; it is not quotient-ring multiplication.

The [author repository](https://github.com/wcgbg/tensor-rank-lower-bound) is MIT-licensed. The retained [text certificate](cert_full_q02_n06.pb.txt) and [binary certificate](cert_full_q02_n06.btp) come from pinned tree `d96d787bf4845d90b4100e1a94279715a9d54317`. [retrieval.json](retrieval.json) authenticates the Git blobs and Git LFS payloads; [LICENSE](LICENSE) is unchanged.

Unconstrained entry 546 reports lower 16, backtracking proof size 187, and supplies a literal 17-term upper witness. Its two input lists happen to coincide, which is permitted for an ordinary upper bound. Independently parsing its 6/6/11 coefficient triples and checking all 396 tensor coefficients and all 4,096 actual full products succeeds. The separate [public seventeen-term witness](../../../proofs/P_6_2/rank_17_upper_bound/proof.md) is now independently kernel-checked against actual full polynomial multiplication in [Lean](../../../lean/P_6_2/rank_17_upper_bound/semantics.md). Its correctness follows from those literal field identities. The author's lower certificate remains research input, not a formal premise for any search constraint.

The paper uses the arXiv perpetual nonexclusive license; no paper PDF is redistributed in this directory. Only the separately MIT-licensed certificate files are retained. The retrieval metadata preserves its original preparatory timestamp and scope.

## Targeted reinspection and candidate scope

The versioned primary record and full HTML were freshly rechecked on 11 October 2026. The manuscript retains the ordinary lower sixteen and upper seventeen in Theorem 2 and Table 1. Section 1.2 also describes the classical connection with a binary linear code whose length is the formula length, dimension six and minimum distance at least six. That description motivates independent contraction/count arguments; no external coding-theory bound is imported as a theorem.

Independent parsing of the retained certificate finds 547 constrained entries. Its fifteen canonical first-hyperplane records report lower fourteen for constraint word 1 and lower fifteen for the other fourteen, including word 27. Its canonical four-dimensional restricted entries report at most lower fourteen. These are author-reported candidate bounds, not checked support statements about arbitrary full formulas. The independently generated averaging/count proofs use separate literal actual-field witnesses; the author-reported candidate bounds are not their correctness premises.

[review_2026_10_11.json](review_2026_10_11.json) authenticates the unchanged retained artifacts and records this targeted reinspection. No manuscript PDF is redistributed, and no exact-rank or universal historical-priority claim is made by this literature note.
