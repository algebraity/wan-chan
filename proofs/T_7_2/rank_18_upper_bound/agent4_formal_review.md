The eighteen literal triples now have a complete ordinary Lean kernel proof
for actual multiplication in \(\mathbb F_2[x]/(x^7)\). This establishes an
ordinary upper bound of eighteen; it supplies no lower bound or exact-rank
conclusion.

[Witness.lean](../../../lean/T_7_2/rank_18_upper_bound/Witness.lean)
contains three eighteen-element mask lists. Independent parsing matches every
entry to the unchanged [literal witness](witness.json). Its `factor` function
reads bit \(i\) as coefficient \(i\) in the ordered quotient basis
\((1,x,\ldots,x^6)\). Gamma is the actual output vector, with no reversal.
The two input-factor families are independently chosen.

`coefficients_exact` checks all 343 identities in actual `ZMod 2` using
`decide +kernel`. The tensor coefficient is \([i+j=k]\) for \(i,j,k<7\),
so all products of degree at least seven vanish. The generic coefficient
soundness theorem proves the formula on every input. The quotient-coordinate
equivalence proves genuine quotient multiplication. The final
`actual_ordinary_rank_at_most_eighteen` theorem quantifies actual quotient-space
linear input functionals and quotient-valued outputs without an additional
mathematical premise.

The [accepted ten-source audit](../../../lean/T_7_2/rank_18_upper_bound/verification.json)
records ten fresh successful kernel commands, genuine pre-command project
input tuples and unchanged inputs afterward. The
[independent binding](agent4_formal_binding.json) rehashes every public proof
source and original regular object, every actual import tuple, and the
complete recursive project closure. It retains the nine differing serialized
objects relative to the root's baseline audit explicitly. Equal source bytes
are not used to assert object-byte equality. Reported axioms are only
`propext`, `Classical.choice` and `Quot.sound`.

The original accepted audit records the ten actual Lean commands. It does
not establish a pre-command pin for its Python orchestration source. The
current public verifier has a different option spelling from that earlier
interface. [The additive reproduction note](../../../lean/T_7_2/rank_18_upper_bound/reproduce.md)
gives the correct current `--target` command and preserves that distinction;
the current verifier is not attributed as the historical producer. No
historical manifest or source-stability claim is retroactively added.

The unchanged [native receipt](native_verification.json) separately checks
all 343 coefficients and 16,384 ordered inputs. Its checks corroborate the
literal witness; the formal upper bound follows from the kernel proof and
actual quotient semantics. This independent review launches no new Lean or
solver process and uses no external lower bound.
