# Barbulescu, Detrey, Estibals, Zimmermann (2012)

Reviewed 2026-10-10 by Agent 4. Razvan Barbulescu, Jérémie Detrey, Nicolas Estibals, Paul Zimmermann, *Finding Optimal Formulae for Bilinear Maps*, WAIFI 2012, LNCS 7369, pp. 168–186. DOI: [10.1007/978-3-642-31662-3_12](https://doi.org/10.1007/978-3-642-31662-3_12).

- [Author's ePrint record 2012/110](https://eprint.iacr.org/2012/110)
- [Author's HAL preprint, version 2, submitted 28 February 2012](https://hal.science/hal-00640165v2)
- [Retrieved HAL PDF](https://hal.science/hal-00640165v2/document)
- [Local preprint copy](paper.pdf)

The ePrint landing page explicitly lists [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and its authors; this license link was rechecked during final curation. Its PDF endpoint returned HTTP 403 during retrieval, so the equivalent HAL author preprint was downloaded. The retained PDF is unmodified, with attribution and source links above. SHA-256 of this local PDF: `89d1c02ae39424c4cdbc7265cba186b8645fcbf377536768a7cc30df29f30a34`.

Table 4, preprint body page 14 (PDF page 15 including the HAL cover), reports for F_2[X]/(X^6-1) a *symmetric* search using 63 rank-one generator forms, length 12, 31 solution spaces and 148 formulae. A symmetric decomposition is an admissible ordinary bilinear decomposition, so this gives an ordinary upper bound of 12. It does not establish ordinary rank 12 or exclude an asymmetric 11-term formula. The paper's discussion of optimality in this family covers n=2,3,4, not n=6.

The paper does not print a C_6(2) decomposition. The project independently constructed a twelve-term witness and checked its actual F_2 coefficient equations and polynomial-quotient semantics in [Lean](../../../lean/C_6_2/rank_12_upper_bound/semantics.md). Its correctness does not depend on the external paper or Wang certificate. No external result is permitted as an unverified CDCL constraint.
