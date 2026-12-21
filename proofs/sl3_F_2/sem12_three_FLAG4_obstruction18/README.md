# A SEM12-live escape cannot have three tight FLAG slices

Consider an ordinary decomposition of actual sl3(F2) with at most eighteen terms. Let x be semisimple rank four, W its radical, and suppose a selected family B has exactly twelve factors live on W. The three FLAG inputs in W cannot all have B-weight four.

This is an actual conditional branch exclusion, not a complete exclusion of the SEM12-live escape. It requires no global minimum-six premise, no distinct original factors and no restriction on repeated selected covectors. The broader SEM research currently uses the analytically established no-FLAG-five/all-FLAG-live-fourteen conclusion, whose Lean composition remains pending. The subcase argument below is stated directly with its three weight-four hypotheses and does not derive a universal SEM radical rank thirteen. The certified global interval stays 18–19.

## Ordinary-decomposition necessity and disjoint supports

Normalize x to physical64 and use the actual radical basis `W=[1,4,64,128]`. Its three FLAG inputs are physical1,4,69, with W-local coordinates 1,2,7. Let J be B's twelve W-live slots. Every selected B restriction on J is a nonzero four-bit covector; selected restrictions on all other slots vanish on W.

The ordinary restriction to W has rank at least twelve. Its displayed twelve-term decomposition is therefore minimal, so both relevant pair-product families are independent. Contracting `T(x,W,V)=0` and its symmetric counterpart forces both opposite full covectors A_t and C_t to annihilate x for every t in J. Thus `Q=[1,2,4,8,16,32,128]` supplies all seven independent coordinates of each full opposite factor, not a projection that discards an unconstrained coordinate.

At any of the three selected FLAG-four slices, the four active opposite full columns form bases of the actual four-dimensional contraction image. They lie in the annihilator of that FLAG's radical. For each pair of these FLAG inputs, the two images intersect in the one-dimensional covector space spanned by physical128. If a slot were active at both inputs, both opposite columns would be the same nonzero vector128.

That is impossible in a tight decomposition of an alternating matrix: choose an input v dual to the four independent A columns at that slot. If A_t=C_t, then `M(v,v)=A_t(v)C_t(v)=1`, contradicting alternation. Hence the three selected active four-slot sets are pairwise disjoint. They are contained in J and have total size twelve, so they partition J. Their input sum is x, and consequently B(x)=12.

This support argument uses actual full columns, not restrictions that could coincide after projection. The optional all-FLAG-live-fourteen premise also shows each tight support is the exact zero-on-that-radical set of both opposite families, but that sharper zero-set assertion is not needed for the disjointness argument.

## Complete 125-element first-profile cover

For each selected restriction q on W, exactly one of its evaluations at local FLAG inputs 1,2,7 is one. There is one further free input bit, at local8. The only six possible nonzero q are therefore

`4,12 ; 5,13 ; 6,14`.

Each displayed pair has total multiplicity four, since it corresponds to one of the active four-slot sets. Choose the first multiplicity in each pair independently from 0,...,4. This gives exactly 125 distinct profiles and retains all repeats and both values of the fourth input bit.

Every profile must satisfy all fifteen actual matrix-rank floors and all thirty-five certified pencil capacities inside W. The data gives a specific violated point or pencil for every rejected profile: 118 point failures and six pencil failures. The only remaining split is `(2,2,2)`, with first list

`[4,4,5,5,6,6,12,12,13,13,14,14]`.

This small direct parameterization is the complete cover for this subcase. The much larger exploratory SEM12 list is not a completeness premise here.

## Two coefficient identity for the surviving profile

At the surviving first list, the tight W-local inputs are 1,2,7,11,15. Both active opposite factors annihilate their full actual radicals. Intersect these constraints with annihilation of x and express the complete domains on Q. The three slot types have identical opposite domains:

| Selected q | Complete allowed seven-bit domain basis |
|---|---|
| 4 or12 | 5,10,48 |
| 5 or13 | 8,16,68 |
| 6 or14 | 2,32,65 |

All extensions are covered because Q describes each full Ann(x) covector. The checker verifies every domain against all 128 covectors annihilating x.

Apply to the target tensor the sum of the two coefficient functionals

`T(128,16,2)+T(128,32,8)`.

Direct actual 3x3 multiplication gives values one and zero respectively, so the sum is one. In the selected first mode, only q with local8 evaluation one contribute: q=12,13,14. Write a_i,c_i for the seven coordinates of an allowed opposite pair on Q.

For q=12, its domain imposes `a4=a5` and `c1=c3`, so `a4*c1+a5*c3=0`. For q=13, `c1=a5=0`; for q=14, `a4=c3=0`. Thus every possible slot product contributes zero to this functional. The same follows for every generator of the arbitrary-slot-matrix domain; the certificate checks all 108 generators, including those used in zero products. Their sum cannot equal the actual value one.

The surviving first profile is therefore impossible, and the complete 125 cover excludes the three-FLAG-four subcase. The core coefficient identity is linear in slot matrices and uses no Boolean square reduction. The binary support/profile enumeration is not transferred to an extension field.

## Replay and remaining scope

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/verify.py` once the frozen data and verifier are present.

No solver is used. Every full-domain generator, point/pencil witness and actual tensor value has an explicit finite replay. Independent review and Lean composition require their separate reports. SEM12 cases with another selected FLAG weight remain open, as does the SEM thirteen-live near-five escape. No global rank-nineteen claim is made.

Own replay passed in 0.513 seconds. The [independent review](INDEPENDENT_REVIEW.md) passed in 0.428 seconds using separate flat 3x3 arithmetic, all 768 allowed products, the exact 125 cover and independently recovered actual SEM transports. Data SHA256: `b90ba01d83affa4da417c405e0685d4d407cffd90316c3100efabec59cadb6aa`. Verifier SHA256: `11d69cf009b0e3a8d007707d9ac12673e6c865bf25cfc4a481ec0cc9b02215c9`. The two actual coefficient values are `[1,0]`, and their sum is one. Formal composition remains pending.
