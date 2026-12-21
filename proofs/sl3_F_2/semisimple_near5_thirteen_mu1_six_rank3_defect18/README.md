# Strict opposite live counts in the mu-one point-six rank-three-defect case

Use the precise SEM13 near-five notation from the [nonzero-relation refinements](../semisimple_near5_thirteen_nonzero_relation_refinements18/README.md). Assume `mu=1`, `C(x)=6`, and specifically the outside kernel has support `P2` while the inside relation has support `H4`. Then the following necessary statements hold:

`A` is exactly fourteen-live on `W`, `C` is at least fourteen-live on `W`, the common selected radical covector `beta=B_H|W` satisfies `beta(x)=1`, and `B(x)>=7`.

In particular the entire `beta(x)=0` portion of this rank-three-defect branch is excluded. The `beta(x)=1` branch and the distinct `P3/H3` rank-two-defect branch remain open. This is not a whole mu-one exclusion or a new global rank bound.

The assumptions already specify `P2/H4`; no global optimality is needed by this package. The earlier use of global ordinary lower eighteen to derive the two possible point-six support splits is separate. Here only the reviewed analytic SEM12 closure and the elementary full-factor rank/absorption facts are needed. Its inherited FLAG chain and pending Lean composition remain explicit.

## Existing exact matrix structure

The point-six defect gives both active opposite radical ranks one. Every `A_P(x)=1`, so the common active `A` line `alpha` evaluates one at `x`. All `A_H(x)=0`; hence every full `A_H` annihilates `W`. Every selected `B_H|W` is the same nonzero covector `beta`. The full defect on `H4` has rank three; its four full `A_H` columns form a circuit in `N=Ann(W)`.

The two full `B_P` columns coincide, since their kernel vector has support exactly `P2`. Write them as `b,b`. Both selected opposite restrictions on these two slots coincide: `A_P|W=alpha,alpha` and `C_P|W=c,c`, where `c(x)=1`. The other three outside `C` slots, `I minus P`, annihilate `W`.

## Both opposite live counts are strict

The analytic SEM12 closure gives all three families radical-live at least thirteen. Suppose `A` attained thirteen. Its two `P` slots are live, and their restricted pair products with full `B` are equal. Their full pair defect is

`b tensor (A_1+A_2)`,

of rank at most one, with its selected `A` factor zero on `W`. Absorb one of the two terms into the other using the restricted relation, and add this rank-at-most-one full correction. This gives an actual expression of length at most eighteen with selected `A` live at most twelve, a contradiction. The exact same argument for the two `C_P` slots uses full defect `b tensor (C_1+C_2)` and excludes selected `C` live thirteen. This is the full-factor absorption lemma; it applies even though `A` or `C` was not the original selected mode.

Thus both opposite radical-live counts are at least fourteen. The four `A_H` columns are zero on `W`, so `A` is exactly fourteen-live, and **these four are its entire zero set**. In particular every `A` column off `H` has nonzero restriction to `W`. Also `C` has at most four radical-zero slots, three of which are already `I minus P`.

## The common selected H-line cannot vanish at x

Assume `beta(x)=0`. Put `K=support(B(x))`, `k=|K|`. Both `I5` and `H4` are selected-point-inactive, so `K` lies in their nine-slot complement. The actual matrix floor gives `4<=k<=9`; let `R` be the remaining `9-k` slots.

Let `a=rank(A_K|W)` and `c'=rank(C_K|W)`. All `A_K` restrictions are nonzero because the only radical-zero `A` columns lie in `H`; hence `a>=1`. If `k>=5`, then `c'>=1` too, because `C` has at most four radical-zero slots. Both active families annihilate `x` on `K`: all `A_J(x)=0`, and `K` is disjoint from the entire `C(x)` support `P union H`. Thus both radical ranks are at most three and concern the quotient `U=W/span(x)`.

The rank-four selected slice gives `a+c'<=k-4`. At `k=4` this already contradicts `a>=1`; at `k=5` both positive ranks contradict the defect bound one. For `k=6` both ranks equal one, for `k=7` one has rank one, and for `k=8,9` one has rank at most two.

Restrict that opposite input to the kernel of its active line or plane inside `W`, and restrict the other two inputs to `W`. All `I` terms vanish in selected mode `B`, all `H` terms vanish in mode `A`, and all `K` terms vanish in the chosen opposite mode. Only `R` remains. The actual three-dimensional alternating volume restricted to a quotient plane has ordinary rank at least four; restricted to a quotient line it has matrix rank two. The complete rank possibilities are:

| selected `k` | required surviving volume rank | `R` slots |
|---|---:|---:|
|6|4|3|
|7|4|2|
|8|at least2|1|
|9|at least2|0|

Every case is impossible. The frozen scalar table retains all eighteen allowed ordered active-rank pairs; it does not assume the two active ranks coincide. This excludes `beta(x)=0` completely.

## When beta(x)=1, the selected point weight is at least seven

Now all four `H` slots are in `K`. Every `H` column has `C(x)=1`, so the active `C` radical rank is positive. Weight four contradicts the zero defect. Weight five also has at least one active nonzero `A` restriction outside `H`, giving two positive ranks against defect one.

At weight six there are exactly two extra `K minus H` slots. Both active opposite radical ranks must equal one. The common active `C` line evaluates one at `x` because it contains the `H` columns. Each extra slot has `C(x)=0`, so its `C` restriction on `W` must be zero. These two zeros, together with the three fixed zeros `I minus P`, exceed the four allowed radical-zero `C` slots. Thus weight six is impossible as well, and `B(x)>=7`.

## Replay and scope

The verifier pins the full point-six normal form, the analytic SEM12 closure and the formal determinant/actual-volume lower bounds from the small-support package. It checks the exact eighteen zero-`beta(x)` rank cases and all three remaining small selected-weight alternatives. The generic pair-absorption and full-domain arguments are stated above. No factor coordinate is fixed beyond the branch hypotheses; repeated factors and zero restrictions are covered. No solver, field-extension classification, whole-rank conclusion or production action is involved.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_mu1_six_rank3_defect18/verify.py`.

Data SHA256: `3dc13b77ad5b4755695ae743556049ba931c571a97be3793e2062a2ba2fbb548`.
Verifier SHA256: `d7ac10005114631a4f18ef5d19e25112fe999fcebc8f005508ae7578feac83d4`.
Primary freezing, ordinary replay and independent full-factor review pass. The peer audit source is `b2f8a129cd664e36f7801ed4190ff45a70c7a543233db08ccb26b0c92c443031`; final Lean composition remains pending. The later [rank-three obstruction](../semisimple_near5_thirteen_mu1_six_rank3_obstruction18/README.md) composes this necessary form with the rank-ten hyperplane bound to exclude the remaining beta-one side. Global certified rank remains18–19.
