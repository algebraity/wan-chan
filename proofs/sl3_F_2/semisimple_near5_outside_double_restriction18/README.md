# The six outside terms have a rank-one double restriction

Consider an ordinary decomposition of the actual `sl3(F2)` tensor with at most eighteen terms. Let `x` be a rank-four SEM input, let `W=ker(M_x)`, and suppose exactly twelve factors of the selected family `B` are live on `W`. Suppose an opposite family has `A(x)=5`.

Let `J` be the twelve selected live slots and `I` their complement. Pad with zero terms if necessary so that `I` has six slots; this changes no factor assumption or tensor identity. Define the contribution of these six terms on the double restriction by

`F_I = sum_(i in I) (A_i|W) tensor B_i tensor (C_i|W)`.

Then `C(x)` is five or six and **the ordinary tensor rank of `F_I` is at most one**. If `C(x)=5` and its omitted slot in `I` differs from the slot omitted by `A(x)=5`, then `F_I=0`.

This is a necessary condition on a full completion, not an exclusion of SEM12 or of any selected point weight. In particular it also applies when `B(x)` is four, five, six or seven, without classifying those selected profiles. It uses neither the new no-FLAG-five/all-FLAG-live-fourteen theorem nor a global minimum-six premise. Every full factor lift remains free. No bound is transferred from `F2` to an extension field.

## Minimality and the outside support

The actual SEM restriction `tau|V x W x V` has ordinary rank at least twelve. Its twelve displayed live terms are therefore minimal. Both relevant pair-product families are independent: a dependence would permit absorption of one term and give at most eleven terms. Since `x` is in the radical of `W`, the contractions

`tau(x,W,V)=tau(V,W,x)=0`

force `A_i(x)=C_i(x)=0` for every `i in J`. All slots active at `x` in these two families consequently lie in `I`. By definition every full `B_i`, `i in I`, annihilates all of `W`.

The matrix slice has rank four, so `C(x)>=4`, and the six-slot bound gives `C(x)<=6`. If `C(x)=4`, tightness puts its four full active `A` columns in `Ann(W)`. They therefore evaluate to zero at `x in W`, making their four slots disjoint from the five `A(x)`-active slots. Nine distinct slots cannot fit in `I`. Thus `C(x)` is five or six.

Write `S={i:A_i(x)=1}`, so `|S|=5`, and let `r` be the remaining slot in `I`. The full columns `B_i`, `i in S`, span `Ann(W)`: they all belong to this four-dimensional space, and their rank is at least the rank-four slice. Hence they have rank four and a one-dimensional relation space.

The actual double contraction `tau(x,V,x)=0` gives

`sum_(i in S) C_i(x) B_i = 0`.

This determines that unique relation, including its zero coefficients. It does not discard zero or repeated original factors.

## When the active C support contains S

This covers both `C(x)=6` and the weight-five case with the same omitted slot. Here `C_i(x)=1` on `S`, so

`sum_(i in S) B_i=0`.

The unique relation on these five columns is the all-ones vector. For every `w in W`, the zero slice `tau(x,V,w)=0` yields

`sum_(i in S) C_i(w) B_i=0`.

Therefore all five full covectors restrict to one common covector `c` on `W`: `C_i|W=c` for `i in S`. It satisfies `c(x)=1`.

Set `epsilon=C_r(x)`. The other zero slice, `tau(w,V,x)=0`, together with `C_J(x)=0`, gives the full middle-factor identity

`sum_(i in S) (A_i|W) tensor B_i = epsilon (A_r|W) tensor B_r`.

Substituting this into the six-term double restriction proves the exact formula

`F_I = (A_r|W) tensor B_r tensor (C_r|W + epsilon c)`.

Both outside covectors of this single term annihilate `x`: the first because `r` is `A(x)`-inactive, and the third because its value is `epsilon+epsilon`. The middle covector is the **full** original `B_r`, not a projection or a fixed lift. If any factor in the formula is zero, the tensor is zero; otherwise it has rank one.

## Different omitted slots at C weight five

Let `s in S` be the slot omitted by `C(x)`. Its active set is `K union {r}`, where `K=S minus {s}` has four elements. The unique relation on `B_S` is now the indicator of `K`:

`sum_(i in K) B_i=0`.

Its nonzero coefficients are all one. Thus the equations `tau(x,V,W)=0` force `C_i|W=c` on `K` and `C_s|W=0`. The five full columns `B_i`, `i in K union {r}`, also have rank four, by the rank-four slice at `C(x)=5`. Their unique relation is the same indicator of `K`. The equations `tau(W,V,x)=0` therefore force `A_i|W=a` on `K` and `A_r|W=0`.

The contribution of `K` cancels because its full `B` columns sum to zero. The slot `s` contributes zero because its `C` restriction is zero; slot `r` contributes zero because its `A` restriction is zero. Hence `F_I=0`.

The zero assertions here concern restrictions to `W` only. The corresponding full factors and every contribution involving inputs outside `W` remain unrestricted.

## Limitation when all selected-factor lifts remain free

The rank-one condition alone does not exclude a local twelve-term restriction algorithm. On the three-dimensional quotient `W/span(x)`, every actual middle slice is alternating. The restriction with all three inputs in `W` already has the full three-dimensional `Alt3` slice space. Thus the projected pair span of any genuine local algorithm contains every actual double-`W` slice. Each of the four independent extension coordinates of the selected `B_J` factors can be chosen to reproduce its target slice with outside contribution zero. This observation preserves all full selected-factor lifts and explains why additional full-tensor or FLAG-radical coupling is still required.

The normal form records how the outside frame must behave in an eventual completion. It does not turn a projected restriction into a negative certificate or claim that the rank-one condition, considered in isolation, improves the local rank-twelve lower bound.

## Exact small row calibration

The proof above is algebraic and does not assume a classification of restricted algorithms. The verifier supplies a separate, small calibration of the row identities.

There are seven possible weight-five-or-six `C(x)` indicators on the six outside slots after `A(x)` is labeled `111110`. The five unequal omission patterns are explicitly transported to one another by whole-term permutations. For the containing-support case, choose any four of the five independent-frame columns as a basis of `Ann(W)`. The five columns become `[1,2,4,8,15]`; the sixth column ranges over all sixteen vectors, including zero and repetitions. Both values of `epsilon` are retained. For the unequal-omission case the four-circuit columns become `[1,2,4,7]`, the first additional column is `8`, and the other additional column is any of `8,...,15`. This covers all its possible repetitions and is a basis choice in `Ann(W)`, not an assumed actual-tensor automorphism.

For each column list the verifier enumerates all rows satisfying the two necessary zero-slice equations. All 640 row pairs satisfy the exact rank-one formula or the exact-zero formula. A nonzero rank-one row calibration is retained, explicitly labeled as a check of these equations only; it is not an actual tensor or full completion witness. Thus the generic upper bound is not silently replaced by an asserted universal zero condition.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_outside_double_restriction18/verify.py`.

- Data SHA256: `35be5648e66f3b8a7e049b432c697d1c09cb2931bbeb752eec9964b6fa12ac08`.
- Verifier SHA256: `6641048a0fd79fcd6bef02c9b86ee99ddb6da23c0ae4c93b72ea8017ad41a8b1`.
- The canonical SEM lower record is inherited from `minimal_restriction_live18/data.json`, hash `d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482`.

Local row replay and Agent2's [independent review](ANALYTIC_INDEPENDENT_REVIEW.md) pass. Its separate audit checks all seven support patterns, forty column lists and 640 row pairs without importing this verifier. Formalization remains pending. No solver or repository admission is involved, and the global rank interval stays eighteen to nineteen.
