# Wang (2026): current ordinary bounds for C_6(2)

Reviewed 2026-10-10 by Agent 4. This note reports the literature; it is not a Lean proof.

Chengu Wang, *Automated Lower Bounds for Bilinear Complexity over Finite Fields*, arXiv:2603.07280v11, revised 29 August 2026.

The [current arXiv record](https://arxiv.org/abs/2603.07280) was rechecked on
2026-10-10 after the independent project proof was developed. It still lists
version 11 as the latest version. This is an author preprint; the arXiv record
does not identify a journal publication for it.

- [Versioned abstract and history](https://arxiv.org/abs/2603.07280v11)
- [Versioned full text](https://arxiv.org/html/2603.07280v11)
- [Versioned PDF](https://arxiv.org/pdf/2603.07280v11)
- [Associated author repository](https://github.com/wcgbg/tensor-rank-lower-bound)

Appendix A, Table 5, PDF page 17, row N=6 over F_2, reports previous lower bound 11, its own lower bound 11, and previous upper bound 12. The problem is ordinary bilinear complexity, with independent linear forms on the two inputs (Section 1); the cyclic family is exactly multiplication modulo x^N-1 (Sections 1.2 and 3.5). This therefore corroborates ALGEBRAS.md's interval for the stated ground field and quotient, rather than a symmetric-rank or extension-field variant.

The table attributes the previous lower bound to Averbuch–Galil–Winograd Part I (1988) and Bläser's minimal-rank characterization, and the upper bound to Barbulescu–Detrey–Estibals–Zimmermann (2012). The matching 2012 primary table was separately inspected. No later exact-rank claim was located in this review; that is a search assessment, not a guarantee that no such publication exists.

Thus the reviewed primary literature reports the ordinary interval
11 ≤ rank_F2(C_6) ≤ 12. The independently checked project theorem
[ordinary_rank_exact_twelve](../../../lean/C_6_2/rank_12_lower_bound/Final.lean)
now sharpens that reported interval, using a separate closed proof chain.
This review does not justify a blanket
claim of historical priority, novelty against every publication, or peer
review of the new project result.

The version-11 manuscript has the arXiv perpetual non-exclusive license, which does not itself grant redistribution to third parties. Its PDF is therefore kept only in `.work/agent4/fetch4`, not as a tracked reference copy. The associated software/certificates are under MIT, and its LICENSE is retained here.

## Locally retained candidate certificates

The files in this directory were fetched from the author's GitHub LFS media endpoint on 2026-10-10:

- `cert_cyclic_q02_n06.pb.txt`, 60,995 bytes, SHA-256 `4d087003b44bcc155c12b3b2f61bcfab65de6835977b440c533dc5669e370f12`.
- `cert_cyclic_q02_n06.btp`, 7,113 bytes, SHA-256 `cfd01f575316440576e67bd2964aef285b944d362e8fe86010f524ac7db17f44`.

The plaintext certificate identifies characteristic 2, extension degree 1, and tensor dimensions 6,6,6. Its unconstrained entry (index 114) records lower bound 11 and an explicit 12-term upper decomposition. They are input candidates for Agent 3, not correctness assumptions for CDCL. These are literature certificates, not CaDiCaL proof logs; the latter must never be saved to disk under PROCESS.md.

Agent 3 was notified of these files for independent formal verification. The local certificate's upper decomposition is particularly easy to check by comparing all 216 tensor coefficients in Lean. The lower certificate requires proof of its inference rules as well as checking its data; simply parsing the reported number is not a proof.
