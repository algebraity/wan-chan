# Actual physical pencil contexts and original full slots

The Lean public theorem `Sl3Rank.Sl3.P3H4Pencil.original_slots_physical_context_impossible` proves a conditional obstruction on the original full factors. It constructs its actual pencil internally. It does not yet prove that every relevant original P3/H4 normal-form branch supplies a context and all the listed hypotheses, and it does not exclude the whole P3/H4 case or establish tensor rank 19.

## Exact statement and scope

Let `D` be any ordinary binary decomposition of the actual tensor `tau`, of any length `r`. Fix one of the 144 literal physical records and an injective map `g : Fin 9 -> Fin r` naming nine original slots. Write `x=vec 8 64`, let the record supply physical pencil directions `t0,t1`, the first-factor plane `S=span{s0,s1}`, and physical inputs `v,w`. Assume:

1. Every original slot outside `g` has first factor zero on both `t0,t1`.
2. The selected original middle evaluation word `B_G(x)` is nonzero.
3. At every outside original slot, the first factor belongs to `S` or the middle factor vanishes at `x`.
4. At most three outside original middle factors evaluate to one at `x`.
5. Some original slot has both its middle and third factors equal to one at `x`.

These conditions are incompatible. The theorem has no additional assumption about an externally supplied pencil decomposition, no rank-eight premise supplied by the caller, no assumption that individual original third factors agree with middle factors, and no replacement of full original factors by projected markers. The conditional theorem does not require `r<=18`; the application to the named rank-18 normal form must still derive the explicit hypotheses above.

## Kernel-checked physical data

`Contexts.lean` contains 144 literal records, deterministically joined from the independently reviewed analytic input to the existing actual pencil catalogue. `contexts_ready` proves the following facts by `decide +kernel`, using only the standard three axioms:

- The actual pencil record has valid geometry and recorded lower bound eight.
- Both actual matrices `tau(t0,-,-)` and `tau(t1,-,-)` annihilate the full physical vectors `x` and `v`.
- Both `s0` and `s1` annihilate `w` under the actual coordinate pairing.
- The full actual coefficient `tau(w,x,v)` equals one.

The exporter pins the two reviewed input files and reproduces the entire Lean context file byte for byte. The context theorem does not assume the analytic input's geometric conclusions. Those conclusions used by the proof are independently checked on the literal physical matrices and coefficient. It does not prove automatic coverage of every original normal form by the context array.

## Original-factor argument

`Selection.lean` defines a selected pencil whose first factors are the actual evaluations `(A_g(u)(t0), A_g(u)(t1))`, and whose middle and third factors are exactly the full original `B_g(u), C_g(u)`. Injectivity of `g` and condition 1 identify its full tensor with the actual two-plane pencil. This is equality of all coefficients, obtained by comparing the complete selected and original ordinary term sums.

The existing actual pencil certificate theorem supplies rank at least eight. The two full radical equalities give a zero middle contraction at `x` and a zero third contraction at `v`. The positive original coefficient `tau(w,x,v)=1` forces the selected original word `C_G(v)` to be nonzero: the first-plane annihilation in condition 3 kills every outside term's contribution, and otherwise a zero selected third word would make the entire original coefficient zero. `dot_zero_on_recorded_plane` proves the required plane annihilation by linear span induction.

The previously verified generic theorem `two_zero_slices_force_common_single_slot` now applies to the nine-term selected pencil. Its proof uses a complete original AC relation to absorb one term, obtains an eight-term minimal expression, and uses full pair-family independence. It concludes that both original selected words have the same unique support slot, and the selected first factor at that slot is zero. In particular the selected middle word has Hamming weight one. The retained original first/third factors and the changed middle factors in the absorption step are distinguished explicitly in the generic source and its separate semantic account.

`wt2_le_selected_plus_outside` proves the full original point weight is at most one plus the number of outside active original middle factors. Condition 4 therefore gives `D.wt2 x<=4`. The actual nonzero input `x` has slice matrix rank at least four, so the full original middle slice is tight. Since the actual alternating symmetric tensor has `x` in its own slice radical, the tight-slice theorem forces every active original third factor to vanish at `x`. Condition 5 contradicts this conclusion.

## Verification and inherited assumptions

The fresh context gate compiled `MinimalPairs`, `ZeroSlices`, `Absorption`, `FullCoefficient`, `ActualPencil`, `Contexts`, `PointContradiction`, and `ScopedConditional` in a new isolated library, with 67 transitive source pins, 59 inherited cached dependency object pins, and 19 exact public axiom checks. It took 138.657284 seconds, from 2026-10-16T05:39:22.491325+00:00 to 2026-10-16T05:41:41.148607+00:00. The extension compiled the changed `Selection` and `OriginalSlots` modules in another isolated library, importing the authenticated eight fresh objects, in 5.291594 seconds, from 2026-10-16T05:42:56.704087+00:00 to 2026-10-16T05:43:01.995675+00:00. Both source/input/tool inventories were rechecked after compilation.

The geometric contexts, full coefficient/counting lemmas, original selection identity, first-plane annihilation, generic absorption core, and final tight-point lemma use exactly `propext`, `Classical.choice`, and `Quot.sound`. The public actual rank-eight implication and its original-slot consequence inherit exactly 73 axioms: those three plus the existing 70 `Sl3Rank.PC.cert_*` pencil certificate native axioms. There is no new native premise and no `sorryAx`. The existing FLAG lower-13 native axiom is not used here. No production CNF, manifest, running solver, or existing frozen receipt was changed.

Reproduce the two gates from the repository root:

```sh
python3 code/sl3_F_2/verify_p3h4_physical_contexts_lean.py --output .work/replay_p3h4_contexts --result .work/replay_p3h4_contexts/verification.json --cpu 56
python3 code/sl3_F_2/verify_p3h4_original_slots_lean.py --contexts-build .work/replay_p3h4_contexts --output .work/replay_p3h4_original_slots --result .work/replay_p3h4_original_slots/verification.json --cpu 57
```

The first fresh receipt is `lean/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/physical_context_verification.json`; the stronger extension receipt is `lean/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/original_slots_verification.json`. Result copies are in the matching `results/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18` directory. This is ordinary binary tensor rank only; no extension-field transfer is asserted.
