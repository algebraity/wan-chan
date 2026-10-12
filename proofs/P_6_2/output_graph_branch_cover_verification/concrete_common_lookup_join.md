# Join the accepted common tables to every case lookup

Let `ConcreteMasks.masks` be the certified mask system with the saved saturated
colors, translated colors, normalization masks and pooled span/dependency
getters. Its descriptor predicate is definitionally the numerical predicate
`descriptorCoverNat`: both use the same bound saturation at six, the same
query word modulo 2048, the same stabilizer word modulo 64, the same dependency
getter, the same ordered query intersection and the same child-mask inclusion.
Unfolding those definitions proves their equality for every actual descriptor.

The all-natural descriptor endpoint `descriptor_getter_all` proves acceptance
of `descriptorCoverNat(getDescriptor(i))` for every natural index `i`, including
the total getter's fallback values. The definitional equality therefore gives
the certified descriptor cover for every descriptor used by a case lookup.
The finite transition getter theorem, for every index below 19,956, gives a
bounded quotient word and the exact projected-mask union with its XOR
translate. Together with the pooled fiber and actual common-mask meanings,
this is the actual cached-span extension meaning. The checked fast fixed-mask
getter equals the original fixed-mask value at every actual eleven-bit word;
the original finite meaning is precisely which of the six actual maps fixes
that word. Hence the fast getter has the same actual meaning.

Define `makeCaseLookup` using arbitrary natural node count, bundled row getter
and weight function, and the three shared getters `getDescriptor`,
`getSpanTransition` and `getFixedMaskFast`. The preceding descriptor, transition
and fixed-map facts satisfy every field of its `BranchSemantics` proposition.
The actual lower and action meanings come from the certified mask system.
No acceptance of the supplied rows, restriction on the supplied weight function
or property of the supplied node count is needed for this shared-table join.
Those are separate premises when the lookup is used to exclude an embedding.

Until every descriptor block and its total-getter assembly has been accepted,
the join has that descriptor-cover theorem as an explicit hypothesis. Once the
checked endpoint is supplied, the shared-table semantics are unconditional for
every such case lookup. This join alone does not prove any representative tree
fails or establish the final rank result; the true codeword weights, bounded row
checks, root state and conditional tree induction remain required.
