The rank-two matrix-space supports in the reviewed proof now have a
[generic Lean geometry layer](../../../lean/sl3_F_2/flag_near5_eight_obstruction18/GEOMETRY.md).
It proves all seven plane dimensions, all forty-nine ordered plane tensor
sum dimensions, the nonzero rank-one preimage of Alt3+(P tensor P), and the
six-dimensional rank-one-generation obstruction. Every finite check is
kernel-reduced, and all generic consequences have only the three standard
axioms. No native premise is introduced.

There is also a conditional actual lemma:
`Sl3Rank.Sl3.FlagEight.proper_remaining_plane`. In the canonical actual
near-five normal form, if a plane P contains the first opposite active
restrictions and the remaining middle span has dimension at most two, that
remaining span is P. The full actual decomposition supplies Alt3 pair-space
containment and all zero-block implications; the two stated plane/span
premises remain explicit. This actual lemma has the inherited FLAG13 premise
plus the three standard axioms.

The complete actual weight-eight contradiction is still pending. In
particular, the full-basis compression must discharge the alternative
remaining span dimension three, and the resulting plane equality must be
connected to the actual paired point floors. The verified geometry alone
changes neither production clauses nor the global rank interval18–19.

See [source inventory](../../../lean/sl3_F_2/flag_near5_eight_obstruction18/geometry_verification.json)
and [fresh-source reproducer](../../../code/sl3_F_2/verify_flag_plane_geometry18_lean.py).
