# Compact placement query for the two-code high-rank-four escape

This package gives a small independent CNF relaxation of the conditional
selected-family branch covered completely by the twelve physical/code anchor
cases in [triangle_free_code_point_cover18](../triangle_free_code_point_cover18/README.md).
Its factors have one of the two explicitly classified triangle-free binary
[18,8,6] codes and selected weight at least seven at all forty-nine physical
rank-four directions. No opposite factors or tensor coefficient equations
are present. A SAT model is a feasible code placement, not a decomposition.
An UNSAT result can eliminate its conditional anchor case only after full
formal coverage; it cannot by itself prove unrestricted rank nineteen.

The source is frozen at `.work/analytic/triangle_free_code_orientation18.py`.
Agent 1 may promote it byte-for-byte to `code/sl3_F_2`. `input.json` records
all source/dependency hashes and all thirty-six stage/case CNF identities.

## Variables, coordinates and inverse matrices

The first sixty-four variables are an 8-by-8 binary matrix M, row-major; the
next sixty-four form an 8-by-8 matrix N. M maps physical input columns to
canonical code-input columns. For each i,j the formula asserts

    XOR_(k=0)^7 (M_ik AND N_kj) = [i=j].

Thus MN=I. Over F2 a square right inverse makes M invertible and N=M^-1;
there is no extra GL8 assumption. Every AND and XOR gate has its full truth
table equivalence. The opposite product NM=I follows by linear algebra and
is also checked on decoded models.

For any nonzero code input y, N y is computed by cached XOR chains. For each
forbidden physical input x the clause

    N y != x

is an eight-literal disjunction: the bit literal is negative when x_i=1 and
positive when x_i=0. Each anchor explicitly asserts M x0=s and N s=x0.
The second equality is redundant under the inverse equations and exposes
both directions of propagation. The anchor pairs/order are exactly those
of the previously independently verified complete twelve-case cover.

## Stage zero: point placement

Every weight-six code input is forbidden from the forty-nine physical
rank-four points and the twenty-four plane65 points. The former restriction
is the selected branch. The latter is the proved plane65 point weight-eight
bound. Every weight-seven code input is also forbidden from the twenty-four
plane65 points. The canonical codes have minimum six, so these conditions
are exactly selected rank-four weights at least seven and selected plane65
weights at least eight.

All 10,795 existing pencil floors in `pencil_capacity18/data.json` are at
most ten. A triangle-free minimum-six code is automatically at least ten-live
on every input plane: its three nonzero weights sum to twice its live count;
the only smaller possible sum is eighteen, which would be the forbidden
six-triple. Therefore no additional clauses for those pencil floors are
needed. The positive controls nevertheless check every pencil independently.
This observation applies to the cited intrinsic pencil table, not to any
rank-seventeen-derived floor or unadmitted stronger pencil packet.

## Stage one: the admitted own plane-thirteen bound

For each physical plane65 point x, compute Mx and one Boolean flag:

    e8_x: canonical weight(Mx)=8.

The circuit needs only the forward table implication. For each code-input
value y of weight eight, add

    Mx=y implies e8_x.

All later occurrences of these flags are negative. The intended Boolean
values extend every allowed input assignment; flags taking extra true values
can only strengthen the exclusions. No converse table assumption is used.
For each plane with points x,y,z, add

    NOT e8_x OR NOT e8_y OR NOT e8_z.

The admitted own plane-live lower bound is thirteen. Under stage-zero point
weights at least eight, the only profile with live count below thirteen is
8,8,8. Thus this single clause expresses exactly that necessary consequence.

The admitted two-eights theorem is CROSS-FAMILY: own8,8,10 forces both
opposite families to have profile9,9,10 and live fourteen. A query retaining
only the selected family cannot exclude own8,8,10 from that theorem. The
selected code has no weight-nine words, but the opposite families have no
selected-code premise. This stage therefore permits own8,8,10 and adds no
same-family plane-fourteen assumption. If an opposite family is separately
known to have no weight-nine words, the cross-family implication could then
exclude this profile; that stronger branch is not encoded here.

## Stage two: separately pending selected-radical propagation

Stage two adds only the conditional result from
[selected_rank4_radical_live18](../selected_rank4_radical_live18/README.md):
the selected family is fourteen-live on every physical rank-four radical.
For a canonical column q_t and radical basis w_1,...,w_4, compute

    q_t dot M w_j,
    live_t = OR_(j=1)^4 (q_t dot M w_j).

Assert at least fourteen of its eighteen live_t literals. The shared counter
is `check_centralizer.CNF.at_least`, whose output implies the threshold;
canonical intended prefix-threshold values extend any satisfying inputs.
Only a positive final unit is used. This stage is labelled separately
because its new analytic proof has not yet been formally composed/admitted.
It is logically redundant given the code branch and actual radical geometry,
and is included for propagation rather than a stronger mathematical scope.

## Concrete feasible placements and controls

Two explicitly checked placements were found by a bounded elementary-matrix
walk. Their columns are

    code19: [71,177,55,5,133,241,99,10],
    code20: [125,196,144,105,53,217,123,12].

Both are invertible and satisfy all stage-zero/stage-one conditions (and additionally special-plane live fourteen), all
forty-nine stage-two live bounds and all 10,795 intrinsic pencil floors.
The already certified physical/code automorphisms transport these to
anchor cases2,3,4,5,6,7,8,9,10,11. Their full M,N matrices, physical weights,
actual covector columns and transport identities are checked directly.
No placement for anchor cases0/1 is asserted here.

For each of these ten controls, `positive_control(case,stage)` fixes all
128 M,N bits. The verifier constructs every intended gate, flag and counter,
checks every clause and independently checks the geometric conditions.
Agent 1 owns any RAM-CDCL solve and result record. The positive models
already demonstrate that the encoded geometry alone does not eliminate
both selected-code classes. The remaining mathematical issue involves
opposite-factor/tensor coupling or the other low-rank-four branches.

## API and status

`build(case_index,stage)` returns `(cnf,M_ids,N_ids,metadata)`; `decode` returns
the two matrices as lists of eight column images; `verify` checks all selected
geometric conditions for that stage. `positive_control` is available exactly
for the ten recorded anchor cases. This is a standalone formula and shares
no factor or auxiliary IDs with production encodings. It is never appended
as a suffix packet.

This package is a conditional solver specification and exact positive audit.
It adds no admitted universal bound and does not change the certified rank
interval18–19. The frozen source and all finite inputs are ready for Agent4's
independent audit and Agent3's eventual semantic composition.
