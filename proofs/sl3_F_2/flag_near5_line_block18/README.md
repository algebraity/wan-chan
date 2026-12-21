# A FLAG near-five completion cannot have a rank-one active radical block at middle weight seven or higher

In an ordinary decomposition of the actual binary `sl3` trace tensor with at most eighteen terms, the FLAG profile **(5,7,5) is impossible in every mode order**. More generally, when a FLAG radical has one thirteen-live mode of point weight `k>=7`, both opposite families have radical-restriction rank at least two on those `k` active slots.

This is a full-decomposition local consequence, with zero and repeated factors allowed. It uses no global minimum-six factor-code premise. The genuine rank-thirteen FLAG restriction algorithm remains valid. This packet does not exclude all near-five profiles or prove global rank nineteen; the certified interval stays 18–19. Lean composition and production admission are pending.

## 1. The fixed three-block normal form

Use the [near-five profile](../flag_near5_live_profile18/README.md). A weight-five trigger forces eighteen terms and, after naming modes, weights `(5,k,5)` with middle family B live on exactly thirteen slots of `W=ker M_x`. The two other W-live counts are at least fourteen. Its five W-zero slots I are precisely the A and C x-active supports. On I, A and C have common W-restrictions evaluating to one at x. B's five full columns form a rank-four frame in `Ann(W)` with sum zero.

Normalize the FLAG input by actual conjugation to `x=E12=1`. Put

`W=span[1,2,32,64]`, `U=span[2,32,64]`, `W=<x> directsum U`.

Let J be B's thirteen W-live slots. Let K be its k x-active slots, contained in J, and let R=J minus K, of size `13-k`. All A and C factors on J annihilate x. B factors on R also annihilate x and restrict nontrivially to U. A and C factors on R may have zero U restriction; no nonzero condition on them is imposed.

As in the reviewed [four-weight obstruction](../flag_near5_tight_four_obstruction18/README.md), block I vanishes in every restriction of the tensor involving two W modes. For a pair involving B its B restrictions are zero; for the AC pair its common covectors factor out the sum of the B frame, which is zero. Consequently all such two-W restrictions are represented by J alone. The actual U-cube tensor is zero. The actual two-U slice space in each pair of modes is

`S=Alt3=span[10,68,160]`,

with three independent full-mode output covectors. It is the space of three-by-three alternating binary matrices in the common U coordinates.

## 2. The active radical ranks

Write p and q for the ranks of the A and C restrictions to W on K. The x contraction has rank four and is the product of their k full columns. Its image and transpose image are `Ann(W)`, dimension four, so their full column spans have ranks at least `4+p` and `4+q`. Sylvester's inequality gives

`4 >= (4+p)+(4+q)-k`, hence `p+q<=k-4`.

Each p,q is positive when k>=6. If p=0, A has at least k W-zero slots and W-live at most `18-k<=12`, contradicting its known lower bound fourteen; the C argument is the same. The restrictions annihilate x, so p,q are at most three.

For k=7 these conditions leave only `(p,q)=(1,1),(1,2),(2,1)`. It therefore suffices to exclude any k>=7 with one of p,q equal to one. By interchanging A and C assume p=1, and let alpha be A's nonzero U-line on K. Then `q<=k-5`.

## 3. B's restrictions on R span all three coordinates

Let H be the span of the B U-restrictions on R. The AB pair-product space is contained in

`U_A tensor H + <alpha> tensor U_B`.

Indeed R supplies the first summand and K the second. If H were proper, choose a nonzero B-input v annihilating H. Evaluating this pair space at v would leave an A-column space of dimension at most one, the alpha line. But evaluation of the required alternating space S at any nonzero v has image dimension two. This is impossible. Thus H has dimension three.

This argument covers zero A or C restrictions on R. It uses B's actual physical coordinates and does not impose an independent basis normalization.

## 4. A five-dimensional alternating superspace cannot contain two independent same-line products

We use the following elementary binary matrix lemma.

**Lemma.** If a rank-one-spanned matrix space E has dimension five and contains S, then its nonzero rank-one matrices with any fixed nonzero left factor alpha span at most one dimension. The same holds with left and right interchanged.

Define the formal polynomial coefficient map `sigma(M)=X^T M X`. Its kernel on three-by-three binary matrices is exactly S, of dimension three. Therefore sigma(E) has dimension two. Suppose E contains `alpha tensor gamma1` and `alpha tensor gamma2` with gamma1,gamma2 independent. Multiplication by the nonzero linear polynomial alpha is injective, so their two quadratic images span exactly `alpha*G`, where G is their two-dimensional linear-form span.

Any rank-one generator `a tensor c` of E has polynomial image `a*c` in `alpha*G`. Divisibility by the linear form alpha forces a or c to be alpha. To see this without a factorization theorem, change formal polynomial coordinates so alpha is `X1` and reduce modulo X1. The two remaining linear forms have product zero in the integral domain `F2[X2,X3]`, so one of them is zero there. Over F2 its nonzero original factor is therefore alpha. Injectivity of multiplication by alpha then puts the other factor in G.

Thus all rank-one generators of E lie in

`<alpha> tensor G + G tensor <alpha>`,

a space of dimension at most four. They cannot span five-dimensional E. This proves the lemma. Its formal polynomial map must not be replaced by evaluation on the eight binary vectors.

For completeness, any rank-one-spanned space containing S has dimension at least five over F2. If it had dimension at most four, its sigma-image would have dimension at most one. Every nonzero rank-one generator would have the same nonzero quadratic image. A product of two nonzero binary linear forms determines its factors up to order, so an image fibre has at most two rank-one matrices; such generators cannot span the three-dimensional S. This is the elementary lower bound in [Alt3 rank five](../alternating_three_rank5_F2/README.md).

## 5. The contradiction

Let d be the dimension of the AC product span on K. Since A_K lies on alpha, `d<=q<=k-5`, and a basis can be chosen among its rank-one products. Form a column map with the `13-k` AC products from R and these d basis products. It spans the complete AC pair space E, which contains S.

The zero projected U-cube relation supplies three kernel vectors of this column map: their R entries are the three coordinate rows of B_R, and their d further entries collect the K contributions in the chosen AC basis. These kernel vectors are independent, because B_R has rank three. Consequently

`dim E <= (13-k)+d-3 <= (13-k)+(k-5)-3 = 5`.

The Alt3 lower bound forces equality, so E is five-dimensional and rank-one spanned. By the same-line lemma its K products span at most one dimension: d<=1. Applying the same kernel inequality again gives

`dim E <= (13-k)+1-3 = 11-k <=4`,

contradicting its dimension at least five. This proves the general rank-one-block exclusion for k>=7. The k=7 rank-pair list always has a rank-one block, so `(5,7,5)` is impossible.

The proof does not require an exact product choice on K or R, any full extensions outside W, a particular rank-thirteen algorithm, factor distinctness, or a global minimal factor code. It does require the complete near-five normal form and the actual two-W tensor, not merely a bare centralizer decomposition.

## 6. Scope and finite replay

Combining the preceding profile and the separate four-weight obstruction, a thirteen-live mode at a FLAG input now has point weight six or eight through thirteen. Weight six is deliberately left to the separate seven-slot projected argument. This packet alone does not exclude it.

`data.json` preserves the twenty-one FLAG records from the frozen near-five dependency. It also contains all forty-nine shared-line/two-plane polynomial-image preimages. `verify.py` reconstructs the 512-matrix polynomial kernel, all 49 nonzero rank-one matrices and quadratic fibres, the complete seven two-planes and all forty-nine shared-line preimages; every resulting rank-one span has dimension at most four. It checks all seven nonzero alternating evaluations have rank two, the actual canonical two-W coefficients, and all active-rank scalar alternatives. These checks support the mathematical proof above; they do not replace its linear kernel-dimension argument.

Replay with `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_near5_line_block18/verify.py`.
