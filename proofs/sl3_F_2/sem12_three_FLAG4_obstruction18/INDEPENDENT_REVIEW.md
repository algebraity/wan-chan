# Independent review of the SEM12 three-FLAG-four subcase

PASS. The claimed subcase exclusion follows from the existing rank-twelve lower bound for the actual SEM one-mode restriction, the tight-alternating support lemma, the complete 125-profile cover, and the displayed linear separator. The new no-FLAG-five/all-FLAG-live-fourteen theorem is surrounding research context and is not needed for this particular exclusion. The result does not classify or exclude the other SEM12 profiles.

The [independent replay](independent_audit.py) imports no primary verifier or actual-tensor helper. It implements the eight trace-zero matrix basis elements as flat `3 x 3` binary matrices and reconstructs the contractions directly. It preserves the frozen primary data and verifier.

The minimality step is semantically sound: the twelve selected live slots give a twelve-term decomposition of a restriction whose ordinary rank is at least twelve. A dependence in either relevant pair-product family permits absorption of one slot and contradicts this bound. Contracting at the central input therefore makes every opposite full covector in those twelve slots annihilate `x`. This conclusion is necessary even when original full factors were allowed to be zero or repeated. The seven-input complement `Q` consequently specifies the entire opposite factor; no full extension is lost.

At a selected tight FLAG slice, the four opposite columns span its full actual image. A slot shared by two such tight slices would force its opposite factors into their common image line. Tightness makes them nonzero and the generic alternating lemma prohibits proportional paired factors. The three active supports are thus disjoint, partition the selected twelve live slots, and force selected weight twelve at their SEM sum. Exactly one FLAG evaluation per selected slot leaves precisely the six covectors `4,12; 5,13; 6,14`. Three independent splits of four slots give all 125 profiles. Sorting these twelve covectors is a whole-term permutation only; all repeated covectors and both values of the remaining input bit are retained.

The independent replay reconstructs all fifteen actual point floors and all thirty-five inherited certified pencil floors. It checks each of the 124 stored exclusion witnesses, with exactly 118 point failures and six pencil failures. The sole survivor is the split `(2,2,2)`. The larger exploratory 9,657,700-multiset enumeration is not read or used.

For the survivor, the audit tests all 128 full covectors annihilating `x` at each of the twelve slots against the actual radicals of the five tight inputs. The complete compressed domains are exactly the three-dimensional spaces stated in the README, on both opposite sides. It then checks all 108 arbitrary slot-matrix generators and, more strongly, all 768 pairs of allowed domain vectors, including zero vectors. Every such slot product is annihilated by the two-coefficient separator. Independent multiplication gives actual values `[1,0]`, with sum one. Thus the linear relaxation already contradicts the target, before any additional factor conditions are imposed. There is no Boolean square reduction in this contradiction.

All 28 stored canonical-to-SEM maps are checked on their eight independent images, their radicals and three FLAG inputs, and all 14,336 tensor coefficients. The audit also independently finds 28 inner `GL3(F2)` conjugacies in the reverse direction and checks another 14,336 coefficient identities. Hence the canonical argument covers every actual SEM input, without an unsupported orbit assertion.

Frozen data SHA256: `b90ba01d83affa4da417c405e0685d4d407cffd90316c3100efabec59cadb6aa`.

Frozen primary verifier SHA256: `11d69cf009b0e3a8d007707d9ac12673e6c865bf25cfc4a481ec0cc9b02215c9`.

Independent verifier SHA256: `12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef`.

The independent replay passed in 0.428 seconds. The theorem remains a binary, local subcase result pending formalization. No solver, global minimum-six premise, code catalogue, new repository admission or global rank-nineteen claim is involved.
