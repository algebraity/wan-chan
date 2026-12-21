# Lean semantic bridge

The complete actual theorem, arbitrary-lift argument, finite transport coverage and axiom inventory are documented in [the Lean README](../../../lean/sl3_F_2/flag_near5_double_ten_residual18/README.md).

The public entry points are `Sl3Rank.Sl3.FlagDoubleTen.commuting_fives_impossible` and `Sl3Rank.Sl3.FlagDoubleTen.commuting_any_fives_impossible`. Both quantify an actual ordinary binary decomposition with at most eighteen terms and actual distinct commuting FLAG inputs. The first excludes the same selected family having point weight five at both inputs; the second allows any five mode at each input. No factor-image or residual-family hypothesis is supplied by the caller: the proof derives both from the actual decomposition.

[The reproducer](../../../code/sl3_F_2/verify_double_ten_actual_lean.py) checks the frozen fourteen-source inventory, recompiles all local sources, and recompiles explicit actual-tensor aliases. [Verification metadata](../../../lean/sl3_F_2/flag_near5_double_ten_residual18/verification.json) records the exact result and trust inventory. No new native premise is used. This result does not by itself exclude isolated near-five triggers or prove global rank nineteen.
