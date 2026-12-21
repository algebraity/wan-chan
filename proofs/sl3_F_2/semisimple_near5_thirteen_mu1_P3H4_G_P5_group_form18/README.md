# Full G middle group sums and the exact P5 relation code

In the precise mu-one point-seven P3/H4 form, the full middle factors of G9 have a complete necessary group-sum parameterization with only four excess full covectors beyond the actual middle image D. Their two-dimensional full relation space is exactly the ordinary formal diagonal code of their projected P5 products. All individual full G factors, projected zero products, repetitions and N lifts remain retained. This is a necessary full-coordinate form, not a P3/H4 or global rank exclusion.

The [exact-rank-seven theorem](../semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/README.md) gives full B_G rank seven and projected A_G tensor C_G pair rank five. The nine original G slots alone supply the actual W by V by W tensor. In the same common quotient coordinates, the complete binary classifier therefore puts every nonzero projected pair at one of the six points

`(r,r+m), with r nonzero and r!=m`,

for a unique nonzero m. At least five distinct points occur. Zero projected pair slots remain arbitrary original slots: either projected outer factor, or both, can be zero. The other projected factor and all full lifts are not fixed or discarded.

## Original full sums at the five or six occupied points

For each of the six possible first factors r let U_r be the sum of the **original full** B_G columns whose projected pair is (r,r+m); let an empty group's sum be zero. Write delta(r) for the unique full section of the quotient covector r in the actual three-space D. The ordinary full-output identity is

`actual double-W tensor = sum_(r!=0,m) r tensor delta(r) tensor (r+m)`.

The six outer products span dimension five and have the sole relation that their sum is zero. Comparing all full middle coefficients with the original G tensor consequently gives one common full covector t with

`U_r=delta(r)+t` for every one of the six points.

This is an equality of full eight-coordinate group sums. It is not an equality imposed on individual repeated-group factors.

If exactly five points occur, let r0 be the unique missing point. Then U_r0=0 forces t=delta(r0). Every occupied full group sum is therefore delta(r+r0), in D, and the five sums span all D. If all six occur, t initially remains arbitrary. The rank-seven conclusion below forces t to be outside D.

## All full middle directions are accounted for

In each occupied group choose one original representative slot and retain all other B columns individually as excess columns. Also retain every B column in a projected-zero-product slot. Each representative column is recovered as its required full group sum plus the other original columns in that group. Therefore the full original span is exactly the span of the group sums and these excess/zero-slot columns.

For five occupied points there are exactly four excess/zero-slot columns. Since the group sums span D and full B_G rank is seven, these four columns are independent modulo D. They give a direct complement of D in the actual seven-dimensional full G span.

For six occupied points there are exactly three excess/zero-slot columns. If t belonged to D, the entire full B_G span would have dimension at most three plus three, contrary to seven. Thus t is outside D; the group sums span D+span(t), of dimension four. The remaining three excess columns are independent modulo that four-space. Equivalently t and the three original excess columns are four independent directions modulo D.

Every such covector lies in the actual full G span, the physical hyperplane annihilating its common kernel v. Nothing forces two unrelated N lifts to coincide. The same construction is also sufficient for the double-W middle equation, when its stated full group sums and projected pair products are used; all other actual tensor equations, selected-live constraints and full first/third factors remain separate necessary conditions.

## The exact full B relation space

For each original projected pair a_j tensor c_j, form the ordinary quadratic polynomial a_j(w)c_j(w). Its six formal coefficients are the three square coefficients and three mixed coefficients; repeated formal variables are retained. The actual alternating double-W tensor has zero such formal diagonal, so each of these six coefficient rows gives a full relation among the original B_G columns.

On any P5 space, the formal-diagonal map has kernel Alt3 and image dimension two. The original projected products span all P5, hence these row relations span dimension two. Full B_G rank seven through nine slots also has relation dimension two. Therefore the two spaces are exactly equal.

The three nonzero relation words are zero at every projected-zero-product slot and constant within each repeated projected-point group. The six points split into three transpose pairs (r,r+m) and (r+m,r). Each nonzero word selects exactly two of these three classes, that is four of the six possible points. No relation of weight one or two is possible, since at least five distinct points are occupied. This is a consequence of the full rank-seven theorem, not an independent restriction on unverified decompositions.

## Complete binary multiplicity cover

Sort whole original G terms by their nonzero projected point, retaining projected-zero-product slots as distinct original terms. Exactly five or six distinct projected points occur. For n nonzero products, five-point profiles number 6 times binomial(n-1,4); six-point profiles number binomial(n-1,5). Including n=5 through9 gives exactly 756 five-point and84 six-point profiles, or840 per m. All seven values of m are included: 5,880 canonical projected multiplicity/code contexts. Their zero-product slot counts are9-n; every original zero pair and its unrestricted other factor remains represented.

The verifier reconstructs the seven P5 spaces, all840 profiles for each, all ordinary quadratic coefficient rows and all three full relation words. It checks the exact full-output section identities at all twenty-eight SEM centers on14,112 literal tensor coefficients. The complete physical transports come from the pinned full form and domain/rank theorem. There is no independent normalization of the physical factor modes.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Freeze, ordinary replay, independent review, root replay and actual Lean formalization are separate gates. No solver, rank-eighteen CNF or retained RAM proof history enters this theorem. The global certified interval remains18–19 and no extension-field conclusion is asserted.
