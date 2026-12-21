# Bouyuklieva–Dzhumalieva-Stoeva, optimal codes and hulls

Stefka Bouyuklieva and Mariya Dzhumalieva-Stoeva, *Optimal Linear Codes and
Their Hulls*, Mathematics 13(15), 2491 (2025),
[DOI 10.3390/math13152491](https://doi.org/10.3390/math13152491).
Reviewed from the publisher PDF on 2026-10-13. This consolidates the existing
review in `research/literature_20261010/manifest.json`; no classification
computation was unnecessarily repeated.

## Exact relevant scope

Section 2 restricts the classification to codes without zero coordinate
positions. Appendix A, Table A6, printed page 16 reports 918 equivalence classes
of optimal binary [18,8,6] codes. Their hull dimensions and counts are
0:337,2:518,4:56,6:7. The paper uses ordinary coordinate-permutation code
equivalence and computation by canonical augmentation. Its author datasets
are [Zenodo15771416](https://zenodo.org/records/15771416) and the later
[Zenodo16419741](https://zenodo.org/records/16419741).

## Local use and limits

The earlier repository exploration independently checked the parameters,
hull dimensions, and weight enumerators of 918 literal source records in
`research/literature_20261010/18_8_6.2`; 907 of those records are even. This
checks the listed objects, while the assertion that they exhaust all code
classes still comes from the authors' classification. The full generation
and completeness certificate has not been reconstructed in Lean. Therefore
the classification is not admitted as an exhaustive premise for a global
ordinary tensor-rank lower bound.

It is useful as a source of candidate first-factor codes. Each code still
needs an orientation relative to the actual bracket tensor, because an
arbitrary GL8 change in the first family changes its placement relative to
the physical contraction ranks and radicals. The new radical, pair-capacity,
Hall, and tensor-span filters are proved directly from the actual tensor;
they do not require catalogue completeness.

A diagnostic comparison of the current 17 annealed seeds found the same
hull/weight-enumerator signature as catalogue record 276 for 16 seeds and
record 918 for seed 25. Matching these invariants does not by itself prove
code equivalence. Their failure under orientation filters does not rule out
every orientation of those codes, or every other code.

Symmetric cube codes and two-equal-family decomposition codes have extra
self-orthogonality relations. These relations are not automatically valid
for an unrestricted ordinary tensor decomposition. Prior catalogue probes
restricted to those cases retain their restricted scope.

## License and copy

The publisher PDF printed page 1 states CC BY 4.0, corroborated by the Crossref
version-of-record license metadata. [paper.pdf](paper.pdf) is an unmodified
299260-byte attributed copy from the official MDPI resource host.
[metadata.json](metadata.json) records the source URL and SHA-256. Direct
`www.mdpi.com` download returned403; the official resource host succeeded.

No numerical tensor-rank result or new solver clause is imported from this
paper. Any eventual exhaustive code-based argument requires a matching Lean
proof and semantic audit.
