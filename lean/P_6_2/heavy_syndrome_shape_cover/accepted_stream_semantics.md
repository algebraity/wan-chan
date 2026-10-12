# Complete accepted heavy-shape cover

The endpoint `TanukiP62.HeavyShapeCover.CertificateData.acceptedShapes` has type
`TanukiP62.HeavyShapeCover.AcceptedShapes`. It supplies every unmarked heavy-set
size at most five and every marked heavy-set size at most four. The marked-zero
case is the empty stream, with all its acceptance and strictness fields vacuous.

The ten actual streams contain 346,674 immutable records in 1,359 blocks of at
most 256 entries. Their lengths are
`1,31,465,4495,31465,169911,31,930,13485,125860`, matching respectively
`choose(31,k)` and `choose(31,k)*k`. Every imported numerical theorem checks the
unchanged full heavy record predicate, exact block size, or actual strict key
boundary. The original balanced dispatcher source and total record getter are
preserved byte-for-byte.

`StreamChecks` extracts each complete record predicate and each adjacent key
inequality from the accepted Boolean block. The ten `FrameXXStreamAccepted`
modules bind every literal dispatch branch to those numerical facts, including
the final partial block. They form `FiniteCertificateBlocks.CheckedStream` and
then `AcceptedFrame`. This proves record acceptance and strict total order over
the original finite index set; it does not rely on a native enumeration count.

The `heavy_record_get_eq` theorem in `GetterBinding.lean` proves the original
`getHeavyRecord` equals
the generic stream getter, using the standard array get-element/get-default
identity. `AcceptedShapes` substitutes this equality and assembles the actual
ten finite frames plus the empty marked-zero frame. The existing
`HeavyShapeCover.frame_exhaustive` theorem then gives exhaustive coverage of all
actual heavy sets and distinguished marks by equal finite cardinality and
injectivity. `actual_shape_cover` and `canonical_model_exists` consume this
concrete structure directly.

The assembly theorems use only standard Lean axioms: `propext` and `Quot.sound`.
The numerical leaves are kernel-evaluated Boolean checks. Acceptance of this
heavy cover alone does not release the full polynomial tensor rank: the raw
singleton covers, actual transports and representative code meanings, complete
failed-tree checks, true weight bindings, final composition and independent
import authentication are separate obligations.
