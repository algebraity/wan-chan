# Every central SEM three-space restriction has ordinary rank exactly ten

For all196 pairs consisting of a SEM input x and a three-space E with x in E inside its radical, the ordinary rank of tau restricted to E times V times V is exactly ten over F2. The lower bound is the [standalone central-space proof](../semisimple_central_hyperplane_lower10_F2/README.md). This package supplies explicit matching ten-term decompositions for every space. It does not determine the full tensor rank, whose certified interval remains18–19.

Three canonical algorithms at x=64 have first-input bases[4,64,128], [5,64,128], [1,4,64]. Their actual orbits have sizes84,84,28. Each stored triple has a three-bit first covector on its displayed basis and two full eight-bit opposite covectors. The upper bound follows from all192 direct physical coefficient identities for each algorithm. Both opposite spans have dimension seven and annihilate x, as the actual local tensor does.

The168 full input maps are explicitly invertible and preserve all512 coefficients of the actual trace-bracket tensor. For every transported E basis, the opposite covectors are pulled back by the inverse map. The verifier checks every transported algorithm directly on192 coefficients, retaining all original physical coordinates. The resulting centered-space set equals exactly the196-space set of the lower-bound theorem.

The explicit triples are proof witnesses. Their discovery through earlier restriction algorithms or bounded local searches is not a premise, and no solver is invoked by this package. Some ten-term first lists remain impossible even when another list gives a valid local algorithm; no completeness classification of all algorithms is asserted.

These sharp local controls are useful when imposing global completion constraints on the original eighteen terms. A valid local algorithm does not supply the missing full tensor coefficients. The three-space lower bound can rule out a support branch while its matching local ten-term algorithms remain valid.

Run `python -B proofs/sl3_F_2/semisimple_central_hyperplane_exact10_F2/verify.py` after freezing. Independent review and fresh root replay are separate from primary verification. Lean composition remains pending. No rank over the algebraic closure, global minimum-six theorem or exact full tensor rank follows here.
