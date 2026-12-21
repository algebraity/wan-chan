# The outside common line is nonzero at a weight-ten FLAG kernel

Continue the precise zero-mu SEM13 weight-ten branch and its [complete31-domain cover](../semisimple_near5_thirteen_zero_mu_point10_domains18/README.md). Suppose its active A kernel plane E contains a FLAG point f. The other point z=x+f is regular. This package proves two necessary full-factor consequences:

- The outside common C line satisfies c(f)=1.
- The five outside A evaluations at f are constant on the support of the unique outside B-column relation P.

The weight-ten branch remains open. No unit kernel is silently excluded and no global optimality or minimum-six premise is used for these consequences. The parent analytic SEM12/FLAG dependence remains explicit.

Write I5 for the original A(x)-active outside slots, H10 for the C(x)-active selected slots, and G3 for the remaining selected slots. The reviewed normal form gives B_I|W=0, A_H|E=0 and C_I|W=P c, with c(x)=0. The31-domain reduction proves that every retained full C_G space annihilates f. Thus every original C_g(f)=0 for g in G.

## The outside bit cannot be zero

The full span of B_H has dimension eight: the actual C=x contraction has matrix image Ann(W), of dimension four, contained in that full span; its restrictions to W have rank four by the active-rank normal form. The kernel and image dimensions of restriction therefore force full dimension at least4+4=8.

Suppose c(f)=0. Both C_I(f) and C_G(f) vanish; they vanish at z too because all these C factors annihilate x. Hence the C=f and C=z contractions are carried by complementary subsets of the same ten H slots. Their actual matrix ranks are four and six. The two active counts sum to ten, so they equal four and six exactly.

Each of these two contractions is tight. Every full active B factor therefore lies in the annihilator of its actual contraction radical. For every such physical pair, the actual regular radical is E, and E is contained in the FLAG radical. Consequently both annihilator spaces lie in Ann(E), of dimension six. Since the two active supports partition H, all B_H lie in this six-dimensional space. This contradicts their full span eight. Therefore c(f)=1.

This argument uses literal actual radicals, not a guessed radical-intersection dimension or a comparison between unrestricted pencil bounds and smaller action restrictions. All28×3=84 FLAG kernel planes are supplied and checked directly.

## The outside A marker is uniform on P

Alternation gives tau(f,v,f)=0 for every full middle input v. The H terms vanish through A_H(f)=0 and the G terms through C_G(f)=0. With c(f)=1 the outside C evaluations are exactly P, so the remaining identity is

`B_I (P coordinatewise_product A_I(f)) = 0`.

The full five-column map B_I has rank four and kernel span(P). Its displayed vector is therefore either zero or P. This says exactly that A_i(f) has a common value for all i in support(P). No support-weight conclusion is added: the data deliberately includes all31 nonzero five-bit kernels, including unit kernels. If global optimality is separately invoked, those unit kernels can be removed for its usual nonzero-column reason.

The verifier supplies a rank-four five-column representative for every kernel and checks the complete992 marker truth cases. Since any two full rank-four column maps with the same kernel are related by an invertible image map, the marker conclusion has no hidden choice of outside B frame.

## Replay and scope

Freeze and ordinary round-trip replay pass. Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point10_FLAG_kernel18/verify.py`.

Data SHA256 `c6ea7b475c2b4f200446d1c47ae79cbd9666c755544c6e80b95bc96f39ab0d89`; source SHA256 `4cdd61956b05414d488401336a18716a7ab3b031997f2a23a2b243383406b3ac`.

All original full factor lifts, zero restrictions and repeats are retained. This is a necessary local refinement, not a full completion or a branch exclusion. Independent analytic review passes; Lean composition remains pending. No solver, production change or new global bound is involved; the certified interval remains18–19.
