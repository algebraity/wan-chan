# Reviewed ordinary literature interval for T_6(2): 13–14

**Status:** primary-literature assessment, recorded 2026-10-11 UTC.
The reviewed source reports

13 ≤ rank_F2(multiplication in F2[x]/(x^6)) ≤ 14.

Chengu Wang's *Automated Lower Bounds for Bilinear Complexity over Finite
Fields*, arXiv:2603.07280v11, revised 29 August 2026, explicitly proves the
lower bound 13 in Theorem 2. Appendix A, Table 6, PDF page 18, row N=6
over F2, reports previous lower 12, its own lower 13, and upper 14.
Section 1.2 defines the truncated family as multiplication modulo x^N;
the ordinary bilinear definition permits independent input forms.
[Versioned primary text](https://arxiv.org/html/2603.07280v11),
[versioned arXiv record](https://arxiv.org/abs/2603.07280v11).

This is a published author preprint. Its arXiv record does not identify a
journal venue; this record does not classify its lower bound as a
peer-reviewed journal result. Table 6 attributes the upper bound to Murat
Cenk and Ferruh Özbudak, *Multiplication of polynomials modulo x^n*,
Theoretical Computer Science 412(29), 3451–3462 (2011),
[DOI 10.1016/j.tcs.2011.02.031](https://doi.org/10.1016/j.tcs.2011.02.031).

## Repository verification state at this record

The upper bound 14 is independently
[Lean approved here](../rank_14_upper_bound/result.md), using explicit
literal coefficients and genuine quotient multiplication. The literature
lower bound 13 has not been imported as a trusted fact. The repository's
separate [ordinary lower-bound proof is now independently checked](../rank_13_lower_bound/result.md),
including the complete full-formula support argument and root's fresh
kernel audit. Its scope is global ordinary length at least 13, without a
standalone restricted-only rank claim. The
[rank-13 CDCL search](../rank13/result.md) is a separate ongoing calculation.
This interval assessment and the upper witness do not establish exact rank.

## Review timing, provenance and licensing

The review was performed on 2026-10-11 UTC; its exact initial start was
not recorded. The completion timestamp and version/section/page metadata
are retained in [result.json](result.json). CDCL start/stop, variables and
clauses are **not applicable** to this literature assessment.

The primary source and licensed certificate provenance are documented in
[the Wang reference note](../../../references/T_6_2/wang_2026/notes.md).
The author's T6 certificate and sidecar were authenticated against their
Git LFS size/SHA-256 pointers, and are retained under the author's MIT
license. They are analytic certificates rather than CaDiCaL proof logs.
The manuscript has the arXiv non-exclusive license and is kept only in
private scratch storage.

The Cenk–Özbudak publication metadata was checked against the
[author-institution record](https://open.metu.edu.tr/handle/11511/30894);
see [the local reference note](../../../references/T_6_2/cenk_ozbudak_2011/notes.md).
No Cenk–Özbudak manuscript was retrieved, and its derivation is not a
correctness premise of the independently checked upper witness.
