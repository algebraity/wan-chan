# A necessary symmetric-form cover in balanced SEM13

Consider a balanced SEM13 expression for the actual sl3(F2) tensor: a SEM input x has selected B radical-live set J of size thirteen, and its five outside slots I are exactly both opposite point supports A_x,C_x. All A_J,C_J annihilate x. Keep the original full covectors. There is a nonzero symmetric binary 3×3 matrix H for which

`p_j^T H q_j=0` for every j in J,

where p_j and q_j are the opposite covectors restricted to any chosen basis of W_x/span(x). Thus the 63 nonzero symmetric matrices give a complete necessary disjunction. Zero quotient covectors are retained. This is a necessary cover, not a negative result for balanced SEM13.

At selected point weight ten, the single rank-one form corresponding to the unique REG/REG quotient direction is impossible. A further rank-one FLAG refinement, stated separately below, uses the analytic universal FLAG no-five/live-fourteen theorem. Neither assertion excludes the other forms or any complete point-ten branch.

## Full-output formal coefficient argument

The [reviewed full selected-span theorem](../semisimple_near5_thirteen_fullspan18/README.md) gives rank(full B_J)=8 without thirteen-term minimality. The map from thirteen coefficient slots to full output covectors therefore has a five-dimensional kernel.

The [full outside-frame theorem](../semisimple_near5_thirteen_balanced_ten_normal_forms18/README.md) gives common restrictions A_i|W=a and C_i|W=a+d for i in I, and sum B_i=0. Hence the entire outside tensor vanishes on W×V×W, even on formal inputs: its diagonal is a(Z)(a+d)(Z) sum B_i=0. Alternation of the actual tensor implies

`sum_(j in J) B_j p_j(Z) q_j(Z)=0`

as an ordinary polynomial with coefficients in the full eight-dimensional output space. There are six unreduced quadratic monomials in three variables. Their thirteen-slot coefficient rows lie in the five-dimensional full-output kernel. A nonzero binary dependence among those six rows exists by rank-nullity.

Use the three diagonal entries of H for the coefficients of Z_i^2, and its off-diagonal entries for Z_i Z_l. For a slot j the dependence evaluates to

`sum_i H_ii p_ji q_ji + sum_(i<l) H_il(p_ji q_jl+p_jl q_ji) = p_j^T H q_j`.

No formal square is replaced by a linear monomial. The coefficient dependence itself is binary; an arbitrary extension-field dependence would not justify a 63-element cover. The stated finite cover is over F2 only. All full Ann(W) factor extensions remain unrestricted.

The intrinsic congruence types of the 63 matrices have sizes seven of rank one, seven alternating of rank two, twenty-one nonalternating of rank two, and twenty-eight of rank three. Their allowed nonzero quotient pairs number respectively33,25,25,21. Including zero factors gives48,40,40,36 pairs. The allowed rank-one matrices span the full eight-dimensional hyperplane in every case. These congruences are only abstract quotient coordinate changes. No reduction from 63 physical orientations to four actual cases is claimed.

## Rank-one form at the regular quotient direction

For H=u u^T the condition is p_j(u)q_j(u)=0 slot by slot. The opposite inside point supports at u are disjoint. At balanced selected weight ten, the reviewed regular-pair theorem gives both opposite inside counts at least nine at the unique REG/REG quotient direction. Two disjoint subsets of thirteen slots cannot both have size nine. That rank-one matrix is therefore excluded. The data gives its mask for each of the 28 actual SEM inputs, leaving a necessary cover of at most 62 forms.

The same contradiction already follows from the earlier inside lower bound seven. No analytic no-FLAG-five or universal SEM thirteen-live conclusion is required for this regular rank-one exclusion.

## Conditional rank-one FLAG refinement

This paragraph additionally assumes the separately reviewed analytic universal FLAG no-five/live-fourteen conclusions for ordinary length at most eighteen. Let f be one of the three FLAG inputs in W_x other than x. Its paired point f+x is regular. Suppose H=u u^T for their quotient direction.

At f neither opposite family can have tight weight four. If its common outside-I evaluation were one, its five outside terms would already exceed four. If it were zero, its four active slots would lie in J. Tightness puts their selected B columns in Ann(W_f), hence makes B(x)=0 on them because x belongs to W_f. Only the three R=J\K selected-x-zero slots are available, a contradiction. Together with the FLAG-five exclusion, both opposite full weights at f are at least six. Direct regular strictness at f+x gives full weights at least seven.

Write e_A,e_C for the common outside bits at f, and a,c for the two inside counts at that quotient direction. The paired full weights are a+5e_A and a+5(1−e_A), and similarly for c. Thus a is at least six when e_A=0 and at least seven when e_A=1; likewise for c. Rank-one orthogonality makes the inside supports disjoint, so a+c<=13. Both bits one are impossible.

If both outside bits are zero, the only count pairs are (6,6),(6,7),(7,6). At the same FLAG point, an active six-slot opposite slice has selected full column rank five, and an active seven-slot opposite slice has selected full column rank at most six, by the reviewed FLAG slack-line theorem and radical-live-fourteen bound. Both active selected spans contain the actual four-dimensional image Ann(W_f). Their disjoint active sets and at most13−a−c remaining selected slots therefore give

`rank(full B_J) <= (a−1)+(c−1)−4+(13−a−c)=7`,

contradicting full span eight. Hence exactly one outside bit is one. The sole remaining count profiles are

| outside bits (A,C) | inside counts (A,C) |
|---|---|
| (1,0) | (7,6) |
| (0,1) | (6,7) |

Equivalently the full outside difference d satisfies d(f)=1. This is a necessary residual profile; it is not excluded here. The three FLAG representatives sum to x, so d(x)=0 also prevents all three of their rank-one forms from remaining simultaneously for a fixed d.

## Replay and scope

The data checks all63 forms, every zero-retaining pair domain, all4,032 coefficient pairings, all168 intrinsic basis changes, and all28 actual SEM radicals with their196 physical rank-one directions. It also checks the complete five admissible FLAG scalar cases after the stated lower bounds and disjointness: three full-span contradictions and two retained profiles. Both freezing and an ordinary JSON round-trip replay pass.

The unrestricted form cover and regular rank-one exclusion do not use the analytic FLAG chain. Only the explicitly marked FLAG refinement does. No restricted thirteen-term minimality, global minimum-six assumption, zero-factor discard, external classification, solver, production admission or global rank-nineteen conclusion occurs. Formalization remains pending; the certified interval stays18–19.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_balanced_quadratic_cover18/verify.py`.

Data SHA256: `8284bfb5d28ce14ccbda75eca34cc5c7f86e706a19af19bbc87f92f0ea1b9a07`.
Verifier SHA256: `1a8ed715caae582e53d1d811b3c259cb8dda837731353034ea6d3df8bd536e5b`.
Agent2's independent mathematical and finite review passes; see `ANALYTIC_INDEPENDENT_REVIEW.md` and `analytic_independent_audit.json`. Lean composition remains pending.
