# Regular-nilpotent weight floor8 at length17 without distinctness

For every 17-term decomposition of the bracket tensor of `sl3(F2)`, in each of its three trace-covector families, every regular-nilpotent direction has evaluation weight at least8. This strengthens the earlier theorem by removing its unformalized factor-distinctness premise. It gives a verified necessary condition for rank17; by itself it does not improve the current rank interval.

## Previously proved inputs

We use the established rank lower bound17, which implies that no individual factor of a 17-term decomposition is zero (see `../minimal_factors17/README.md`). The trace form is nondegenerate and alternating, so all three modes have the same contraction and restriction bounds. The established elementary slice-rank floor is4 at semisimple rank4 directions and6 at rank6 directions; the separately established nilpotent-centralizer argument gives floor6 at the 21 rank-one nilpotent directions. Finally, we use the certified ranks of all binary pencils from `code/search/packets/pencil_ranks.json`; their Lean soundness is `pencil_weights17_sound` and its geometric restriction lemmas.

No distinctness of factors, no zero-sum-triple exclusion, no three-dimensional restriction bounds, and no inherited rank17 CNF packets are used.

## Proof

Fix a covector family `f_1,...,f_17` of a hypothetical decomposition. For `x` write `wt(x)=#{t:f_t(x)=1}`. For a plane `W=<x,y>`, write `live(W)=#{t:f_t|W !=0}`. Restricting the decomposition shows `rank(T|W)<=live(W)`. Over F2, counting the three nonzero points of a plane gives

`2 live(W)=wt(x)+wt(y)+wt(x+y)`.

Fix a regular-nilpotent direction `z`. The elementary contraction rank gives `wt(z)>=6`. It remains to exclude `wt(z)=w` for `w=6,7`.

Suppose one of these equalities holds, and retain the `n=17-w` factors that vanish on `z`. Their evaluation on `V/<z>` defines a binary code `D` of length `n`. Every plane through `z` has certified restricted rank at least8. If some nonzero vector of the quotient were in the evaluation kernel, the corresponding plane would have `live(W)=w<=7`, contradicting that pencil bound. Thus the evaluation map is injective, and `D` has dimension7 and128 words.

Each retained coordinate covector is nonzero on the quotient: it is a nonzero covector on `V` and vanishes on `z`. Consequently the dual code has no weight1 word. Coordinates may coincide; no exclusion of dual weight2 words is assumed.

Let `A_i` count nonzero codewords of weight `i`, for `1<=i<=n`. Then `A_i>=0`, `sum_i A_i=127`, and MacWilliams gives

`sum_i A_i K_1(i)=-K_1(0)`,

`sum_i A_i K_j(i)>=-K_j(0)` for `2<=j<=n`.

For a plane `W={z,y,y+z}`, the retained-coordinate word has weight `k=live(W)-w`; hence

`k>=max(R(W)-w, ceil((fl(y)+fl(y+z)-w)/2),1)=kmin(W)`.

Here `fl` is precisely the established floor6 at all directions except the 28 semisimple rank4 directions, where it is4. Since the quotient evaluation is injective, each of its127 nonzero vectors yields one nonzero word. Therefore for every `1<=k<=n`,

`sum_{i=1}^k A_i <= #{W through z:kmin(W)<=k}`.

The exact rational multipliers in `certificates.json` prove this system infeasible for `w=6` and `w=7`. They were discovered numerically but are accepted only by exact rational inequalities. The certificate criterion and its elementary proof are in `../quotient_macwilliams/README.md`: a nonnegative linear combination of the inequality rows plus arbitrary combinations of the equality rows has nonnegative coefficients and strictly negative right-hand side, which contradicts nonnegative variables.

The same multipliers apply to all42 regular-nilpotent directions: `verify.py` builds their plane constraints independently, verifies that every plane through each direction has rank>=8, and checks each of the two rational certificates for every direction. Thus neither weight6 nor weight7 occurs, and the contraction bound forces `wt(z)>=8`.

## Exact replay and formalization

Run `python3 proofs/sl3_F_2/floor8_nonzero17/verify.py` from the repository root. The checker uses Python's standard-library exact integers and `Fraction`; it invokes no optimizer or SAT solver. It recomputes regular-nilpotent and rank-one nilpotent directions directly from the matrices, expands all70 pencil representatives under the336 explicitly checked symmetries, rebuilds each LP, and verifies all84 instances. `verification.json` records the resulting exact certificate margins and input hashes.

Agent3 completed the formalization and [semantic audit](../../../lean/sl3_F_2/floor8_nonzero17/README.md). The accepted theorem is `Sl3Rank.Sl3.floor8_regular17_unconditional`; `floor8_all17` combines it with the established order-7 floor. The relaxed local hypothesis requires nonzero coordinates at dual distance>=2 and distinct coordinates only at dual distance>=3. All84 new finite checks are accepted by `decide +kernel`, and the semantic audit explicitly records the inherited native-check axioms and source hashes. The theorem applies to every17-term decomposition in every mode, with no nonzero or distinctness hypotheses left to the caller.
