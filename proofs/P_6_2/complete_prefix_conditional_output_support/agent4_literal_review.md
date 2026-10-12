# Complete three-bit literal correspondence

The [independent literal record](agent4_literal_review.json), reproduced by [independent_literal_verify.py](independent_literal_verify.py), compares all 1,925,703 ordered clauses and 21,853,143 signed literals for both the ordinary tensor allocation and the shifted standalone profile allocation. The packet adds no variables: it uses the existing three 247-state prefix parity blocks.

Independent closed-form identifiers match all 765 prefix atoms and 3,315 tail atoms in each allocation. The main prefix blocks start after variable 22,232; the shifted profile blocks start after variable 3,495. Main singleton guards use actual prefix output degrees 1 through 8. Profile singleton guards use the first 24 primary bits; tail primary coordinates and old parity states have the exact sign-preserving index shift of 24.

All 64 three-bit guard truth cases confirm that every guard is false precisely when the actual prefix word equals the record's word. Exhaustive cardinality checks cover 40,960 tail words across lower bounds two through six. The unchanged [saved-minor review](agent4_review.json) independently authenticates every actual inverse minor and typed field. Full generic closure, standalone formula projection and any refutation remain separate requirements; this literal review supplies no rank conclusion.
