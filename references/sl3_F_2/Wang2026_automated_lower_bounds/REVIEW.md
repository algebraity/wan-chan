# Finite-field substitution and certified lower bounds

Chengu Wang, *Automated Lower Bounds for Bilinear Complexity over Finite Fields*, arXiv:2603.07280v11 (2026; last revision 2026-08-29).

Primary source: <https://arxiv.org/abs/2603.07280v11>. The current version was verified on 2026-10-13; it remains v11, already in the research archive. The page links the arXiv nonexclusive distribution license; it does not establish general redistribution permission, so no new paper copy is placed here.

The framework organizes argument subspaces by rank-preserving symmetry and combines finite-field lower-bound methods in certificate-producing dynamic programming. Its published matrix-multiplication application is a lower bound 20 for 3x3 matrix multiplication over F2. That number is not a lower bound for the Lie bracket. The archive already studied its independent rank-one slice exchange and substitution lemmas. The full bracket has no rank-one nonzero contraction, so a direct literal-slice exchange normalization does not apply globally.

A subspace strategy remains potentially useful if all finite-field branches are covered. Constraining every decomposition to contain a chosen product would require an explicit existential-normal-form proof. No such new claim or constraint was admitted in this review. The required process remains written analytic proof followed by semantic Lean verification.
