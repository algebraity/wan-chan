# Generic actual-field transport semantics

Status: the generic transport lemmas are kernel checked. They do not certify any finite transport matrix, seed, cover, or lower bound; those identities require separate proofs.

`Transport.lean` formalizes the transport step of [the analytic nine-seed proof](../../../proofs/P_6_3/compact_support_averaging_lower_bound/proof.md). The input space is the six actual polynomial coefficients over `F3 = ZMod 3`, and the output retains all eleven product coefficients. `ProductTransport p q` is the equality of the genuine products of every pair of transformed coordinate vectors with the output transform of their products. The generic bilinear expansion derives this identity for every pair of actual inputs.

`inputTransport p u` precomposes each input functional by `p`. Both independent input families undergo that precomposition separately. The output family is compensated by an actual matrix `inv` satisfying the left identity `inv*q=1`. `transport_exact` proves the transformed family remains an ordinary exact formula. Zero and repeated factors are allowed. No input-inverse premise or external substitution theorem is used.

`transported_support` is an equality between transformed first-factor support on an explicit seed list and original first-factor support on its actual `p` image. `transport_lower` transports a lower bound that holds for every ordinary exact fourteen-term formula. It assumes that universal seed bound explicitly.

The checked declarations use only `propext`, `Classical.choice`, and `Quot.sound`. The finite matrix and containment certificates remain pending; this file approves no new search clauses.
