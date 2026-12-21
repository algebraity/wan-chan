# Intrinsic code-19 tight-domain obstruction

`Main.lean` proves `Sl3Rank.CodeTightDomains.Code19.impossible` for an eighteen-term decomposition of a tensor on F2^8. Its first factors are exactly the canonical columns in the matching analytic package. The tensor is symmetric and alternating; every nonzero first contraction has rank at least four, and the nineteen listed selected weight-six inputs have contraction rank at least six. These hypotheses imply a contradiction.

The proof derives the opposite factor domains from tight-slice annihilation. Each of the eighteen domains is checked against all256 covectors by the Lean kernel. Tight column independence and alternation prove that every opposite pair is nonzero and unequal; no assumption on original opposite-factor minimality or distinctness is used. The diagonal tensor equations imply the frozen56-row delta system, and seventeen sparse XOR certificates force every delta to be zero or every delta to be one. The all-zero case has a common opposite covector in every term, hence contraction rank at most two.

In the all-one case each pair has one binary switch. The decomposition is identified exactly with the affine tensor formula. Seventeen necessary symmetry equations are checked against the exact source coefficient masks and right-hand sides used by the sparse certificates. Those certificates force the switch vector to be49365 or212778. Both exact contractions at the nonzero input31 are kernel-checked against the same eight-row matrix, whose rank is at most two by the proved binary elimination algorithm. This contradicts the rank-four floor.

The final theorem and every helper depend only on `propext`, `Classical.choice`, and `Quot.sound`. There are no native premises or `sorry`. The frozen analytic input is `proofs/sl3_F_2/code19_tight_domain_obstruction18/data.json`; its hash and all Lean sources are recorded in `verification.json`.

This is the intrinsic code obstruction. The actual factor-code classification and simultaneous invertible normalization have not yet been instantiated, and this directory does not by itself claim a new actual-tensor cut or a change to the certified18–19 interval.
