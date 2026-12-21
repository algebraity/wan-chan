# FLAG weight five forces a two-mode profile and a unique minimal-live family

In any at-most-18-term decomposition of the actual binary `sl3` tensor, at a FLAG input `x` the three factor-family weights have either **zero or exactly two entries equal to five**. If two entries are five, the remaining entry is four or lies between six and thirteen. The remaining mode has exactly 13 factors live on `W=ker M_x`, while the two weight-five modes each have at least 14 live factors.

In particular a weight-five family has its **own** radical-live count at least 14. Conversely a 13-live family at a FLAG input has both opposite weights exactly five and its own weight different from five. This is a necessary full-decomposition constraint, not a stronger unconditional restriction-rank bound. The actual one-mode FLAG restriction has rank exactly 13; its genuine upper witness remains valid. The unresolved C13-plus-five completion branch is not excluded by this result.

Zero and repeated factors are allowed. No global minimum-distance-six, factor distinctness, minimality of the original decomposition, or known lower-18 premise is used. The arithmetic statement itself forces length 18 when a weight-five trigger occurs. Formalization and production admission are pending; the global certified interval stays 18–19.

## Notation and established inputs

Write the padded factor-family weights at `x` as `a,b,c`, and their live counts on `W` as `L_A,L_B,L_C`. A term is live in a mode if that factor is nonzero on `W`. All nonzero actual FLAG contractions have matrix rank four, `x` belongs to `W`, and the one-mode restriction to `W` has tensor rank at least 13. Hence `a,b,c>=4` and `L_A,L_B,L_C>=13`. Since `x in W`, the own point weight is at most its own live count.

The proof uses the following already established implications.

* **Near contraction:** if a family has point weight five at this rank-four input, at least one opposite family annihilates `W` on every one of its five active slots. Therefore at least one opposite live count is at most `r-5<=13`.
* **Radical-live pair:** two different modes cannot both have live count 13 here when `r<=18`. The general minimal-pair argument requires `r>=rho+2d=13+2*4=21` if both restrictions are minimal.
* **Tight four:** point weight four forces both opposite live counts at least 14, by the strict-tight radical-live theorem.
* **High weight:** point weight at least six forces both opposite live counts at least 14, since `rho+weight>r`. This is the unconditional FLAG theorem already formalized for all at-most-18 decompositions.
* **Minimal restriction independence:** in a 13-term restricted decomposition of rank 13, every pair-factor family is linearly independent. Any nontrivial pair-product relation otherwise permits absorption into the third factor and deletion of one term, yielding rank at most 12.

The actual geometries and tight/high statements are pinned through `minimal_restriction_live18/data.json`. The radical-pair theorem is [radical_live_pairs19](../radical_live_pairs19/README.md), and near-five is also the rank/Sylvester step used in [flag_near5_frames18](../flag_near5_frames18/README.md). This proof invokes their precise rank-four/rho13/term-limit premises; it does not infer an unconditional rank-14 centralizer restriction.

## Proof of the near implication

For completeness, let `A(x)` be active on five slots and write `M_x=B C^T` on those columns. Both active column ranks are at least four, because the product has rank four. Sylvester's inequality gives `rank B+rank C<=5+4=9`. Thus at least one has rank exactly four. Its span is the image of `M_x` (or the image of its transpose), which is `Ann(W)`. Every one of that selected family's active columns consequently vanishes on `W`. All its `W`-live slots occur outside the five selected slots, so its live count is at most `r-5`. This argument permits zero terms and uses no distinctness.

## A 13-live mode forces both other weights five

Suppose `L_B=13` and let `J_B` be its live slots. Restricting the second mode to `W` gives a rank-13 tensor expressed by those 13 terms, hence a minimal restricted decomposition. The pair products `b_t|W⊗c_t`, `t in J_B`, are independent.

Because `W=ker M_x`, the tensor `T(x,W,V)` is zero. Contracting its first factors yields

`sum_(t in J_B) a_t(x) (b_t|W⊗c_t)=0`.

Independence gives `a_t(x)=0` throughout `J_B`. Symmetry and the analogous pair independence give `c_t(x)=0` there as well. Both opposite active sets therefore lie in `I=slots\J_B`, of size `r-13<=5`.

Both opposite weights are at least four. If either were four, the tight-four theorem would force `L_B>=14`; if either were at least six, the high-weight theorem would do the same. Thus they are both exactly five. They fill the entire set `I`, and in particular `r=18`. Their active sets coincide with `I`.

## A weight-five mode has a unique opposite 13-live mode

Now suppose `a=5`. The near implication forces at least one of `L_B,L_C` to be at most 13. The restriction lower bound makes that count exactly 13. Say `L_B=13`. The radical-pair theorem forbids `L_A=13` or `L_C=13`, so `L_A,L_C>=14`. The preceding argument gives `c=5` and confirms that A and C share the five slots outside `J_B`.

The remaining B point weight cannot be five. If `b=5`, the near implication would force either `L_A<=13` or `L_C<=13`, contradicting their established lower bounds 14. Since `b>=4`, it is four or at least six. Finally `b<=L_B=13` because `x in W`. The asserted profile follows.

This also proves the converse: whenever one mode has live count 13, both other modes have point weight five; applying the near result then gives the unique minimal-live mode and excludes its own weight five. The zero-or-two-five assertion follows by symmetry.

## Five-slot normal form remains an open branch

For the five shared active slots `I`, the B factors vanish on `W`; they span `Ann(W)`, since their contraction has rank four. Alternation at `(x,-,x)` gives `sum_(t in I) b_t=0`. The five columns therefore have rank four and their sole relation is the all-ones relation. Their corresponding A and C restrictions to W are each one common covector, with evaluation one at x: contracting `T(y,-,x)=0` for `y in W` places the five A evaluations in the one-dimensional kernel of the B-column map, and the C argument is symmetric.

These are precisely the five-slot frames used by the existing C13-plus-five completion queries. They allow zero original factors elsewhere and do not assert that any 13-term restriction algorithm can be completed. The earlier 30 fixed-frame searches timed out; this theorem supplies new necessary profile implications, not a refutation of those open cases.

## Data, replay and prospective guards

`data.json` copies the 21 FLAG inputs and four-row radical bases in the existing frozen order and pins the exact source artifacts. `verify.py` checks those records unchanged and enumerates the finite scalar implications above as a supplemental sanity check. It includes own-weight/live containment and verifies the upper bound thirteen on the remaining point weight. This scalar check does not replace the mathematical near, pair, independence or actual restriction-rank proofs.

Prospective guards may exclude exactly one or three point weights equal to five, and require own radical-live at least fourteen under a weight-five trigger. They may also impose `point weight!=5` on the selected 13-live family in a **full18 completion** query. No such guard is asserted for a bare rank-13 restriction witness, and this directory admits no solver packet.
