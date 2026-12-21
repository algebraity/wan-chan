# Primary sources for the minimum-six factor-code branch

Reviewed 2026-10-13. The useful complete-classification claim is in
Bouyuklieva and Dzhumalieva-Stoeva's 2025
[*Optimal Linear Codes and Their Hulls*](https://www.mdpi.com/2227-7390/13/15/2491).
Section 2 requires no zero coordinate. Table A6, printed page 16, reports
918 binary [18,8,6] code classes; Table A6 also lists a [17,8,6] class, whose
zero-padded length-eighteen version lies outside that full-support list.
This scope matches an exact rank-eighteen nonzero factor family once its
minimum-six premise is established. Repeated columns remain allowed.
The licensed paper copy and dataset URLs are in
[the dedicated review](../Bouyuklieva_DzhumalievaStoeva2025_optimal_hulls/REVIEW.md).

The locally checked 918 generators contain 907 even records and 26 records
with a repeated column. Their weight-six word counts range from 19 to 60.
These are properties of listed records, checked again in
[the new verification output](../../../proofs/sl3_F_2/minimum6_column_capacity18/verification.json).
Their existence neither certifies catalogue completeness nor covers all
physical orientations relative to the bracket. No catalogue theorem is
admitted as a tensor-rank premise.

A complete generation method is described in
[*Computer classification of linear codes*](https://arxiv.org/html/2002.07826v1),
Theorem 2. Its actual canonical augmentation, equivalence witnesses and
coverage would have to be reconstructed for independent admission. The
repository's [shortening cover](../../../proofs/sl3_F_2/code_shortening_cover/README.md)
has completed only dimensions zero through three; its remaining five stages
are still required. No external table fills those obligations.

[*Classification of Linear Codes by Extending Their Residuals*](https://doi.org/10.1007/978-3-030-52200-1_17)
gives an alternative complete extension method, conditional on a complete
residual list. Its [dedicated review](../Bouyuklieva_Bouyukliev2020_residuals/REVIEW.md)
separates that method from an unverified classification claim. An even-code
existence reduction does not permit replacing an arbitrary tensor's factor
code by an even one.

The 2005
[*Optimal Binary Linear Codes Containing the Product Code*](https://combinatorialpress.com/article/ars/Volume%20075/volume-75-paper-1.pdf)
has an extra five-dimensional subcode hypothesis. Its
[dedicated review](../Esmaeili_Yazdani_Gulliver2005_product_subcode/REVIEW.md)
explains why it supplies no universal factor-code cover.

The usable new constraints instead have complete elementary proofs in
[minimum6_column_capacity18](../../../proofs/sl3_F_2/minimum6_column_capacity18/README.md):
at most one repeated pair, capacities in dimensions one through three, at
most four disjoint dual weight-three relations, and the weight-six
residual/parity-check/lift parametrization. They allow zero
and repeated columns in the proof. Their Lean formalization remains pending.
