# Exact array equality supplies the case-weight binding

This specializes the [case-weight binding](case_weight_binding.md) to the
unchanged concrete getters. At global case address `i < 2431`, select the actual
representative record from block `i/16`, element `i%16`. In the additive smaller
module partition, its defining source part has address `i/64`, since each part
contains four consecutive sixteen-record blocks. This module address does not
replace the global representative address or its family-local normalized index.

Let `r` be that exact selected `RawRepresentativeCode` and `A` the literal
`Case####.weights` array at the same global case address. Check the actual array
equality `A = r.orderedWeights`. For any `q : Fin 256`, substitute this equality
in `Case####.getWeight(q)=A.getD q.val 0`. The representative getter
`r.orderedWeights[q.val]!` uses the same natural fallback zero; the standard
array get-element/get-default identity therefore proves

\[
\operatorname{getWeight}(q)=r.\operatorname{orderedWeights}[q].
\]

No separate equality test at each use in a row is needed. The exact array
equality is checked once per case, and ordinary substitution transfers it to
every bounded weight query. Both arrays have the actual 256-entry length
required by their independently checked data and representative predicates.
The same argument also gives equality of the natural total getters, including
their zero fallbacks, if that stronger interface is useful.

This establishes only the equality between the two concrete arrays and their
getters. The actual codeword-weight meaning, matrix/domain certificates and
direct-cover destination semantics come from their separate checked
representative theorems. Combining that meaning with this equality gives the
true weights required by the already accepted original row predicates. The
original weight getter and every original bound, query and edge condition
remain unchanged.
