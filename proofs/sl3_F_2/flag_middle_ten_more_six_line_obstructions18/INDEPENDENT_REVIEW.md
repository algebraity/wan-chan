# Independent review of first-code classes 1, 2 and 26

Independent semantic and finite replay passed on 2026-10-14. The frozen data SHA256 is `b8e9fab65e2acf19d2e440d4cd5cdbbae08086f63e17d07bdcd68f44d8dd2309`; the primary verifier SHA256 is `4fc8864d89fcccd88be716e4c5a91241149e46d6538c09ccede655c7454dbe6a`. The separate replay [independent_audit.py](independent_audit.py), SHA256 `c227f8fe5affde0a86f1d800f9899d6559cb2ae546e9709837c6e3996082cc46`, imports neither this primary verifier nor its primary helpers. It reuses the pinned independent full-line and Boolean-monomial tools from the preceding reviews. Primary files were not modified.

The result is conditional on the reviewed binary middle-ten configuration and its completion bounds. It excludes only first-code representatives 1, 2 and 26, hence their twenty actual first lists. It does not exclude representatives 0 or 10, supply a bare C13 lower bound, or change the certified interval 18–19.

## Complete line and full-covector coverage

Actual 3x3 tensor calculations reconstruct the fifteen W contraction matrices and their complete radicals. For each first list, exactly three FLAG inputs commuting with x have selected weight six. At every such input, the two opposite families have nonzero radical lines by the reviewed universal FLAG-six theorem. Because the factors annihilate x, there are precisely seven nonzero annihilating lines per radical. All 343 Cartesian choices are present for each mode and each case.

For every choice and slot, the replay enumerates the full 128 covectors annihilating x, imposes all active tight-slice radical conditions, and imposes exactly the inverse image of zero or the chosen FLAG-six line. The displayed domain basis must span that full set and be independent. All 13,377 full slot-domain sets agree. No outside-radical coordinate or lift is fixed. Near conditions are not inserted; independently, these three literal first lists have no near slices at the fifteen W inputs.

The necessary mode capacities are checked from these full sets, not by trusting a failed factor search. Class 1 has seven live-capacity failures, 206 all-common-line point failures and 130 survivors. Class 2 has 343 live-capacity failures and no survivor. Class 26 has thirteen live failures, 198 all-common-line point failures and 132 survivors. Every point-capacity certificate covers all eight common outside-line values: 3,232 explicit failed inequalities in total. No separate active-support-capacity certificate is needed in these tables.

## Every pair and every transport

Class 1 has 16,900 ordered survivor pairs: 16,164 have separating functionals and 736 are retained for products. Class 26 has 17,424 pairs: 17,384 have separating functionals and forty are retained. Every pair appears once in the full table. The independent bilinear replay verifies that each separator evaluates to one on the actual target and to zero on every allowed product-basis generator: 3,625,648 pairings.

The retained pairs have complete literal transports to 196 and ten product leaves, respectively. Source sets, leaf uniqueness and all Boolean swap choices are checked explicitly. The actual two-map and four-map stabilizers are verified against 3,072 actual tensor cells and all full covector pullbacks. The selected first lists and whole-term permutations agree. The replay checks 10,244 full slot-domain transport equalities and 768 affine common outside-line identities on W. Last-mode swap is justified by checking all 196 target symmetry cells. Thus opposite factors and their complete seven-coordinate extensions move together; no independent GL7 action is used.

The reviewed actual first-code cover then transports these three obstructions to twenty distinct first lists. This is a use of the pinned existing cover, not a new code or tensor classification.

## Full affine converse and independent minor algebra

All 206 product leaves are checked. Each begins with a complete affine preimage of the 196 arbitrary-slot-matrix equations. Certified original-row XORs establish all pivot equations, every pivot is unit and isolated from other pivots, and the free coordinates are exactly complementary raw matrix coordinates. Substitution satisfies all original equations, while the certified pivots force precisely these expressions in every original solution. The same converse is checked at every later minor-derived substitution.

There are 222 complete affine systems, 15,386 certified pivot rows, 40,518 original equations and 12,950 free-coordinate unit identities. All full matrix preimages remain covered. Rank-one and zero actual products satisfy the vanishing minors used here; no extra nonzero or exact-factor-rank premise is imposed.

The independent algebra represents monomials as variable sets and polynomials as sets of monomials. Multiplication unions variable sets; symmetric difference adds coefficients. This explicitly implements the binary square identity and does not use the primary mixed-coefficient indexing. The replay checks 348 exact minor XOR identities, all 784 hint terms and 726 distinct selected minors. Every intermediate XOR equals precisely its displayed affine polynomial, and each final XOR equals the constant one. All leaves end in contradiction. The round histograms are 188 one-round, two two-round and six three-round leaves in class 1; eight one-round and two two-round leaves in class 26.

Replay passed in 5.295 seconds without a solver or proof-history write; [independent_audit.json](independent_audit.json) records the result. Boolean square reductions and the line cover are stated only over F2. Formal composition remains pending. Parent-owned query outcomes are not premises, and no global rank-nineteen conclusion is asserted.
