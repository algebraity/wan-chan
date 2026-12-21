# Offset one leaves only a zero-P semisimple tight-four case

In the precise original P3/H4 form, the P5 offset at the unique I/H common
kernel point t has only two remaining possibilities:

* At offset zero, A(t) is5 through9 for SEM t and6 through9 for FLAG t.
* At offset one, t is SEM, A(t)=4, the unique full G middle kernel has zero
  original P evaluation word, and the original c(t)=d(t)=1.

In the second alternative, both original B and C families are exactly
thirteen-live on W_t. Their zero sets are respectively K4 plus one original
I_P slot, and K4 plus one original I_L slot, where K is the A(t)-active G set.
The two extra original slots are different. This is a complete necessary
frontier, not an exclusion of P3/H4, offset zero, or that last offset-one
case. All original full factors, projected zero products and lifts remain.

## The offset-one weight alternatives have already been closed

The [common-point rank theorem](../semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/README.md)
gives A(t) in{4,5} for SEM t and A(t)=4 for FLAG t when m(t)=1.
The [complete weight-five contradiction](../semisimple_near5_thirteen_mu1_P3H4_sem_point5_obstruction18/README.md)
excludes the SEM weight-five alternative, including both target own-point
orientations. Therefore every remaining offset-one case is tight four.

The [tight-four obstruction](../semisimple_near5_thirteen_mu1_P3H4_offset_one_tight4_obstruction18/README.md)
forces c(t)=1. In every nonzero-P original G-kernel stratum the earlier
I/H form gives d in N_x, and the I/H common kernel gives c(t)+d(t)=0.
Thus those strata would have c(t)=0 and are impossible. The remaining
original full G kernel v has rank four and zero P word. Its original
missing first columns e0,e1 and H plane lie in N_v, and the common point
t belongs to T=W_x intersect rad(M_v). Since c+d vanishes at t,
c(t)=d(t)=1 is required.

## A literal extra middle zero excludes every FLAG point

The complete zero-P cover has192 original frame/kernel cases. In each,
T has three nonzero rank-four points: one FLAG and two SEM. For every one
of these576 physical frame/point pairs, exactly one original outside B_I
column belongs to N_t. It is always a P column. At the FLAG point no
missing C_L belongs to N_t; at each SEM point exactly one does. The finite
checker reconstructs these literal full covector memberships through the
actual tensor; no free original lift enters these fixed columns.

Tightness at A(t)=4 puts both B_K and C_K in N_t, for four distinct G slots.
The additional original B_I column gives a fifth B zero on W_t. A FLAG
point permits at most four such zeros by the actual live-fourteen theorem.
Hence every FLAG tight-four zero-P case is impossible as well.

## The remaining original SEM zero sets are completely known

At a remaining SEM point the four K slots and the one original B_I_P
column are five distinct B zeros on W_t. The four K slots and the one
original C_I_L column are five distinct C zeros. The SEM live-thirteen
floor permits no sixth zero, so both zero sets are exact and both families
are exactly thirteen-live. The fixed B slot is in P and the fixed C slot
is in L, hence they differ.

Because c(t)=1 and every original N_x shift vanishes at t, the C value
of this extra B-zero P slot is one. Its A value is zero, since all original
I/H first factors vanish at t. These statements concern the original
complete covectors. They do not imply that an arbitrary projected-zero G
product has its third factor zero; either projected factor may vanish.

There are384 zero-P frame/SEM-point pairs in this necessary over-cover.
They are not384 decompositions, and the still free original first-factor
choices can impose further conditions. Actual simultaneous transports
cover all28 SEM centers as in the pinned domain theorem. Offset-zero
cases are retained without applying any offset-one argument to them.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. The proof composes the
three explicitly linked analytic theorems and a new complete fixed-column
membership census. It uses no solver, proof history, global minimum-six or
extension-field premise. Independent review, fresh root replay and actual
Lean composition remain separate gates. Certified global rank remains18–19.

Independent semantic and complete original-frame review: PASS. See [the independent review](INDEPENDENT_REVIEW.md) and the separate `independent_audit.py` / `independent_audit.json`. Frozen primary bytes and original receipt were preserved.
