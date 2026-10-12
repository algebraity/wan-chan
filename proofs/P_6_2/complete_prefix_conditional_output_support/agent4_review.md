# Independent actual-minor and typed-data binding

The [review record](agent4_review.json), reproduced by [independent_verify.py](independent_verify.py), checks every one of the 2,040 pairs `(q,t)` and reconstructs its minor from actual output coordinate `i+j`. Row XOR multiplication checks both inverse orders: 59,595 actual minor entries and 119,190 inverse-product entries. Projection recovers `q`, and the actual eleven-coordinate words are exactly the complement of the eight-element evaluation span.

Every constructor field in the frozen [typed data](../../../lean/P_6_2/complete_prefix_conditional_output_support/Data.lean) matches the certificate, including 51,804 integer fields and the return-field order. The lower-value distribution is `2:9, 3:47, 4:192, 5:768, 6:1024`. Each lower rank follows directly from its saved inverse minor; a native rank upper bound or maximality claim is unnecessary.

The complete selected lower table dominates the unchanged unconditional table and every saved unary condition. It exceeds their combined unary envelope in 860 cases: by one in 843 cases and by two in 17 cases. This confirms the complete three-bit scope can retain constraints lost by the smaller relaxation.

The actual prefix-killing contraction argument and guard polarity are sound: when all three actual prefix bits match a record, its contraction rank is bounded above by actual tail support and below by that minor. The new states, when needed, have a simultaneous extension retaining every previous assignment value. Formal closure, executable literal mapping, standalone projection and any refutation still require separate verification. This review supplies no global rank conclusion.
