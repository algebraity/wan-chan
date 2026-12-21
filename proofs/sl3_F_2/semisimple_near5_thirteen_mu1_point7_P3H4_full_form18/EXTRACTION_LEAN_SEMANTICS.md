# Actual original-factor near-five support extraction

`Extraction.lean` provides the initial actual original-slot extraction bridge for the P3/H4 full form. It proves the zero-side orientation, forces length eighteen, and extracts the exact original I5/P3/L2/H4/G9 support counts and first/third point evaluations. It uses completion-level opposite live floors as explicit hypotheses. It does not assume an intrinsic semisimple restriction rank of thirteen.

The bare SEM radical restriction has sharp ordinary rank twelve. The analytic lower bound thirteen used here is a statement about full ordinary decompositions with at most eighteen terms, obtained by excluding SEM-live-twelve completions. That actual no-SEM-live-at-most-twelve completion theorem remains an upstream Lean obligation. The formal source, receipt and reproducer distinguish these statements explicitly. No vacuous intrinsic lower-thirteen premise is used or added to production.

## Actual orientation and length

Let `D.eval=tau` be an ordinary binary decomposition of length r<=18, and let x be an actual input with matrix rank four and first point weight five. Assume the full original B and C factor families each have at least thirteen live restrictions on W_x. The actual rank-four near-tight slice theorem gives one of the two alternatives:

- Every original term with A_t(x)=1 has full B_t vanishing on W_x.
- Every such original term has full C_t vanishing on W_x.

The theorem does not choose new factors. The two alternatives are related by a whole-mode swap of the original opposite families. On the chosen zero side, five original A-active slots are disjoint from at least thirteen original live slots. Thus r>=18, and r<=18 forces r=18. This argument does not invoke global tensor minimality or an intrinsic restriction-rank-thirteen assumption.

On eighteen slots the chosen opposite family has exactly five zero restrictions. Those five zero slots contain the five original A-active slots, so their supports agree exactly; the opposite live count is exactly thirteen. `exact_five_original_zero_slots` proves the support equality and both exact counts. `actual_near_five_orientations` proves the two possible actual full-factor orientations, while `actual_near_five_length_eighteen` handles arbitrary r<=18 before any substitution of r=18.

## Original P3/H4/G9 partition

After choosing the B-zero side, let I be the actual original support A_t(x)=1. Define P as the I slots with C_t(x)=1 and L as the remaining I slots. Define H as the original slots outside I with C_t(x)=1, and G as those outside I with C_t(x) different from one.

If the original third point weight is seven and |P|=3, direct finite-set partition identities give

`|I|=5, |P|=3, |L|=2, |H|=4, |G|=9`.

Every original slot is in I, H or G; no original term or full lift is dropped. Every I slot has original A(x)=1 and B annihilating W_x. Every H slot has original A(x)=0, original C(x)=1 and a nonzero full original B restriction on W_x. Every G slot has original A(x)=C(x)=0 and a nonzero full original B restriction on W_x. The zero evaluations follow from the binary scalar dichotomy, and B-liveness follows from the exact equality of the original I support with all B-zero slots.

These are literal supports of the given original factors; no finite catalogue, projected marker, full-factor replacement or chosen lift is involved in this extraction.

## What remains

This bridge does not prove the actual no-SEM-live-at-most-twelve completion theorem providing its floors. It also does not derive the subsequent precise active-rank orientation, full H-plane rank-two parameterization, full B_G rank seven, or literal S/v/t/cross context coverage. Those are named downstream normal-form obligations before the complete analytic P3/H4 master can be counted as a full actual Lean theorem. The previously verified physical pencil and positive-coefficient leaves cannot replace these obligations.

The point/support premises are explicit: actual matrix rank four, source point weight five, opposite full completion floors, third point weight seven, and three original outside active slots for the P3/H4 branch. No whole P3/H4, exact global rank or extension-field result is claimed by this extraction receipt.

## Fresh gate

The fresh source gate passed in 21.116968 seconds, from 2026-10-16T06:06:13.197511+00:00 to 2026-10-16T06:06:34.314476+00:00, with 24 transitive formal source pins, 2 reviewed input pins, 2 reproducer/tool pins and 23 inherited cached object pins. All eight public axiom gates are exactly `propext`, `Classical.choice`, `Quot.sound`. There is no native premise or `sorryAx`. Original frozen inventories and all running solver/RAM objects are unchanged.

Reproduce from the repository root:

```sh
python3 code/sl3_F_2/verify_sem_P3H4_original_extraction_lean.py --output .work/replay_sem_original_extraction --result .work/replay_sem_original_extraction/verification.json --cpu 57
```

The frozen receipt is `lean/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/extraction_verification.json`; a matching copy is in `results/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/extraction_primary_verification.json`.
