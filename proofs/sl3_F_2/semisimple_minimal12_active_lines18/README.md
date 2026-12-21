# Semisimple minimal twelve-live restrictions force active radical lines

Let an ordinary decomposition of actual `sl3(F2)` have at most eighteen
terms. Fix any rank-four semisimple input `x`, and put
`W=ker tau(x,-,-)`, a four-dimensional radical containing `x`.
Assume a selected family `B` has exactly twelve terms live on `W`. Write
`J={t : b_t|W !=0}`. Then:

* Each of the two other families has global `W`-live count at least thirteen.
* Every `a_t,c_t` with `t in J` annihilates `x` and is nonzero.
* If `wt_B(x)=6`, both active opposite restriction matrices on `W` have
  rank one, both full active matrices have rank five, and each restriction
  line occurs on at least two of the six active slots.
* If `wt_B(x)=7`, at least one active opposite restriction matrix has rank
  one. Either family chosen with rank one has at least two nonzero
  restrictions on the seven active slots.

All these lines annihilate `x`. In any fixed basis of `W` there are exactly
seven possible nonzero line values, given literally for every one of the
twenty-eight semisimple inputs in [data.json](data.json). The two line
choices at weight six are independent. At weight seven the cover chooses
one of the two opposite families and its line; it does not require both
families to have rank one.

No near-five trigger, global minimum-distance assumption, no-FLAG-five
theorem, nonzero factor ansatz, or distinctness assumption is used. This is
not a claim that the unrestricted semisimple centralizer tensor has rank
thirteen: its rank is twelve, and explicit positive algorithms are preserved
in [semisimple_centralizer_rank12_witness](../semisimple_centralizer_rank12_witness/README.md).

## Why both other live counts are at least thirteen

The existing lower bound for the ordinary rank of each one-mode restriction
to `W` is twelve. The existing radical-live-pair theorem implies that two
different modes cannot both attain that minimum in an at-most-eighteen-term
decomposition. One way to use its sharper form is: if one mode is minimally
twelve-live and another is minimally twelve-live, then

`r >= rho + wt_third(x) + rank M_x >=12+4+4=20`.

Here all three point weights are at least the matrix rank four. Thus the
two modes other than the selected twelve-live mode each have at least
thirteen live terms. This invocation uses only the already reviewed
[radical-live-pair theorem](../radical_live_pairs19/README.md), and not the
new FLAG near-five exclusion.

## Minimality on the twelve selected terms

Restricting the selected mode to `W` gives a twelve-term expression for a
tensor of ordinary rank at least twelve. Every term in this expression is
therefore nonzero, and each pair-product family is linearly independent.
Indeed, a dependence among one pair-product family allows one term to be
absorbed into the remaining singleton factors, yielding at most eleven
terms.

Since `x` is radical and the tensor is symmetric, contracting either of
the other modes at `x` gives zero on the selected `W` restriction. Pair
independence consequently gives

`a_t(x)=c_t(x)=0` for every `t in J`.

Every `B`-active slot at `x` belongs to `J`, because `x in W`.

## Rank defect on the active block

Let `I={t : b_t(x)=1}` have size `k`, and put

`p=rank(A_I|W)`, `q=rank(C_I|W)`.

If `p=0`, the first family has at most `r-k` live terms on `W`. For
`k>=6`, this is at most twelve, contradicting the previous live bound
thirteen. Hence `p,q>=1`. As all active columns annihilate `x`, also
`p,q<=3`.

The actual rank-four matrix factorization is `M_x=A_I C_I^T`. It annihilates
`W` on both sides. The generic radical-defect inequality gives

`4 <= k-p-q`.

For clarity, if `P=A_I|W` and `Q=C_I|W`, then
`im C_I^T` lies in `ker P`, while `im Q^T` lies in
`im C_I^T intersect ker A_I`. Therefore the rank of the product is at most
`k-rank P-rank Q`. This is the same generic inequality already formalized
in `lean/sl3_F_2/plane65_radical_defect19`.

At `k=6` the only positive pair is `(p,q)=(1,1)`. At `k=7` the possible
pairs are `(1,1),(1,2),(2,1)`, so at least one rank is one. Moreover the
image `Ann(W)` of `M_x` is contained in both full active column spans.
Taking the quotient by this four-dimensional image shows exactly

`rank A_I=4+p`, `rank C_I=4+q`.

In particular at weight six both full ranks are five.

## Supports of the lines and the weight-six parity condition

Over `F2`, a rank-one restricted matrix is `u P^T` with `u!=0` and a
nonzero binary indicator `P` of the slots that do not vanish on `W`.
Restricting the matrix factorization in that mode gives `C_I P=0`.
Every column of `C_I` is nonzero, by minimality on `J`; hence `P` cannot
have singleton support. This proves the support lower bound two, including
the weight-seven case.

At weight six write the two indicators as `P,Q`. The full opposite
matrices have rank five on six columns, so

`ker C_I=span(P)`, `ker A_I=span(Q)`.

Restricting `C_I P=0` further to `W` gives `P dot Q=0`. Thus the two
nonzero restriction supports meet in an even number of slots. No
realizability claim for every such marker pair is made.

## Verification and status

The finite verifier reconstructs all twenty-eight actual contractions by
direct three-by-three matrix multiplication, checks the copied canonical
radical bases, checks all seven line values and their vanishing at `x`,
and verifies the scalar rank-pair and six-marker tables. It introduces no
solver clauses. The generic argument above supplies necessity; the finite
tables supply literal line-choice coverage.

```sh
PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_active_lines18/verify.py
```

Own direct-data replay passed in 0.974 seconds. Independent direct-matrix
review passed in 0.043 seconds; see
[INDEPENDENT_REVIEW.md](INDEPENDENT_REVIEW.md). The Lean composition is
pending. This package prepares necessary constraints only and does not exclude the entire
semisimple twelve-live branch or change the full tensor's certified
eighteen-to-nineteen interval.
