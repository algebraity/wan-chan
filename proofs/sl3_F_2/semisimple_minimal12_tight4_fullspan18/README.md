# A tight SEM-four point forces full selected inside span

Consider an ordinary decomposition of actual `sl3(F2)` with at most eighteen terms. Let `x` be rank-four SEM, `W=ker(M_x)`, and suppose exactly twelve selected factors `B` are live on `W`. If `wt_B(x)=4`, then the **full eight-coordinate selected columns** on those twelve slots have rank eight.

This excludes the rank-seven inside-span subcase, not the entire selected weight-four branch or the entire SEM12 escape. No opposite weight-five trigger, no-FLAG-five/all-FLAG-live-fourteen theorem, global minimum-six premise or code classification is used. Full lifts and original zeros/repeats remain free.

## The hypothetical rank-seven configuration

Write `J` for the twelve selected live slots and `I` for the six complementary slots, padding zeros if necessary. The independently reviewed [full inside-span theorem](../semisimple_minimal12_inside_full_rank18/README.md) gives rank at least seven. Suppose it is exactly seven, with common input kernel `span(v)`. That theorem proves:

* `v` is actual rank four outside `W`, and `wt_B(v)=4`;
* `U=W intersect ker(M_v)` has dimension two;
* both full opposite outside spans equal `Ann(U)`, of dimension six.

Set `P=span(x,v)`. Let `K={j in J:B_j(x)=1}` consist of four slots, and set `R=J minus K`, of size eight. Tightness at `x` puts all full `A_K,C_K` columns in `Ann(W)` and makes each four-column family independent. Minimality on `J` gives `A_J(x)=C_J(x)=0`. By definition all `B_R` annihilate `x` and, since `v` is the selected inside common kernel, also `v`.

The literal actual geometry checks all 336 possible `(x,v)` pairs: `P` and `U` are disjoint two-spaces, every member of `P` commutes with every member of `U`, the common contraction radical of `U` is exactly `P`, and the actual pencil on `U` has inherited rank floor eight. Its three nonzero inputs all have rank-four contractions. These statements are verified directly rather than assuming a simultaneous normalization of `x,v`.

## The eight R terms are minimal on U in both opposite modes

The full outside `A_I,C_I` annihilate `U`. The tight four-column families `A_K,C_K` also annihilate `U`, since `U subset W`. Thus only the eight terms `R` contribute to a restriction in either opposite mode to `U`. The rank-eight pencil floor makes both displayed restrictions minimal. In particular every one of their restricted `A_R,C_R` factors is nonzero, and their pair-product families are independent.

Because `tau(U,P,V)=0` and the tensor is symmetric, contraction at any `p in P` and pair independence force

`A_R(P)=B_R(P)=C_R(P)=0`.

For example, minimality of the first-opposite `U` restriction forces `C_R(P)=0`; minimality in the other opposite mode forces `A_R(P)=0`. The selected `B_R` vanishing was already known. This step retains all factor values outside `P`; it does not assume a full tensor on a fixed quotient is alternating.

## At most one extra selected factor is live on U

Two families cannot both have point weight four at the same actual rank-four input in an at-most-eighteen-term decomposition. Their tight four-slot supports are disjoint, since an active opposite column annihilates that input's radical. The third family would then have at least eight zeros on that radical and at most ten live slots, below its inherited one-mode rank lower bound of at least twelve.

Apply this fact at `v`, where the selected weight is four. Each opposite point weight is at least five. The four selected `v`-active slots are in `I`; call them `K_v`. Their full opposite columns annihilate `v` tightly. The eight `R` columns also annihilate `v`. Consequently the opposite point weights at `v` come only from `K` and the two slots `I minus K_v`, and at least three columns of `A_K` evaluate to one at `v`.

For `u in U` and any input `z`, the identity `tau(v,u,z)=0` has contributions only from `K`: the selected outside factors vanish on `U`, and the first-opposite `R` factors vanish at `v`. It gives

`sum_(i in K) A_i(v) B_i(u) C_i = 0`.

The four full `C_K` columns are independent. Therefore every `B_i|U` with `A_i(v)=1` is zero. At least three of the four are zero, leaving at most one selected restricted covector on `K` live on `U`. Denote this possible extra covector by `delta`; it may initially be zero.

The global first and third opposite point weights on `U` come only from `R`. The selected point weights on `U` are the `R` point weights plus the single binary evaluation `delta(u)`.

## No opposite point on U has weight four

Suppose `wt_A(u)=4` at a nonzero `u in U`. Its four active `R` slots form a tight decomposition, so both opposite full columns vanish at `u` there. The third-family point support lies in the remaining four `R` slots and has size at least four, hence is exactly those four. Its own tightness forces the selected `B` evaluations to vanish on those four slots as well. Thus all selected `R` evaluations at `u` vanish. The only possible extra selected contribution is `delta(u)<=1`, contrary to the actual rank-four slice. The same argument excludes third-family point weight four.

All three nonzero `U` points therefore have both opposite weights at least five. Each family has exactly eight nonzero restricted covectors on the binary two-space `U`; each contributes two to the sum of the three point weights. The sum is sixteen, so each family's three point weights are precisely `5,5,6`.

## A weight-five point requires the extra selected covector

Suppose `wt_A(u)=5` on a set `S` of five `R` slots. The third-family weight is at least five on the same eight slots, so at least two of its active slots lie in `S`. In particular its active full columns do not all annihilate `u`.

The rank-four slice on these five slots is near-tight. Its two active radical restriction ranks have sum at most one. Since `u` belongs to its own radical, the third-side rank is nonzero. The selected-side restriction must therefore be zero. Every `B_i`, `i in S`, annihilates `u`, leaving at most three selected `R` slots active at `u`.

The actual selected point weight is at least four and can exceed that `R` count by at most `delta(u)<=1`. Thus

`wt_(B_R)(u)=3` and `delta(u)=1`.

The same conclusion holds whenever the third-family point weight is five, by swapping the opposite modes. This uses the generic near-tight matrix defect inside a case analysis; no original near-five trigger is assumed.

## The last binary count

Each opposite family has weight five at two of the three nonzero `U` points. The union of these two sets must be contained in the support of `delta`. It follows that `delta` is nonzero, its two-point support equals both five-point sets, and the remaining point has opposite weights six.

Let `L` be the number of selected `R` factors live on `U`, allowing zero restrictions and repeats. At the two points in the support of `delta`, their point weights are both three. Their total point-weight sum is `2L`, so their weight at the third point is `2L-6`. That weight cannot exceed `L`, hence `L<=6`.

On the other hand, the selected pencil on `U` has exactly `L+1` live slots: the `R` slots and the one extra covector `delta`; all selected outside factors vanish. The inherited rank-eight pencil floor forces `L>=7`. This contradiction eliminates the rank-seven inside-span case. Since rank at least seven was already established, the full selected inside rank must be eight.

## Replay and scope

The verifier checks the literal 336 reciprocal-pencil geometries, their 24,192 cross coefficients, their joint radicals and rank-eight pencil witnesses. It also checks the three possible eight-live binary two-space codes with minimum point weight five, all thirty-six pairs of opposite code profiles and extra-covector supports, and the last two numeric contradictions. The generic support and rank-defect arguments are written above; these small tables are not claimed to classify all SEM12 algorithms.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_tight4_fullspan18/verify.py`.

- Data SHA256: `16b4a134a713f2e940ef9fa3ee5b550e827adacb4365fe0ac459fdf192891f55`.
- Verifier SHA256: `13cee6756e79253200d1496c92b012f6758085d763453c68525393fa6be646e3`.
- Full inside-span dependency data/source: `8c2b165ff12350246ab333b3cb2c398db565e22e167471d8b7ad375fd8f1e938` / `1d4eb7eaa0e68fa669903b8b69a333fece67ba1c1c58814a8b090511f9bd8934`.

Local replay and Agent2's [independent review](ANALYTIC_INDEPENDENT_REVIEW.md) pass. Its separate actual-matrix audit checks all 336 candidate pairs and cross coefficients, the three profiles, all support cases, and the near-slice intersections without importing this verifier. Formalization remains pending. The full selected rank-eight case remains open. No solver, production admission or global rank-nineteen claim is made.
