# Repeated full G middle factors transfer weight ten to mu one

In the precise zero-mu SEM13 weight-ten form, suppose two of the three **full** G middle factors coincide. The same tensor then has a precise mu-one instance after an exact two-slot change of ordinary factors. Equality merely on the radical is insufficient for this conclusion.

After the [reviewed forty-five-domain reduction](../semisimple_near5_thirteen_zero_mu_point10_reduced_frontier18/README.md), every instance not already transferred to mu one has independent full C_G columns, all three G first factors active at each of the two other points of the Cartan plane E, and S=span(C_G) annihilating E. In this remaining case the full B_G rank is either three, or two with its unique relation equal to the all-one word. A rank-two relation of weight two transfers to mu one. This is a further necessary reduction, not an exclusion of weight ten or of the mu-one targets.

## The full two-slot identity

Write two original terms with equal full middle factor b as

`a1 tensor b tensor c1 + a2 tensor b tensor c2`.

The following ordinary tensor identity holds over F2:

`(a1+a2) tensor b tensor c1 + a2 tensor b tensor (c1+c2)`.

Its expansion has exactly the same coefficients; the two extra copies of a2 tensor b tensor c1 cancel. No square reduction or pointwise interpolation is involved. All full coordinates are retained. This is an actual tensor rewrite, not a matching of projected factors.

At x all three original G first and third factors vanish. They still vanish after the rewrite. The I5 and H10 factors are untouched, so the source point-five support, the outside kernel P, zero mu, selected B radical-live count thirteen and C point support H10 are unchanged. The full A_H kernel E is unchanged. The selected B factors themselves are unchanged, including their full lifts.

At either other point of E, the three original G first values are 111. On the repeated pair the new values are 01, leaving exactly two of the three G first factors active. The [complete two-active-G transfer](../semisimple_near5_thirteen_zero_mu_point10_two_G_complete_transfer18/README.md) therefore applies and gives precise mu one. That predecessor permits full C_G rank two or three. Here the elementary column change also preserves the original independent C_G span S. A zero full first factor after rewriting is permitted by the at-most-eighteen hypothesis; no unnecessary nonzero-factor assumption is imposed.

Thus every repeated full middle pair is transferred. The actual E-by-W contraction has rank two and shows B_G restricted to W has rank two. All three restrictions are nonzero because these are original selected radical-live slots. Consequently the full B_G rank is two or three. In rank two its unique nonzero relation cannot have weight one. A weight-two relation is exactly equality of its two full factors and has just been transferred. The only remaining rank-two relation is 111.

## Exact full-output basis and lift cover

For each of the forty-five centered domains (E,S), order the three independent full C_G columns by a whole-term permutation. A binary three-space has exactly twenty-eight unordered bases. For a fixed full basis c1,c2,c3 of S and a noncentral u in E, every full covector tau(u,w,-), w in W, belongs to D_E inside S. Its unique coordinates in this basis are exactly the evaluations B_Gj(w), since all three G first values at u are one and I/H vanish on E_A by W_B.

This determines all three middle restrictions on W from the **full** C basis. Their rank is two. Twelve of the twenty-eight bases make one of these three restrictions zero and are impossible for the selected live slots. The other sixteen bases give nonzero restrictions. In twelve of those sixteen the unique restricted relation has weight two; in four it has weight three. This is checked directly at every one of the 1,260 actual centered domains over all twenty-eight SEM inputs, with all 20,160 retained full C bases covered.

For each retained basis, each full B column has all sixteen independent Ann(W) lifts. This gives twelve free lift bits per frame. If k is the unique relation on the W restrictions, full B_G has rank two exactly when the full sum with coefficient word k vanishes. Fixing the other two Ann(W) lifts determines the remaining one uniquely. Thus exactly256 of the4,096 full lift triples have full rank two, and3,840 have full rank three. The verifier checks the complete four-bit lift equation for all four possible relation words and all sixteen possible section offsets, without imposing a relation between unrelated full lifts.

Per SEM center this gives720 retained full C frames:540 have a restricted weight-two relation and180 have relation111. The full-middle repeated-pair transfer removes138,240 lift triples from the former group. The remaining necessary cover consists of2,764,800 full-rank-three middle triples and46,080 rank-two circuit triples, before the still-free first factors and tensor equations are imposed. These are full-coordinate parameter counts, not counts of actual decompositions. They do not reduce the forty-five spaces S or declare the transferred mu-one branch impossible.

## Scope and verification

The primary verifier reconstructs every actual domain and all twenty-eight unordered C bases within it, checks the actual E-by-W contraction coefficients, retains every full middle lift, and checks the ordinary two-slot identity coefficientwise. The pure rewrite proves the transfer for all full first-factor lifts; finite census data calibrate its remaining domains rather than substituting for that argument.

Independent review, Lean formalization and production admission are separate obligations. No solver is invoked, no retained RAM certificate is used, and the certified global interval remains18–19. Run `python -B verify.py` from this directory for the ordinary frozen replay.

Independent semantic and finite review passes; see [the independent review](INDEPENDENT_REVIEW.md). It reconstructs all actual E/S domains and all full C bases, checks every full middle section and 262,144 lift equations, and verifies the ordinary full-factor rewrite without importing the primary verifier. Root replay, actual Lean formalization and production admission remain separate.
