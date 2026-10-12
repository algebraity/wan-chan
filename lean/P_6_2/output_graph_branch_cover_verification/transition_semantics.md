The [scoped audit](transition_verification.json) records ordinary Lean kernel
acceptance of all 19,956 pooled projected-span transitions, partitioned into
seventy-eight literal arrays. The first seventy-seven have 256 records each;
the final array has 244. Each public source is byte-identical to its checked
source. Authentication of all imported project dependencies is a separate closure
audit.

[ConcreteTransition.lean](ConcreteTransition.lean) checks that each parent and
child span index is below 3,406, that the quotient word is below 256, and that
the child projected-span mask equals the union of the parent mask and its exact
XOR translate by that quotient word. Each finite leaf proves its block check
with `decide +kernel`.

[Agent4TransitionGetterAssemblyFinal.lean](Agent4TransitionGetterAssemblyFinal.lean)
assembles all accepted block checks and the exact block sizes. For every natural
index below 19,956 it proves the actual `getSpanTransition` lookup is checked,
including the partial final block, and extracts all index bounds and the numerical
span-union equation. The original literal dispatcher and getter are retained.

[CommonTransitionMeanings.lean](CommonTransitionMeanings.lean) converts that
numerical equation into the typed span-extension property for an actual packed
candidate whose quotient is the saved quotient word. Reported axioms are
`propext`, `Classical.choice` and `Quot.sound`. This component establishes neither
all concrete branch-row acceptance nor the ordinary rank conclusion.
