# Every precise P4/H3 own-six compressed middle span is D+dv

In the precise binary P4/H3 form with selected `B(x)=6` and nonzero active opposite radical lines a and gamma, the supplied outer-product span has dimension exactly six. The span of its seven full middle coefficients is exactly the four-space `D+span(dv)`.

This excludes the pair-rank-five stratum, not the whole own-six branch. The earlier equal-active-lines conclusion now holds for unequal active lines as well. Only the original full B_R factors, the original H coefficient b and the weighted K sum Q belong to this four-space. Individual original B_K factors remain free. All zero supplied coefficients, zero projections, repetitions and full lifts remain covered.

After the precise form and the nonzero active-line hypotheses, this proof adds no FLAG, SEM-live, optimality or global minimum-six premise. Obtaining those line hypotheses in the full own-six application uses the previously reviewed analytic live-floor/defect argument. Lean composition remains separate, and the global certified interval remains 18–19.

## Seven supplied columns and the only possible lower rank

Use the exact full double-W restriction from the [compressed middle setup](../semisimple_near5_thirteen_mu1_P4H3_active_compressed_middle_domains18/README.md):

`alpha tensor dv tensor lambda + alpha tensor b tensor mu`

`+ a tensor Q tensor gamma + sum_(R4) A_R|W tensor full B_R tensor C_R|W`.

Here lambda=c+h1 and mu=h1+h2 are the original third differences; D is the actual three-dimensional full middle image, N=Ann(W), and dv is a nonzero element of N. Both displayed H outer products and the K product are supplied even when their full coefficients or projected factors vanish.

The target matrix flattening has rank three. The supplied pair span E contains actual Alt3 and has rank at least five. The full supplied coefficient span S contains D and dv, hence has rank at least four. Through seven columns, Sylvester gives

`3 >= dim(E)+dim(S)-7`.

Consequently E has dimension five or six. The proof excludes five. Then E must have dimension six and S dimension four, so S is exactly D+dv.

## Structure in a hypothetical P5 space

The [complete binary classifier](../alternating_three_rankone_superspaces_F2/README.md) gives exactly six nonzero rank-one points in each such five-space:

`(r,r+m)` for `r in U*\{0,m}`, with one nonzero m.

Every five points form a basis; the sum of all six is zero. The K point is `(a,gamma)`, so gamma=a+m. The reviewed [original support-plane necessities](../semisimple_near5_thirteen_mu1_P4H3_point6_support_planes18/README.md) give a!=alpha and `dim span(gamma,lambda,mu)>=2`. Therefore at least one H product is nonzero, alpha!=m, and both lambda and mu belong to `{0,kappa}` for `kappa=alpha+m`. The three possible H patterns are `(0,kappa),(kappa,0),(kappa,kappa)`. All zero or repeated original R products are still initially retained.

## Nonzero mu saturates three tight point supports

Suppose mu=kappa. Then lambda is zero or kappa. For each of the three nonzero quotient inputs u in ker(gamma), take its physical lift v with c(v)=0. All original I third factors and all K third factors vanish there. Exactly one of H1,H2 has third evaluation kappa(u); H0 has evaluation `(h0+c)(u)`.

Thus the C point weights at these three lifts are the weights of six binary covectors on this plane: the four original R third restrictions, kappa, and h0+c. Their total is at most twelve. The actual rank floor four requires each of the three point weights to be at least four, so all are exactly four and all six plane covectors are nonzero.

At every such tight-four point, every active original A factor vanishes at that same physical input. Each nonzero R third plane covector is active at two independent plane inputs. Since all A_R(x)=0, this forces each A_R restriction to vanish on the entire plane. The unique active H1 or H2 similarly forces alpha to vanish on that plane. Hence alpha=gamma and all R first restrictions lie in span(gamma).

The exact double-W tensor would then have first-factor span contained in span(gamma,a), of dimension at most two. The actual Alt3 first flattening is concise of dimension three. This contradiction closes both nonzero-mu patterns, including every zero or repeated projected R product.

The verifier enumerates all 4,096 six-column binary plane codes. Exactly ninety saturate all three point floors, and all have two copies of each nonzero plane covector. It also checks all twelve active-annihilator truth cases used to force an opposite linear form to vanish identically.

## Zero mu fixes the original R middle evaluations

It remains that mu=0 and lambda=kappa. The second H outer column is zero. Apply a full middle linear functional killing D and taking dv to one. The full double-W identity gives a relation with coefficient one on the nonzero first H product. Hence that product belongs to the span of K and the four original R products. Those five products must therefore span all E. They are a basis: none can be zero or repeated.

Let t be the unique missing first factor among the six P5 points. It differs from a. The four original R pairs are exactly `(r,r+m)` for the other four first factors. There are no discarded zero cases here; their nonvanishing has been derived from the five-column basis.

For every nonzero m there is the exact ordinary trilinear coefficient identity

`Alt3 = sum_(r!=0,m) r tensor r tensor (r+m)`.

Deleting the missing point using the unique six-product relation rewrites this as

`Alt3 = sum_(r!=0,m,t) r tensor (r+t) tensor (r+m)`.

On the middle W inputs, dv vanishes and the second H product is zero. The five independent K/R outer products therefore force the **original** middle restrictions

`B_R|W = r+t`, and `Q|W=a+t`.

No full B_R N lift has been fixed. The full dv relation is used to ensure the basis cover, and the middle W coefficient comparison supplies only the evaluations needed below.

## Four scalar cases contradict an original A point

Let u be the unique nonzero quotient input annihilating the distinct alpha and a. Choose the physical lift v where the common original P4 first covector s vanishes. Every original P4, H3 and K6 first factor vanishes there. Only I0 and the four original R factors can be active.

Put `e=m(u)` and `f=t(u)`. Among the six P5 first factors, exactly `4-e` evaluate one at u. Removing K, which evaluates zero, and the missing t leaves R A-weight `4-e-f`. On every A-active R slot, its original C evaluation is `1-e` and its original B evaluation is `1-f`. These evaluations are unaffected by the physical lift because all those factors annihilate x.

| e,f | R A-weight | Original point obstruction |
|---|---:|---|
| 0,0 | 4 | A has weight four or five. Both active opposite restrictions are nonzero at v, contradicting tight-four or near-five defect. |
| 0,1 | 3 | A has weight at most four, and an active C factor evaluates one at v. |
| 1,0 | 3 | A has weight at most four, and an active B factor evaluates one at v. |
| 1,1 | 2 | A has weight at most three, below the actual rank floor. |

For weight five, an actual rank-six slice is already impossible; an actual rank-four slice has defect at most one and cannot have both opposite radical restrictions nonzero. The actual nonzero contraction census is checked as 49 rank-four and 206 rank-six inputs. No global minimum-six claim is used.

The verifier covers all 1,050 ordered H/K/missing-point contexts, all twenty-four original R orders, and both possible I0 evaluations: 50,400 scalar point leaves. Their census is 36,288 point-floor contradictions, 13,104 tight-four contradictions and 1,008 near-five contradictions. No original term is removed or merged.

## Full physical domains and replay

For all twenty-eight SEM centers the source reconstructs the actual common quotient and the unique full D section of every quotient covector. It checks all 14,112 full-middle coefficients of the seven six-product volume identities. It then lists all fifteen possible nonzero full dv values and the corresponding exact four-space. The 420 physical domains have fourteen possible original W-live B_R/b values and all sixteen possible weighted Q values. Q retains its D component; no assumption `Q|W=0` is made.

The earlier equal-line data dependency supplies actual domain records only. Its equal-line hypothesis and any later own-eight exclusion are not premises here. The proof relies on ordinary full slot products and original point supports. It is specific to the binary P5 classification and binary support counts.

Freeze and ordinary JSON round-trip replay passed in 0.577 and 0.633 seconds. Data SHA256 is `6eaf2f3952b5804392dc5b7d86b280eb234e4c8788c50b6dbef4b4bb9dd67bad`; source SHA256 is `8c08765bbd9b3bb682150f3889d39abccbec64751a23420962391cf0cba4f3d4`.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Independent semantic and finite review, root replay and Lean composition remain separate checks. This necessary form alone does not exclude the own-six full completion.
