# Exact Lean bridge

The public interface is `Sat.FlagCommutingNo5Capacity.encode_sat`, with `sorted_inv_ext` retaining the same sorted actual factor tuple E. The [Lean README](../../../lean/sl3_F_2/flag_commuting_no5_capacity18/README.md) explains the reconstruction of the stage-seventeen cached RowSpec and the actual commuting-trigger theorem. All 378 positive clauses are derived from those exact existing counter outputs, with no new variable allocation.

[Verification metadata](../../../lean/sl3_F_2/flag_commuting_no5_capacity18/verification.json) records the unconditional 127-axiom model and whole-formula byte equality. [The reproducer](../../../code/sl3_F_2/verify_flag_commuting_no5_capacity18_lean_ram.py) leaves certificate and CNF artifacts in retained tmpfs. Production admission belongs to root. No full no-five or rank-nineteen claim is made here.
