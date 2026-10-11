# Wang (2026): ordinary bounds and explicit T_6(2) witness

Reviewed 2026-10-11 by Agent 4.

Chengu Wang, *Automated Lower Bounds for Bilinear Complexity over Finite
Fields*, [arXiv:2603.07280v11](https://arxiv.org/abs/2603.07280v11),
revised 29 August 2026. The current arXiv record still identifies v11 as
latest, without a journal venue.

The [versioned primary text](https://arxiv.org/html/2603.07280v11),
Section 1.2 and Theorem 2, explicitly treat ordinary multiplication modulo
x^6 over F_2 and prove a lower bound of thirteen. Appendix A, Table 6,
reports thirteen to fourteen; it attributes the upper bound to Cenk and
Özbudak, *Multiplication of polynomials modulo x^n*, Theoretical Computer
Science 412(29), 3451–3462 (2011), DOI
[10.1016/j.tcs.2011.02.031](https://doi.org/10.1016/j.tcs.2011.02.031).
The input forms in Wang's definition are independent, so these are
ordinary tensor-rank bounds. This literature report is not a Lean lower
bound or an assumption for CDCL.

## Retained author certificate

The associated [author repository](https://github.com/wcgbg/tensor-rank-lower-bound)
uses the [MIT license](LICENSE), copyright 2026 Chengu Wang. We retain its
unaltered T6 certificate and sidecar, with retrieval information in
[retrieval.json](retrieval.json). Their bytes were authenticated against
the Git LFS pointer SHA-256 values. The repository tree observed during
retrieval was `d96d787bf4845d90b4100e1a94279715a9d54317`.

- `cert_truncated_q02_n06.pb.txt`: 37,475 bytes, SHA-256
  `a7e9a66d7a03c5459cb7a818924e9ac716076bef5b6aecd1ca6bd57199389164`.
- `cert_truncated_q02_n06.btp`: 5,511 bytes, SHA-256
  `cee2ea2dbdaaf6db922f34bd4607eae5396918facc62fe7380562162200d9b4d`.

These are the author's analytic rank certificates, not CaDiCaL proof logs.
The unconstrained entry, index 83, reports lower thirteen and provides an
explicit fourteen-term upper formula. That formula is reproduced in
[the independent upper-bound proof](../../../proofs/T_6_2/rank_14_upper_bound/proof.md).
Its correctness follows from checking the literal coefficients against
the actual tensor, not from trusting this repository or its certificate
generator. Its lower-certificate inference rules have not been imported
as trusted facts.

The arXiv manuscript has the perpetual non-exclusive license, which does
not itself grant third-party redistribution. Its PDF remains in private
scratch storage; no manuscript copy is retained here.
