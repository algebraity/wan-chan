# Byrne–Neri–Ravagnani–Sheekey (2019): rank-metric tensor codes

Reviewed 2026-10-10 by Agent 4.

Eimear Byrne, Alessandro Neri, Alberto Ravagnani, John Sheekey, *Tensor Representation of Rank-Metric Codes*, SIAM Journal on Applied Algebra and Geometry 3(4), 614–643. DOI [10.1137/19M1253964](https://doi.org/10.1137/19M1253964), [author preprint arXiv:1904.05227v1](https://arxiv.org/pdf/1904.05227v1). Standard arXiv nonexclusive license; preprint and page image are scratch only.

Corollary 4.14 (preprint p.11) gives the contraction code whose Hamming weights dominate matrix ranks. Section 6 defines generalized tensor ranks. These provide useful structural input but no explicit exclusion of a rank-eight formula for the local target.

## Formula check

Lemma 5.2 as printed on version 1, preprint p.13, contains an incorrect displayed intersection formula: taking V=W=I4 and c=(1,1,0,0) gives rank two on the left but four on the displayed right. This was checked visually on the PDF page. This observation is about that exact preprint version, not a claim about every edition of the work. The relevant elementary correct formula is

rank(V diag(c) Wᵀ)=dim(c*C_W)−dim(C_V⊥ ∩ (c*C_W)).

The latter is also printed correctly in the 2026 Bonini–Byrne–Cotardo preprint. No formula from this source is accepted without independent proof and Lean verification.
