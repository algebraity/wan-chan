# Nonzero selected original factors are derived from minimality

`Sl3Rank.Sl3.Sem12Actual.actual_live12_original_selected_full_factors_ne_zero`
proves that every full original first, second and third factor on the
twelve selected radical-live slots is nonzero. It assumes an actual
ordinary full decomposition of `tau`, any actual rank-four input, and
selected live count twelve. No bound on total expression length or
nonzero-factor premise is used. Outside slots may still have zero or
repeated factors.

The generic theorem `ordinary_minimal_all_factors_ne_zero` deletes an
original slot if any of its three factors is zero. The same tensor then
has an expression with one fewer term, contradicting the displayed
ordinary minimality lower bound. This uses the existing ordinary
decomposition restriction theorem and retains all other original slots.

The actual theorem uses the frozen SEM12 extraction to construct the
twelve-term one-mode restriction from exactly the original selected
slots. Its first and third factors are the full original factors; its
middle factor is the original factor restricted by the actual radical
basis rows. The inherited true ordinary lower bound twelve makes this
displayed expression minimal. An explicit equivalence of the original
selected slots with `Fin 12` transfers the derived nonzero first and
third factors back to every original slot. A zero full original middle
factor would have zero actual restriction, contradicting the same
minimality conclusion.

Thus later arguments may use nonzero selected opposite factors as a
proved consequence. They may not impose a global nonzero-factor ansatz
on outside slots. The theorem covers all 49 actual rank-four directions
(including the 28 SEM directions) with exactly five inherited actual
axioms: the standard three plus E12/H1 for the true intrinsic lower
bound twelve. The generic theorem has exactly the standard three.
There is no new native premise or FLAG/global-lower-bound dependency.

The [fresh reproducer](../../../code/sl3_F_2/verify_sem12_selected_nonzero_lean.py)
rebuilds the new source over the 35 authenticated prior fresh objects,
checks both public axiom sets exactly and reauthenticates every prior
source, object, log, input and tool pin before and after compilation.
The [machine receipt](../../../lean/sl3_F_2/semisimple_minimal12_exclusion18/selected_nonzero_verification.json)
preserves the original extraction and point-five receipts.

This is an additional original-factor interface for the SEM12 completion
proof. It does not establish the complete SEM12 exclusion, an intrinsic
rank-thirteen bound, exact global rank or an extension-field theorem.
No solver or production state is changed.
