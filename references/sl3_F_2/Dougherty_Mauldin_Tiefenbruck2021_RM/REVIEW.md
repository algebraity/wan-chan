# Reed-Muller data behind the 19-term upper bound

Randall Dougherty, R. Daniel Mauldin, Mark Tiefenbruck, *The Covering Radius of the Reed-Muller Code RM(m-4,m) in RM(m-3,m)*, arXiv:2106.13910v1 (2021), IEEE Transactions on Information Theory 68 (2022).

Primary source: <https://arxiv.org/abs/2106.13910v1>. Its abstract page was checked on 2026-10-13 and links the arXiv nonexclusive distribution license. That license grants redistribution to arXiv and does not establish a general permission to redistribute the paper in this repository. Therefore no new paper copy is placed in this directory. The old research archive is preserved unchanged.

The paper gives certificate-based methods for distances between Reed-Muller cosets. The previous campaign matched the binary trace tensor to the Hou-index-22 datum and independently obtained a 21-cube representation. Removing two cube points by the alternating-shift identity gives the currently checked 19 ordinary terms in `data/D19_F2.json`. The authoritative correctness evidence is the coefficient/evaluation checker and the existing Lean formalization of the upper bound; the source itself is not used as an axiom.

This approach supplies the starting witness for the new residual-neighborhood search. It does not establish rank 19 as a lower bound and the symmetric cube length does not determine ordinary rank. This review introduces no new solver restriction.
