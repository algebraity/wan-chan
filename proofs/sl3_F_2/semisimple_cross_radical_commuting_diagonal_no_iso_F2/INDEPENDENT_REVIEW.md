# Separate mathematical and finite review of the local commuting-diagonal lemma

PASS. The final portable separate audit ran in 6.316716 seconds. It imports
neither the primary verifier nor any subject helper, negative program or
exploratory output. All frozen subject bytes were authenticated before and
after the run. No producer, compiler or solver ran.

The full mathematical argument is reviewed separately in
`INDEPENDENT_MATHEMATICAL_REVIEW.md`, SHA256
`2ac2f945542210b41f41ebd0f95a1e971663decf32f9c34e8fc77fe6e168a0e5`.
The direct-sum/center idea is the author's; this review checks that argument
and does not claim independent discovery. The local linear-map lemma is
valid in its displayed characteristic-two setup. The conditional
same-original-H application uses squaring equals evaluation over `F2` and
must retain all of its explicit hypotheses.

## Independent finite construction

The audit uses literal nine-entry matrix tuples and independently encodes
the actual trace-zero coordinates. It reconstructs all 65,536 vector-valued
commutators, distinguishes them from the tensor's covector outputs using
the actual trace Gram matrix, and verifies Gram rank eight. It checks the
canonical direct sum, the action of `ad_x`, Lie closure, the exact central
line and all sixteen `Mat2` block identifications.

For map constraints it uses descending physical source and target bases
and evaluates the diagonal commutator at **all sixteen source points**,
giving a 128-row system. Row elimination and free-variable kernels are
different from the primary's tagged column elimination on ten bilinear
coefficient evaluations. Physical maps are compared after basis changes,
not by raw kernel-word order. The unrestricted 32-variable system has
rank 27 and a five-dimensional kernel: all 32 maps send `x` into `span{x}`.
These maps are not all zero.

Independently reconstructed literal coefficient rows also match every
primary 80-row system. All seven positive universal row certificates and
all eighty-four positive target row certificates are checked by direct
XOR. Every one of the twenty-one noncommuting semisimple target spaces has
zero kernel in the actual binary calibration. That stronger zero-kernel
observation is derived for these specific targets; it is not substituted
for the general proof that a map into any target omitting `x` kills `x`.

A different ordering of all 168 `GL3(F2)` elements gives independent
normalizations. Both those maps and the published maps satisfy the full
physical tensor identities. The audit checks all twenty-eight centers,
14,336 tensor transport coefficients, 57,344 dual pairings, all 588 ordered
noncommuting semisimple pairs and 3,072 whole-mode symmetry coefficients.
Each published input map is also matched to an actual conjugation; each
inverse and target centralizer is checked in full coordinates.

## Independent-draft correction and portability

The initial unaccepted audit encoded diagonal coordinate seven as
`E00+E22` instead of the actual `E11+E22` (matrix word 272). Its literal
`Mat2` block comparison rejected the mismatch before any receipt or
subject write. That draft and failure are preserved separately, with
SHA256 values
`4034e2f8d275c22019edb4ff3f14f00be12f935d671613bff9f4c86a13a0cf32`
and `9fdb0f3f15245bc02a8939fdd3800e27f313671fa8cccd455edd84dfd7f383a5`.
The corrected arithmetic first passed a 6.255089-second preflight whose
receipt is `b181c6fef8100010c62f52d02b8c9a994cd847a62d3422efab1e2fb571a89563`.

At the parent's request, the final portable source removes mandatory
runtime reads of those `.work` provenance files. It records their hashes
as historical provenance rather than mathematical premises, and reruns
the complete corrected finite construction. The final accepted arithmetic
has no dependency on that historical evidence directory. The rejected
draft and corrected preflight are not accepted theorem dependencies.

## Exact scope and frozen anchors

This gate calibrates the local no-injective-commuting-diagonal-map lemma.
The same-ten-column tensor application remains conditional on the full
original-factor hypotheses in the written proof. This review does not
derive an H10 exclusion, a whole mu-one result, actual Lean, production
admission, a global rank change or an extension-field tensor-rank bound.
The global ordinary binary interval remains eighteen to nineteen.

- Primary source: `041fe029e50971505883e58d520671b53231a051fee09df053d866882d707a4d`.
- Primary data: `badc15e00dc0213abbf3895e1201525bed560c730ab3889e51c1580926ed59d4`.
- Primary receipt: `b25085ee9989d679b58ed2735110f3ec8d67ac14c5835ef048bb38f2b7ef1dd8`.
- Mathematical specification: `5e303b044a614997766372a6c8eacad41d3d14cdeda1505439cbacc04c721673`.
- Final separate source: `c289e734b66be249e718c14ba715c35d6db38f09ed58b45a31120b814e41a944`.
- Final separate receipt: `independent_audit.json` (full stdout equals the receipt).

The primary ordinary-replay record was separately read at
`results/sl3_F_2/semisimple_cross_radical_commuting_diagonal_no_iso_F2/ordinary_replay.json`;
it reports the complete semantic receipt match, primary 1.345106 seconds
and ordinary 1.337497 seconds. That historical record is not a runtime
premise of the independent reconstruction.
