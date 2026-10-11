# Conditional factor-class capacity packet

Status: the generic field-to-label interface and Boolean capacity theorems are kernel checked. The tensor-specific finite classes and their support-derived capacities remain pending. This module approves no packet for the running search.

The module formalizes [the analytic capacity argument](../../../proofs/P_6_3/factor_class_capacity/proof.md). Four classes have capacity one and four have capacity two. The fourteen positions partition into the eight label fibers, so their sum fourteen contradicts the total capacity twelve whenever all eight fiber bounds hold.

`RowMismatch` is the disjunction of six negative primary indicators. Under the actual one-hot domains it means precisely that the six field coordinates differ from the indicated row. `MatchCNF` therefore forces a label for each represented projective word. Both the complete row representation and its actual row-to-class mapping are explicit premises. No zero row is silently assigned a projective label.

`label_extension` creates fresh exactly-one labels, the matching implications, and the pair/triple capacity clauses from the eight field-fiber bounds. It leaves the primary trits and all previous auxiliary assignments unchanged. The tensor capacities must first be proved from actual-field support certificates. `no_label_packet` proves the abstract Boolean label clauses inconsistent, with no tensor-rank conclusion until this model-extension premise is closed.

All checked declarations use only `propext`, `Classical.choice`, and `Quot.sound`. Integer allocation, the exact ordered emitter, joint previous-packet preservation, and all finite field premises require their own complete audit before publication.
