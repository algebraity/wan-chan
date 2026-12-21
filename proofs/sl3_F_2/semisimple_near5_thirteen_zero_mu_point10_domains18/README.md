# Complete full-output domains in zero-mu point weight ten

In the precise zero-mu SEM13 branch, suppose the opposite C point weight is ten. The reviewed [large-support normal form](../semisimple_near5_thirteen_zero_mu_large_support18/README.md) then forces the active A radical rank to be two and the active B radical rank to be four. This package gives a complete necessary full-domain cover and removes79 of217 domain choices at each semisimple input. It leaves138 choices per input open. It does not exclude the whole weight-ten branch.

The precise branch is unchanged: A(x) has support I of size five; the middle family B is thirteen-live on W=ker(M_x), with B_I|W=0; and C_I(x)=0. Set H=support C(x), of size ten, and G=J minus H, of size three. Every original A_J and C_G annihilates x. All full factor lifts, zero restrictions and repetitions remain allowed. Composition inherits the explicitly analytic SEM12/FLAG chain from the parent normal form. The finite domain reduction below adds no global minimum-six, optimality or solver premise.

## Complete31-space cover

Let E=ker(A_H|W). Its dimension is two and it contains x. On E_A×W_B×V_C the I terms vanish in B and the H terms vanish in A. Only the three original G terms remain. Consequently the actual full third flattening image

`D_E = span{tau(e,w,-): e in E, w in W}`

is contained in span C_G. The data checks directly that D_E has dimension two, as also follows from the alternating volume quotient W/span(x). Thus the full C_G span has dimension two or three, and lies in the seven-dimensional full covector space Ann(x).

Every such span is contained in some three-dimensional S with D_E contained in S contained in Ann(x). There are exactly31 possibilities: one for every nonzero vector in the five-dimensional quotient Ann(x)/D_E. These are full output covector spaces, without fixing any factor lift. The replay enumerates every full S, verifies its complete binary membership set and retains all original C_G columns in this enlarged domain. No assumption that those three columns are independent is made.

For each physical S, choose a four-space O complementary to W in the middle input, and a four-space L complementary to span(x) inside ker(S) in the third input. Both are literal input subspaces. On E_A×O_B×L_C, H vanishes in the first mode and G vanishes in the third. Therefore the five original I terms alone represent this restriction.

## A support bound for these original five terms

Write E=span(x,u), and z=x+u. Every A_i(x)=1 for i in I. Its evaluations at u and z are therefore complementary. In particular the active I supports of the two restricted matrices tau(u,O,L) and tau(z,O,L) partition the five slots. Since an active ordinary term contributes a matrix of rank at most one,

`rank tau(u,O,L) + rank tau(z,O,L) <= 5`.

This uses the original five-term support. It does not infer an action lower bound from an unrestricted physical pencil catalogue, and does not normalize either outside factor. Zero matrix products can only make the two inequalities stricter.

The complete actual table, at each of the28 semisimple inputs, is:

| E point types apart from x | number of E | S choices/E | rejected/E | retained/E |
|---|---:|---:|---:|---:|
|FLAG/REG|3|31|16|15|
|SEM/SEM|3|31|0|31|
|REG/REG|1|31|31|0|

Thus the REG/REG active kernel plane is impossible. For a FLAG/REG plane, choose its FLAG point f. The retained spaces S all annihilate f; the sixteen others have a rank sum six. The REG/REG plane has rank sum six or eight for every S. These statements are literal actual matrix checks, with explicit positive minors witnessing every displayed rank lower bound. The SEM/SEM spaces remain genuine necessary candidates here, rather than being discarded by an unproved action-rank analogy.

The complete count is6,076 full domains over28×7 actual kernel planes. The support test rejects2,212 and retains3,864. The data records all choices, all actual restricted matrix entries, ranks, positive minors, and allowed five-slot support sizes. A retained record is only an unexcluded necessary relaxation; it is not a full tensor algorithm.

## Replay and status

Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point10_domains18/verify.py`. Both freezing and an ordinary JSON round-trip replay pass. The source directly reconstructs3×3 trace/bracket coefficients through the pinned independent actual helper, and uses no solver. Independent analytic review passes; Lean composition remains pending.

Data SHA256: `774bcabf338b5f0e2815a028d963307139c7942bd79ab24ca5c7918f67a37d57`.
Source SHA256: `813e2b25194f07511ec2d6addb67029a4d807b60401c78414a70af1cfdd986a7`.

All earlier primary files remain frozen. No production or global rank claim is made; the certified interval remains18–19.

## Derived full-rank corollary for a FLAG kernel plane

In a FLAG/REG E, the three full C_G columns have rank exactly three. If their rank were two, their span would equal D_E and would be contained in every one of the31 enlarged S domains. In particular it would fit any of the sixteen excluded domains, yielding the same five-slot support contradiction. Thus rank two is impossible here. This uses the complete over-cover as a necessary condition, without changing any frozen table; it does not remove the rank-two alternative for SEM/SEM E.

For FLAG/REG E the surviving full span S is therefore unique for the original factors, and it annihilates E. Its restriction to W has dimension two, equal to the restriction of D_E. Consequently S is the direct sum of D_E and a single nonzero line in Ann(W). The fifteen retained domains can equivalently be indexed by the fifteen nonzero full Ann(W) covectors. This is a full-coordinate statement, preserving all factor extensions inside S. It is another necessary parameterization, not a completion or branch exclusion.
