# Computer classification of linear codes

Iliya Bouyukliev, Stefka Bouyuklieva and Sascha Kurz,
*Computer classification of linear codes*,
[arXiv:2002.07826](https://arxiv.org/abs/2002.07826),
later published at [DOI 10.1109/TIT.2021.3114280](https://doi.org/10.1109/TIT.2021.3114280).
Reviewed 2026-10-13 from the primary
[HTML](https://arxiv.org/html/2002.07826v1) and the already cached research
copy. No new paper copy is placed here: the arXiv record specifies its
perpetual nonexclusive distribution license, which does not establish a
general republication permission.

The paper gives canonical-augmentation and lattice-enumeration methods.
Algorithm 1 extends systematic generators by columns. A parent test and
automorphism orbits remove equivalent children. Theorem 2 proves that the
result contains every relevant equivalence class, assuming the required
canonical maps and group actions. The programs are Generation and LinCode.
This supplies a completeness mechanism to reconstruct, rather than a
certificate that can be imported into this project as a finite theorem.

The 2025 optimal-hulls paper uses this method. Its 918 literal generators
have been checked locally, but the corresponding canonical-augmentation
search and completeness have not been verified in Lean. The self-contained
[shortening-cover proposal](../../../proofs/sl3_F_2/code_shortening_cover/README.md)
replaces canonical-map trust with explicit local extension and equivalence
certificates. No numerical tensor-rank result is imported from this paper.
