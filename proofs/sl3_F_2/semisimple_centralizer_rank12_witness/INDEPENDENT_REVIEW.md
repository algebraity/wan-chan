# Independent review of the positive SEM restriction control

PASS. Each of the thirty-six explicit twelve-term expressions equals the full actual restriction `tau|W x V x V`, where `W=[1,4,64,128]`. Combined with the separately inherited rank-twelve lower bound, the canonical SEM restriction has ordinary rank exactly twelve over `F2`. This is a local statement; none of the expressions is a full eighteen-term algorithm.

The [independent verifier](independent_audit.py) imports no primary verifier or project tensor helper. It reconstructs the eight ordered input matrices as flat `3 x 3` arrays and computes the commutator-trace tensor by ordinary matrix multiplication modulo two. It separately verifies that `64` is the specified idempotent, its contraction has rank four, and its radical is exactly the sixteen-element span of the displayed four inputs.

All 9,216 full coefficient identities are checked, including every coefficient involving the physical input coordinate omitted by a seven-coordinate quotient representation. A second reconstruction forms each outer-product matrix as a packed integer and sums its four selected-mode slices; all thirty-six packed tensors also equal the independently computed full 256-bit target. The stored opposite integers are evaluated directly as covectors, with no trace Gram conversion.

All thirty-six algorithms are distinct, all factors are nonzero, and every opposite factor annihilates the SEM input. As additional consistency checks, both opposite full-column spans have dimension seven and both relevant restricted pair-product families have rank twelve in every algorithm. These facts are verified from the explicit lists, without relying on discovery-search completeness.

The inherited lower-bound record is pinned and matches the canonical SEM direction and radical. This package supplies an upper bound, not a new lower-bound proof. The twelve-live restriction is therefore a genuine positive control for future completion arguments; one cannot replace the inherited SEM lower bound by an unconditional thirteen using the restriction alone.

Frozen data SHA256: `4b105ed58784178136d74902167fbc4b146da1c88e1c09816d47db0dc238f9db`.

Frozen primary verifier SHA256: `165949ea64216bcc273f0204d19efe1a876626dc0fb247abba88fe4fd45c1b86`.

Independent verifier SHA256: `1c1555c19dff2e60139b338c4c5ba2afe0297ddc510b030e31273386736f612d`.

The independent replay passed in 0.141 seconds. Formal verification remains pending. No solver was used; no full-tensor decomposition or global rank change is claimed.
