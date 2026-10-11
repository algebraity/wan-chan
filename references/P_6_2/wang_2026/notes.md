# Wang (2026): preparatory ordinary P_6(2) bounds

Reviewed 11 October 2026. Chengu Wang, *Automated Lower Bounds for Bilinear Complexity over Finite Fields*, [arXiv:2603.07280v11](https://arxiv.org/html/2603.07280v11), revised 29 August 2026. The [current primary record](https://arxiv.org/abs/2603.07280) still identifies v11 as the latest version. This is a preprint.

Section 1 defines ordinary bilinear algorithms with independent input forms. Theorem 2 proves the lower bound 16 for the full product of two degree-below-six polynomials over F2. Table 1 and Appendix A, Table 4 list the interval 16–17 and attribute upper 17 to [Montgomery (2005)](../montgomery_2005/notes.md). This is the 6-by-6-by-11 tensor, with every output degree 0 through 10; it is not quotient-ring multiplication.

The [author repository](https://github.com/wcgbg/tensor-rank-lower-bound) is MIT-licensed. The retained [text certificate](cert_full_q02_n06.pb.txt) and [binary certificate](cert_full_q02_n06.btp) come from pinned tree `d96d787bf4845d90b4100e1a94279715a9d54317`. [retrieval.json](retrieval.json) authenticates the Git blobs and Git LFS payloads; [LICENSE](LICENSE) is unchanged.

Unconstrained entry 546 reports lower 16, backtracking proof size 187, and supplies a literal 17-term upper witness. Its two input lists happen to coincide, which is permitted for an ordinary upper bound. Independently parsing its 6/6/11 coefficient triples and checking all 396 tensor coefficients and all 4,096 actual full products succeeds. These native checks and the author's lower certificate remain preparatory inputs pending Lean; no next-target result or constraint is approved here.

The paper uses the arXiv perpetual nonexclusive license; no paper PDF is redistributed in this directory. Only the separately MIT-licensed certificate files are retained. P_6(3) remains the active target until its final certification and summary are complete.
