# Independent review of the complete representative-five line proof

Independent semantic and finite replay passed on 2026-10-14. Frozen data SHA256 is `4595c2c3042fbbb340b077e73150ccf86543f91e34a3c5a15616285e4ca3d3b5`, and primary verifier SHA256 is `41e8d4789da36c3cb7ad0df35f8e45c7a355b744ebb7faf604a05f063d114f8b`. The separate replay [independent_audit.py](independent_audit.py), SHA256 `252ecf6c20070632ea850766e2158fe5edb5364766e9e6e7537e0c42979839dd`, imports neither the current primary verifier nor its primary helper. It reuses only the separately frozen independent affine/Boolean-monomial checker from the previous two-representative review, whose source pin is verified. No primary files were modified.

This is a conditional obstruction for middle-ten representative 5 and its four actual first lists `[5,9,25,35]`. It is a full eighteen-term completion consequence, not a bare C13 lower bound. Other middle-ten representatives, formal composition and the global rank question remain separate.

## Every line and every full factor is covered

The replay reconstructs actual ranks and full radical sets at all fifteen W inputs. The selected first list has no near slice and has weight six at exactly the three FLAG inputs with local masks 2,3,5. Each commutes with x; they are not required to commute pairwise. All initial tight-slice annihilator conditions are included.

The reviewed FLAG-six theorem forces a nonzero radical line in each opposite family. Since these active factors already annihilate x, and x belongs to each of the three radicals, the line annihilates x too. For each actual four-dimensional radical, the independent replay computes the coordinate of x and enumerates all seven nonzero annihilating line masks. Their complete Cartesian product gives all 343 single-mode choices. The two opposite modes choose independently.

For every choice and slot, the replay enumerates all 128 full eight-coordinate covectors annihilating x. It keeps precisely those satisfying every active tight condition and whose restrictions at active FLAG-six inputs are zero or the chosen line. The displayed basis must span exactly that full set. All 4,459 slot-domain sets agree. Thus no projected lift, coordinate outside W, zero factor or full extension is silently omitted. Passing to the tensor products of these bases is a relaxation containing every actual slot product.

The capacity stage rejects nine mode choices by inside-live capacity and 82 by point capacities. Every latter certificate includes all eight common outside-line values and a literal deficient point for each; all 656 failures are checked against independently reconstructed actual paired floors. The 252 remaining mode choices are distinct full domain lists. A capacity survivor is merely retained, not asserted feasible.

## All pair assignments and actual transports

The 252-by-252 table covers every ordered pair once. For 57,148 pairs, a displayed 196-bit functional has value one on the actual target and vanishes on every allowed slot-matrix generator. The independent replay checks all 9,167,188 generator/functional pairings. It compresses the functional to each slot's 7x7 bilinear form; it does not call the primary generator or Gaussian-membership routine.

The remaining 6,356 ordered pairs have an explicit transport to one of 846 product leaves. Source pairs form exactly the complete positive set, with no duplicates or missing pair. Every leaf pair is unique and belongs to that set. Each witness uses one of four actual automorphisms and a Boolean last-mode swap.

For the four actual maps, the replay checks 2,048 tensor coefficients, all full seven-coordinate covector pullbacks, the whole-term permutation and the selected first-factor list. It then verifies 13,104 full slot-domain equalities under transport, comparing complete covector sets rather than chosen line representatives. It checks the affine action on all eight common outside lines and all sixteen W inputs: 512 identities. The target's 196 last-mode symmetry cells are checked directly. Hence these transports preserve the actual target, every allowed full factor, and all necessary scalar premises. There is no independent opposite-mode normalization.

## Complete affine preimages and separate product certificates

Each product leaf begins with the full arbitrary-slot-matrix preimage of the 196 coefficient equations. Every pivot row is a bounded explicit XOR of original equations, has a unit own pivot and contains no other pivot. Free coordinates are exactly the complementary raw matrix coordinates. Substitution annihilates every original equation and maps each raw free coordinate to its own parameter. Conversely, the certified pivots force those expressions in any original solution, establishing complete affine coverage.

The same converse check is repeated after each set of minor-derived linear consequences. Across 860 systems the replay checks 79,038 certified pivot rows, 166,108 original equations and 57,952 free-coordinate unit identities. No substitution selects an uncertified subspace.

Product minors are checked with a separate polynomial representation: monomials are sets of variables, multiplication unions those sets and addition takes symmetric difference. Repeated variables therefore implement the explicitly binary identity z squared equals z. This does not use the primary verifier's mixed-coefficient positions. The replay reconstructs the 2,698 distinct selected minor polynomials, all 2,950 hint terms, and 1,138 exact minor XOR identities. Intermediate identities have exactly the stated affine terms; each terminal identity is the constant one. All 846 leaves end in contradiction: 834 in one round, ten in two rounds and two in three rounds. Zero slot matrices are permitted throughout.

Replay passed in 10.678 seconds without a solver or proof-history write; [independent_audit.json](independent_audit.json) records the result. The Boolean square reductions and complete binary line choices assert no extension-field result. Formal cover/semantic composition remains pending. The previous representative-five solver timeout remains the outcome of that run; this separate static proof supplies the new conditional obstruction. The certified global interval remains 18–19.
