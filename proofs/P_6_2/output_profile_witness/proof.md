# A satisfying thirteen-row quotient output profile

Status: explicit finite output-profile witness with direct actual-mask verification. The matching formal witness and full emitted-CNF assignment verification are separate checks. This is a profile result, with no polynomial-multiplication formula or tensor-rank claim.

Take the following thirteen eight-coordinate vectors over the actual binary field, listed by their integer masks in increasing order:

\[
 (2,35,53,73,107,112,131,168,184,187,205,223,247).
\]

Mask bit \(i\), for \(i=0,\ldots,7\), is coordinate \(i\). The vectors are nonzero and pairwise distinct. For every nonzero covector mask \(q=1,\ldots,255\), compute its actual dot product with a row \(x\) as

\[
 q\cdot x=\operatorname{popcount}(q\mathbin{\mathrm{and}}x)\bmod2\in F_2.
\]

The row-support count \(W(q)\) is the number of these thirteen values equal to one, as a natural integer. Direct enumeration of all 255 masks gives

\[
 W(q)\geq L_q\quad\text{for every }q\ne0,
\]

where \(L_q\) is exactly the unchanged actual-coordinate lower table in the [quotient output certificate](../output_quotient_tail_support/certificate.json). The saved [witness](witness.json) binds that source certificate's bytes, and [verify.py](verify.py) repeats the complete dot-product calculation independently of any profile-search program. The sole lower-six mask 84 has actual weight six. Positivity of all nonzero-mask weights also proves that these rows span \(F_2^8\): a proper span would admit a nonzero annihilating covector with weight zero.

Every old parity-DAG state can be assigned its actual dot-product value. The recursive XOR identities hold because mask XOR decodes addition in \(F_2^8\). Every positive support-cardinality clause holds by the displayed inequality, and each mask-line parity clause holds by dot-product linearity. The old standalone comparators can be assigned their actual equality and comparison states because the listed masks are increasing. Thus the witness is consistent with the standalone profile's mathematical parity, sorting and support conditions. An exact DIMACS assignment audit must additionally check their emitted literal intervals and clause mappings.

This witness proves the output-support profile permits thirteen rows. It does not supply the two input factor rows for any slot, the three full prefix outputs, the actual input-product coefficient equations, or a tensor formula. The necessary projection from an ordinary formula to such a profile has no established converse. Accordingly a satisfying profile cannot establish an ordinary rank-sixteen upper bound or change the existing tensor-rank interval.
