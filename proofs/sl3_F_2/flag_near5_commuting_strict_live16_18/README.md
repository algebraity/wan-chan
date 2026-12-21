# FLAG weight five forces strict commuting point floors and own radical-live at least sixteen

In any full ordinary binary decomposition of the actual `sl3` trace tensor with at most eighteen terms, a factor family of weight five at a FLAG input x satisfies both conclusions:

1. At every nonzero `y in W_x=ker M_x`, its point weight is **strictly larger than the actual contraction rank at y**. Thus it is at least five at rank-four inputs and at least seven at rank-six inputs.
2. Its **own W_x-live count is at least sixteen**.

Both weight-five modes in the full near-five profile satisfy these conclusions. They are stronger necessary conditions on the open middle-weight 10,11,12 completion branches, not exclusions of those branches. They use no global minimum-six code hypothesis, original factor distinctness or nonzero premises. The genuine bare FLAG centralizer rank thirteen remains unchanged. Formal composition and production admission are pending; global rank remains certified in 18–19.

## 1. Complete near-five blocks and the small remainder

Use the reviewed [high profile](../flag_near5_high_profile18/README.md). Name the selected weight-five family A, the uniquely thirteen-live opposite mode B, and the other weight-five family C. Its middle point weight k is ten, eleven or twelve. Let J be its thirteen W_x-live slots, K its k x-active slots, and R=J minus K. Thus `|R|=13-k<=3`.

Let I be the five slots outside J. They are precisely the common A,C x-active support. On I, the A restrictions to W_x all equal one common covector with value one at x. Their B full columns lie in `Ann(W_x)`, span it, and sum to zero. This five-column sum is a nontrivial coefficient relation even if some original factor is allowed to be zero. These are the complete [near-five frame necessities](../flag_near5_live_profile18/README.md), not an ansatz for a particular centralizer algorithm.

For y in W_x, the A evaluations on I are uniform. Also `x in ker M_y`: the trace tensor is symmetric in its inputs over F2, so `T(x,y,-)=0` gives `T(y,x,-)=0`.

## 2. Every commuting nonzero slice is strict in the selected family

Suppose A were tight at a nonzero y in W_x: its active count equals the actual matrix rank d, which is four or six. The d active B columns and d active C columns must each be linearly independent, and both spans equal the contraction image `Ann(ker M_y)`.

If the common A evaluation on I at y were one, all five I slots would be among those d active slots. Their B columns have sum zero. This nontrivial dependence contradicts independence of the d active B columns. For d=4 the inclusion of five active slots is already impossible. This handles the rank-six case without silently discarding the five-slot frame relation.

If the common evaluation were zero, every active slot would lie in J. Tightness puts its B columns in `Ann(ker M_y)`. Since x belongs to that kernel, all those B columns vanish at x. Within J precisely R has B(x)=0. Thus all d active slots lie in R, but `d>=4>|R|`. This is again impossible.

Therefore A is not tight at any such y. Since every point weight is at least its actual contraction rank, it is at least d+1. The C argument is identical. No radical-intersection dimension or factor restriction multiplicity enters this proof.

## 3. Quotient word counts force at least eleven nonzero J restrictions

Normalize x to `E12=1` and use the common quotient coordinates

`W_x=span[1,2,32,64]`, `U=span[2,32,64]`.

The I restrictions are nonzero and evaluate to one at x. Every A factor on J annihilates x; denote its U covector by a_t, permitting zero. Let N be the number of nonzero a_t, and let j(v) be their evaluation weight at each nonzero three-bit input v. Then the own W_x-live count is `5+N`. Each nonzero three-bit covector takes value one at four of the seven nonzero inputs, so

`sum_(v!=0) j(v) = 4N`.

If the common I covector has U coordinates ell, the full A weights at y=v in U and y+x are

`j(v)+5(ell dot v)` and `j(v)+5(1+ell dot v)`.

Their literal contraction-rank pairs for v=1,...,7 are

`(4,4),(4,4),(6,6),(4,6),(4,6),(4,6),(6,4)`.

The strict point theorem just proved gives

`j(v)>=5` for all seven v, and `j(3)>=7`.

Hence `4N>=6*5+7=37`, so N>=10.

Assume N=10. Start with the seven-entry baseline

`b=[5,5,7,5,5,5,5]`, with sum37,

and write `j(v)=b(v)+e(v)`, where e is nonnegative integer. Their sum is forty, so the e sum is exactly three. All seven baseline entries are odd. But parity of the evaluation weight is the linear function

`j(v) mod2 = (sum_t a_t) dot v`.

It has either zero or exactly four odd values among the seven nonzero inputs. The zero case would require changing all seven baseline parities, costing at least seven increments, impossible. The four-odd case requires exactly three even values. It costs at least three increments to change those three parities, exhausting the budget. Thus exactly three e entries are one and all others zero. In particular every mixed-rank pair v=4,5,6,7 has `j(v)<=6`.

At each of v=4,5,6 the second actual input has rank six. Its strict full weight must be at least seven. Since j(v)<=6, it must receive the five-slot I contribution, forcing `ell dot v=0`. At v=7 the first input has rank six, forcing `ell dot7=1`. This is impossible, because

`4 xor5 xor6=7`

and ell is linear. Thus N is not ten. Consequently N>=11 and the own W_x-live count is at least `5+11=16`.

The argument permits zero U restrictions on J, arbitrary repeated projected covectors, all eight common I lines, and every full extension outside W_x. It uses the actual asymmetric mixed-rank table rather than an independent normalization of the opposite modes.

## 4. Exact geometry, positive support control and prospective guards

`data.json` lists all fifteen nonzero commuting inputs for each of the twenty-one FLAG inputs. Direct actual matrix arithmetic checks their ranks four/six and x membership in each y radical. The canonical quotient pair table is copied from the frozen actual data, not guessed from the new inequality.

The data also includes a positive **partial covector-code control** with N=11. Its eighteen W-coordinate columns satisfy all displayed strict point floors and have own W-live sixteen. It does not satisfy or claim the full tensor equations, full factor ranks outside W, or any eighteen-term decomposition. It shows why this scalar proof does not by itself strengthen sixteen to seventeen.

Prospective positive guards for each selected mode are

`[wt(x)>=6] OR [inactive(x)>=14] OR [wt(y)>=rank M_y+1]`

for the fourteen nontrivial commuting y other than x, and

`[wt(x)>=6] OR [inactive(x)>=14] OR [own W_x-live>=16]`.

At padded length eighteen the first two terms express `wt(x)!=5`. Across twenty-one FLAG inputs and three modes there are 882 nontrivial strict-point guards and 63 own-live guards. This directory provides no emitter, variable allocation or production admission.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_near5_commuting_strict_live16_18/verify.py`. It rechecks all actual commuting inputs, the finite parity budget and all common-line choices, and the partial N=11 code control. The support and kernel-independence reasoning above supplies the mathematical theorem; no solver is used. All finite counting is binary, and no algebraic-closure rank statement is inferred.
