# Wang (2026): published ordinary interval for full P_6(3)

Reviewed 11 October 2026. Chengu Wang, *Automated Lower Bounds for Bilinear Complexity over Finite Fields*, [arXiv 2603.07280v11](https://arxiv.org/abs/2603.07280v11), revised 29 August 2026. This is an arXiv preprint; no journal-publication claim is made. [Primary HTML](https://arxiv.org/html/2603.07280v11).

Section 1 defines bilinear algorithms using independent forms on their two arguments. Theorem 2 states ordinary rank at least 14 over F3 for the full product of two degree-at-most 5 polynomials. Table 1 and Appendix A Table 4 report 14–15, with upper 15 attributed to [Barbulescu–Detrey–Estibals–Zimmermann 2012](../barbulescu_detrey_estibals_zimmermann_2012/notes.md). These concern the 6-by-6-by-11 full-product tensor, not a polynomial quotient or a symmetric lower bound. The published interval remains 14–15; no exact rank or novelty claim is made here.

The manuscript has the arXiv perpetual non-exclusive license. That does not grant general repository redistribution; no manuscript copy is retained in this public directory.

## Retained author certificate and license

The author's [repository](https://github.com/wcgbg/tensor-rank-lower-bound/tree/d96d787bf4845d90b4100e1a94279715a9d54317) separately uses the [MIT license](LICENSE), copyright 2026 Chengu Wang. Its unmodified P_6(3) certificate files [text](cert_full_q03_n06.pb.txt) and [binary](cert_full_q03_n06.btp) are retained with that license. [retrieval.json](retrieval.json) records exact commit/tree, Git LFS pointer blob IDs, original paths, download URLs, UTC timestamps, lengths and SHA-256 hashes. The fetched Git LFS payloads matched both pointer size and SHA-256; the pointer blobs matched the pinned tree.

The header names `full_q03_n06`, characteristic 3, extension degree 1, input lengths 6 and 6, and output length 11. Its final unconstrained entry 2609 reports lower 14, with backtracking proof size 94564. The file contains no upper-bound witness. Its 23 canonical first-hyperplane entries report two lower 12 and 21 lower 13; those are retained research candidates only.

Authentication establishes origin and unchanged bytes. The external certificate and paper are not independently kernel-verified here, and neither is a correctness premise for an injected search constraint. The repository's [upper 15 witness](../../../proofs/P_6_3/rank_15_upper_bound/proof.md) is checked directly against the actual F3 tensor and genuine polynomial semantics. Any new constraint needs its own complete analytic proof and Agent 3's Lean approval before use.
