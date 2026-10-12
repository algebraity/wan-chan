# Checked profile obstruction binding

The [binding record](agent4_formal_binding.json) authenticates the [87-module obstruction audit](../../../lean/P_6_2/output_profile_witness_tensor_obstruction/verification.json) and its independent successful compilation in the [joint audit](../../../results/P_6_2/prefix_conditional_output_support/formal_verification.json). All source and object hashes match, and the printed dependencies use only `propext`, `Classical.choice` and `Quot.sound`.

The six literal inverse matrices and actual input-coordinate minor indices in [Finite.lean](../../../lean/P_6_2/output_profile_witness_tensor_obstruction/Finite.lean) agree with the unchanged [certificate](certificate.json). They cover all twelve actual adjusted covectors with zero first prefix evaluation. Their ranks are at least 5, 4 and 4, while the displayed profile has tail supports 4, 3 and 3. The actual contraction factorization therefore forces all three first prefix evaluations to equal one, contradicting linearity at masks `48 xor 88 = 104`.

The [complete theorem](../../../lean/P_6_2/output_profile_witness_tensor_obstruction/Complete.lean) excludes every exact three-evaluation-shaped formula with these three support counts, independently of the order of its tail triples. It assumes no tail sorting, product avoidance, factor normalization, code census or solver refutation. The pure support-profile satisfying witness remains valid; the tensor obstruction concerns its realization as a shaped multiplication formula and gives no global tensor-rank bound.

Reproduce the binding with `python3 -B code/P_6_2/verify_prefix_conditional_binding.py`. The script authenticates existing successful checks without running a compiler or solver.
