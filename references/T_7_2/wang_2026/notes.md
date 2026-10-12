Chengu Wang, *Automated Lower Bounds for Bilinear Complexity over Finite
Fields*, [arXiv:2603.07280v11](https://arxiv.org/html/2603.07280v11).
The versioned primary manuscript and
[current record](https://arxiv.org/abs/2603.07280) were inspected on
12 October 2026. Theorem 2 defines the truncated product modulo \(x^N\)
with two length-\(N\) inputs and gives the binary \(N=7\) lower bound
sixteen. Table 1 and Appendix A, Table 6 list sixteen to eighteen and
attribute upper eighteen to
[Cenk and Özbudak (2011)](../cenk_ozbudak_2011/notes.md).
The algorithm definition has independently chosen input forms. Thus the
reported interval concerns the ordinary \(7\times7\times7\) tensor of
\(\mathbb F_2[x]/(x^7)\).

The [author repository](https://github.com/wcgbg/tensor-rank-lower-bound)
is MIT-licensed. Its current commit and the previously retained tree both
equal `d96d787bf4845d90b4100e1a94279715a9d54317`.
[retrieval.json](retrieval.json) records pinned media and pointer URLs.
Each unchanged retained payload matches its Git LFS size and SHA-256:

- [Text certificate](cert_truncated_q02_n07.pb.txt): 112,511 bytes,
  `e779a38de0a36eeb847c7ae57e6ca62b75aeef395174f347656a799c0d85d91e`.
- [Binary certificate](cert_truncated_q02_n07.btp): 22,492 bytes,
  `c8440e7a1a77036e8cdbc45f15f12909df12dec4aa13131e823c8730ac45f3c7`.
- [MIT license](LICENSE): unchanged author license.

These are analytic author certificates, not CaDiCaL proof traces. The text
contains 208 constrained records. Its unconstrained index 207 reports
lower sixteen, backtracking proof size 127 and a literal eighteen-term
upper formula. The independently extracted
[witness and coefficient proof](../../../proofs/T_7_2/rank_18_upper_bound/proof.md)
have passed all 343 actual tensor coefficients and all 16,384 ordered
input pairs. Lean verification remains separate before the bound is used.

The author's lower-bound claims and certificate-inference rules are not
repository correctness premises. The explicit upper witness is checked
against the actual target tensor independently of its extraction or the
author's verifier. This note makes no exact-rank or historical-priority
claim. The manuscript uses the arXiv perpetual nonexclusive license; no
permission for third-party redistribution was established, so no paper PDF
is retained publicly. Only the separately MIT-licensed certificate files
are reproduced here.
