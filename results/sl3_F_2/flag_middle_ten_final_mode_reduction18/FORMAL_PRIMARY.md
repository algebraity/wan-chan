# Actual representatives 0 and 10: primary Lean completion

Both actual ordinary completion contradictions are kernel compiled:
`Sl3Rank.BinaryMinor.FinalModes.actual_rep0_impossible` and `actual_rep10_impossible`.
The final Main and the exact public aliases from the reproducer passed at
2026-10-15 19:10:49.076684 UTC. The primary builds used cached dependencies;
the fresh isolated parent audit is pending.

The exact actual theorem axioms are the standard three plus the inherited
`Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1`. There is no new
native premise. The generic finite and ordinary-product interpreters use
the standard three axioms.

The matching [Lean directory](../../../lean/sl3_F_2/flag_middle_ten_final_mode_reduction18/README.md)
records 277 new sources, 1,606 pinned formal sources, and 270 byte-identical
regenerated exports. The [semantic bridge](../../../proofs/sl3_F_2/flag_middle_ten_final_mode_reduction18/LEAN_SEMANTICS.md)
explains why all full ordinary factors and original product leaves are covered.
The fresh reproducer is `code/sl3_F_2/verify_flag_final_mode_actual_lean.py`.

No solver ran, no production packet or formula changed, and no global tensor
rank bound changed. Actual representatives 1, 5 and 26 remain before the
full no-FLAG-five composition can close.
