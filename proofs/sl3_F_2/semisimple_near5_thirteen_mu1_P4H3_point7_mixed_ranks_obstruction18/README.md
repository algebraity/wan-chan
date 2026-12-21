# Mixed active ranks are impossible at P4/H3 own-seven

In the precise binary mu-one P4/H3 form, selected `B(x)=7` cannot have opposite active W restriction ranks `(1,2)` or `(2,1)`. This proof keeps all original full factors and uses the separately reviewed analytic no-FLAG-weight-five theorem. It covers both mixed orientations independently, including zero projected factors and all full Ann(W) lifts.

This is a scoped ordinary at-most-eighteen statement. The `(1,1)` case has a separate proof. Their composition is separate from this static mixed-rank package. There is no whole P4/H3 or global rank-nineteen claim, and no extension-field claim.

## Reduction to an actual local ten-term restriction

Use the original I5/H3/G10 slots and the full coordinates of the [precise form](../semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/README.md). The selected I restrictions vanish on W, and the selected H restrictions are all the nonzero even covector beta. On the physical central hyperplane `E=ker(beta) in W`, only the ten original G slots contribute to `tau(V_A,E_B,V_C)`.

The inherited [standalone actual central-hyperplane theorem](../semisimple_central_hyperplane_exact10_F2/README.md) gives ordinary rank exactly ten for every one of these local restrictions. Thus all ten selected G restrictions on E are nonzero: a zero selected restriction would leave at most nine products. Their repeats are retained. All full original A_G and C_G factors annihilate x, with no additional choice of their N lifts.

The [complete center-conditioned first-profile cover](../semisimple_central_hyperplane_ten_center_profiles_F2/README.md) has three actual classes. Their necessary ten-term profile counts are 281, 6 and 21, and the center caps are eight, four and six. Center seven therefore forces the low class. Actual inner tensor automorphisms transport all 84 possible low central hyperplanes to the canonical description

`x=64, W=[1,4,64,128], E=[4,64,128], U=[1,4,128]`.

The source freshly enumerates all 8,008 length-ten multisets of the seven nonzero E covectors in each of the three classes, with the inherited actual point and pencil floors, and matches the complete frozen profile lists. The low class has exactly fourteen center-seven profiles, at indices

`9,16,39,54,56,68,69,71,116,143,149,163,164,171`.

Six of them, indices `9,16,56,71,149,171`, assign selected weight five to the physical FLAG input 4. The analytic [FLAG-five exclusion](../flag_near5_exclusion18/README.md) excludes precisely these six profile cases here. The remaining eight profiles are kept in full. No new global minimum-six or first-code completeness assumption is introduced.

## Complete opposite-factor domains

Write K for the seven G slots with selected x evaluation one and R for the other three. In orientation `(1,2)`, the A_K restrictions lie in one of the seven nonzero lines in the common quotient `(W/<x>)*`, and the C_K restrictions lie in one of its seven planes. Orientation `(2,1)` reverses these two upper domains. This gives 98 ordered choices per near orientation. Every upper preimage includes zero and all its N lifts; no slot is required to have a nonzero projection. Original R factors range over all of Ann(x).

For each of the eight first profiles, compute the seven actual selected point weights inside E. At a point whose selected weight equals the actual contraction rank, ordinary tightness puts every active full A and C factor in the actual image Ann(radical). At a point whose selected weight is one greater than the actual rank, the full matrix-product rank inequality forces at least one active opposite radical restriction to vanish. Both zero-side orientations are enumerated. If both vanish, the expression lies in both children, which is harmless. No positive-rank or nonzero-column premise is used in this near split.

Intersecting these linear full domains yields the complete 4,704 ordered contexts. The source checks this exact set and order, including all near words and both active-rank orientations. It does not quotient by R slot permutations or physical mode transformations.

## The exact affine slot-matrix relaxation

Choose explicit bases for each full A and C slot domain. For each original G slot, replace its one outer product by an arbitrary matrix in the product of those two domain spaces. This enlarges the set of possibilities while retaining every actual factor product. It is an enlargement of opposite slot matrices only; selected first restrictions stay those of the original sorted G slots.

The three E inputs and eight A and C inputs give exactly 192 actual tensor coefficient equations. The checker reconstructs every equation from the separate flat 3-by-3 trace-tensor implementation and the literal domain bases. It retains all coordinates of every rectangular slot matrix. Original selected B lifts outside E do not enter this restriction and remain unrestricted.

For 4,528 contexts, an explicit bounded bitset specifies an XOR of these original 192 equations whose left side is zero and right side is one. These are direct linear separators.

The other 176 contexts have consistent affine preimages. Their RREF expressions retain a displayed set of original free coordinates verbatim. Every original equation is checked after substitution. Conversely, any solution with the same free coordinates has a difference with zero free coordinates, and the witnessed triangular pivot equations force every pivot coordinate of that difference to zero. Thus the parameterization includes every original slot-matrix solution, not a chosen family of solutions.

An actual factor product has every two-by-two minor of each rectangular slot matrix equal to zero, including the zero matrix. Substitute the full affine preimage into all those minors. The finite variables are binary, so a repeated scalar parameter in a product satisfies `z*z=z`; distinct quadratic monomials remain distinct. This Boolean parameter reduction is explicit and limits the result to F2.

Every derived affine consequence has an explicit bounded XOR hint into the current list of original slot minors. The checker verifies exactly that XOR before imposing the consequence, reconstructs the full next affine preimage, and checks all substitutions. The final hint is an XOR equal to the ordinary constant one in the Boolean polynomial ring, contradicting that all actual slot minors vanish. No unrecorded polynomial elimination or negative matrix-rank oracle is trusted.

All 176 product leaves end in this checked constant-one contradiction. Together with the 4,528 original-row separators they cover all 4,704 contexts. The six FLAG-five profile exclusions account for the other complete center-seven profiles.

## Physical transport and scope

All 84 low central contexts have explicit actual forward and inverse input maps. The verifier checks all 43,008 full tensor transport coefficients, all 86,016 full-covector pullback pairings on W, exact inverse identities, and the exact low-class context set. These maps preserve arbitrary full covectors and original term labels; they do not use arbitrary independent GL changes of the physical tensor.

All I/H outside-frame parameters and remaining full equations are free throughout this local necessary-condition proof. All original B_K full lifts are free. Zero projected factors and repetitions are preserved, and no original product-factor independence is assumed beyond the inherited local rank-ten statement that rules out a zero local term.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Freeze and ordinary JSON round-trip replays passed in 45.904 and 23.655 seconds. The replay checked 456 full affine preimages, 131,632 raw minors and 3,736 explicit XOR hints. Data SHA256 is `6aef7636b4ff03d6622082943eaf0a0fda46535284ca5f82b1e96b573f6fedb2`; source SHA256 is `f81ef7f579ecce4a1d924ff03b77ffc70a6c239992f3ecde78db1c57fd3919eb`; certificate SHA256 is `3c4efaf1995bcdcf9c0a20d0cfedcf2337adb449fbd8602e75e426908ebed46c`.

The frozen certificate data and source are replayed without a solver. Independent mathematical and finite review passed in 16.205 seconds; see [the independent review](INDEPENDENT_REVIEW.md). It rebuilt all 4,704 cases, 94,080 full domains, 4,528 direct duals, 456 affine preimages with different pivots, 131,632 raw minors, 3,736 monomial-set XORs and all 84 physical transports. Audit source is `9856291805ddb3427330f3a0b52cb53f9145de3cad214f9e094fb8a8e717a101`; receipt is `3a556abc180ebe6f8bbf62e26f8f70f4dd99eaa577c0a9a1f96c1a5afb253734`. All primary bytes were preserved. Root replay and Lean composition remain separate obligations. The certified global interval remains 18–19.
