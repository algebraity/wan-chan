# Independent generic descriptor soundness binding

The [binding script](bind_descriptor_soundness.py) authenticates the existing source and object hashes for the thirteen-module mask-set closure and fifteen-module descriptor closure. Its [record](agent4_descriptor_soundness_binding.json) checks the successful compiler records, their exact reuse commitments and complete project-local import coverage. Reported axioms are limited to `propext`, `Classical.choice` and `Quot.sound`; the binding performs no new compilation.

The accepted `descriptor_survivor_mem` theorem identifies the survivor mask with its precise mathematical predicate: the saved color bound, exclusion of the evaluation subspace, projected-span nonmembership, full-vector stabilizer inequalities and all selected translated-color tests. The `descriptor_cover_sound` theorem then obtains actual child membership from a checked mask inclusion.

Both theorems use an explicit `MaskSystem`. The meanings of its colors, translates, normalizations and dependency masks are premises. They do not certify that a supplied literal table satisfies those meanings, or that each raw node has the right descriptor and child bindings. Those concrete acceptance obligations remain separate from this generic proof and from the [native literal reconstruction](agent4_flat_mask_data_binding.md).
