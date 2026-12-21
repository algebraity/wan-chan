# Equal active planes give a smaller full middle form at selected weight eight

In the precise binary mu-one point-seven P4/H3 form, suppose selected `B(x)=8` and the two active opposite W restriction spaces coincide. The already reviewed [own-eight lemma](../semisimple_near5_thirteen_mu1_P4H3_point8_active_ranks18/README.md) gives ranks two and two. Denote their common two-plane of covectors on `U=W/span(x)` by P.

Let `lambda=(c+h1)|W` and `mu=(h1+h2)|W`, viewed as covectors on U, with the full original middle coefficients `dv` and b from the [exact compressed-middle theorem](../semisimple_near5_thirteen_mu1_P4H3_active_compressed_middle_domains18/README.md). Then alpha lies outside P, and only the following two possibilities remain:

1. `lambda=0`, `mu=kappa!=0`, `c_W=h1_W`, and the original full `b=beta_D`.
2. `lambda=mu=kappa!=0`, `c_W=h2_W`, and the original full `b=beta_D+dv`.

In both cases kappa lies outside P. Every original full B column on the two inactive G slots R, and every full weighted active sum `Q_uv`, lies in the actual three-space D. The compressed supplied coefficient span is exactly `D+span(dv)`. Individual original B columns on the eight active K slots remain free except through their exact weighted sums.

These are necessary conditions. No own-eight or whole P4/H3 exclusion is claimed.

## Supplied columns and rank bounds

The exact double-W expression has eight supplied rank-one outer columns, with their full middle coefficients in this order:

`alpha*lambda [dv], alpha*mu [b], four basis products of P tensor P [Q_uv], two original R products [B_R]`.

All zero columns and zero weighted sums remain present. Write E for the span of these supplied outer matrices and S for the span of their supplied full middle coefficients. The actual outer slice space is Alt3 and the full output image is D3. Thus E contains Alt3 and the entire supplied four-space `P tensor P`. Also S contains D and the nonzero full `dv in N=Ann(W)`, where D and N are disjoint. Consequently `dim(S)>=4`. The actual flattening has rank three, so the exact eight-column factorization gives

`dim(E)+dim(S)<=11`.

In particular `dim(E)<=7`.

The space `E0=Alt3+(P tensor P)` has dimension six. Its only nonzero rank-one matrices are the nine products with both factors in P, which span only `P tensor P`, of dimension four. Since E is itself spanned by rank-one supplied columns, it cannot equal E0. Therefore `dim(E)=7` and `dim(S)=4`, with `S=D+span(dv)`.

No independent active-column assumption is used here: the four supplied K basis products are included even when their weighted full middle coefficients vanish.

## Complete seven-extension cover

For each of the seven binary planes P, E0 has codimension three in all `3 x 3` matrices. Its seven dimension-seven extensions are enumerated literally. Three have rank-one span only six and are impossible for E. The other four have thirteen rank-one points and rank-one span seven.

In each of those four positive spaces:

- a nonzero first factor in P permits exactly the three nonzero third factors in P;
- a first factor alpha outside P permits exactly one nonzero third factor kappa, also outside P.

If alpha belonged to P, both H supplied products would remain in `P tensor P`. The two R products could increase its rank by at most two, contradicting `dim(E)=7`. Hence alpha is outside P, and `lambda,mu` each belong to `{0,kappa}`. They cannot both vanish, because then the four K products and two R products would again span at most six.

The remaining patterns are `(0,kappa)`, `(kappa,0)` and `(kappa,kappa)`. Each is checked against every possible ordered pair of rank-one R matrices in the positive extension. Exactly six pairs give outer rank seven, for each pattern and each outside alpha. The complete finite data has 112 outside-alpha contexts and 2,016 rank-seven supplied lists.

## Full-coordinate consequence of the unique relation

The eight supplied outer columns have a one-dimensional kernel. The kernel word is respectively `e_Hdv`, `e_Hb`, or `e_Hdv+e_Hb` in the three patterns. The verifier checks every one of the 256 coefficient words for each supplied list, for 516,096 pairings.

For any physical middle input v annihilating D, the actual tensor on W times v times W is zero. Thus the vector of evaluations of the eight **full** middle coefficients at v lies in that one-dimensional supplied-column kernel.

Since `dv` is not in D, some such v evaluates `dv(v)=1`. Pattern `(kappa,0)` has kernel word `e_Hb`, whose first component is zero, so it is impossible. This is the 672-list rejected single-zero pattern.

For `(0,kappa)`, all coefficient evaluations other than dv must vanish on `Ann(D)`. Hence `b`, every `Q_uv`, and both original `B_R` lie in D. For `(kappa,kappa)`, all `Q_uv` and `B_R` likewise lie in D and `b+dv` lies in D. Restriction from D to `(W/span(x))*` is an isomorphism. As `b|W=beta`, this gives the full identities `b=beta_D` or `b=beta_D+dv` stated above. No unmentioned N coordinate was removed.

## Actual coordinates, replay and scope

The cover is exhaustive in the same common quotient coordinates in both opposite modes. It does not assume a physical GL8 equivalence. The data includes all twenty-eight actual SEM centers, their physical quotient bases, actual full D bases, and every one of the seven full beta_D representatives for each center. These are reconstructed from direct flat 3-by-3 trace calculations using the separately pinned actual helper.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Both freeze and normal replay pass, including exact JSON round-trip comparison. Data SHA256: `f843b1d33d3942d077b80d34c4c8fd0f0abd48872e824e6a7d14d0110327e4eb`; source SHA256: `2515fa862f204459f8cbd88f3a869f49016f7d86a44e773744a58140ad18df62`.

The theorem uses the stated precise form and its inherited active-compression inputs. No new own-four exclusion, small G-rank, global optimality or minimum-six premise is added. All original full factor lifts and zero or repeated weighted products remain allowed. The [independent review](INDEPENDENT_REVIEW.md) passes; Lean composition remains pending. No global rank claim is made.
