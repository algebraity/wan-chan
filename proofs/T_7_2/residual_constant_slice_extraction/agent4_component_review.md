# Independent review of the complete constant-slice reduction

The four concrete Lean sources prove the stated global equivalence for
ordinary multiplication in \(\mathbb F_2[x]/(x^7)\): a formula of length
at most seventeen exists if and only if one of the sixty-four actual
six-input, six-output tensors has a formula of length at most fourteen.
The [original global compiler receipt](../../../lean/T_7_2/residual_constant_slice_extraction/global_verification.json)
has been physically authenticated. This component review does not claim
an additional fresh Root release gate, a witness, or an excluded case.

The tensor is the genuine truncated tensor with independent input
families. Its residual has six input coordinates and **seven** output
coordinates, with degree six retained. The deformed tensor has exactly
\([i+j=k+1]+z_k[i=0][j=0]\), for natural degrees and
\(i,j,k\in\{0,\ldots,5\}\). The constant output vector has mask
\(1+2z\), and the projection reads
\(v_{k+1}+z_kv_0\). The kernel consists precisely of zero and that
constant output vector. All 64 parameters are exhausted once.

The central step is a whole-array replacement. If an output contraction
of a formula is a nonzero rank-one product \(P\), choose an original
output \(c_j\) with functional value one. Replace that summand's input
pair by the actual factors of \(P\), and change every other output to
\(c_s+\lambda(c_s)c_j\). The coefficient contraction identity proves
the complete original tensor equals \(Pc_j\) plus the adjusted retained
summands. It does not require the selected original input pair to
equal the factors of \(P\). Every retained output has functional value
zero. If an original output equals \(c_j\), its adjusted term vanishes
regardless of its input pair.

[Extraction.lean](../../../lean/T_7_2/residual_constant_slice_extraction/Extraction.lean)
proves this identity for arbitrary finite summand indices and every
coefficient. [Residual.lean](../../../lean/T_7_2/residual_constant_slice_extraction/Residual.lean)
uses the actual constant contraction \(a_0b_0\), enumerates all retained
indices as a standard `Fin` type of length \(r-1\), and proves the
converse lift by appending \((1,1,c)\). Both bound definitions quantify
over all natural witness lengths, including zero; zero or repeated
terms remain allowed. The nonzero constant coefficient supplies a
selected index, so an empty exact residual formula is not silently
accepted. The universal theorem is
`ordinary_residual_iff_deformed (n : Nat)`, with residual bound `n+1`
and deformed bound `n`.

[Data.lean](../../../lean/T_7_2/residual_constant_slice_extraction/Data.lean)
contains the actual 64 words, 384 projection rows and 2,304 packed
matrix rows. Its coefficient and enumeration identities use
`decide +kernel`. The independent native checker parses those literal
constructors and compares them to the frozen public certificate and
the closed natural-degree formula. It also checks all 262,144 case
input pairs, every projection word, each two-point kernel, and the
explicit converse lifts. These checks bind actual numeric data; they
do not prove the universal replacement or arbitrary-length equivalence.

[Global.lean](../../../lean/T_7_2/residual_constant_slice_extraction/Global.lean)
uses the accepted bilateral socle normalization in the forward
direction, after padding an arbitrary shorter full formula to seventeen.
The converse extends both six-coordinate input families by zero at
degree six and appends the actual distinct socle terms
\((64,1,64)\) and \((1,64,64)\). The full tensor split is checked on
all 343 coefficients. `ordinary_seventeen_iff_sixty_four_fourteen`
therefore has a complete ordinary existence equivalence, rather than
a condition on a confined decomposition. `case_witness_lifts` adds
three terms to any case formula. `case_witness_quotient` additionally
proves multiplication of arbitrary elements of the actual polynomial
quotient through the accepted power-basis coordinate bridge.

The physical check authenticates the complete recursive 24-source
closure, the original successful command output objects, all exact
reuse copies, 24 unique before-command manifests and 155 imported
source/object tuples. The 95 printed axiom reports use only `propext`,
`Classical.choice` and `Quot.sound`. No historical manifest is rebuilt,
and source-hash equality is never treated as evidence of object-byte
equality. The component binding also pins all four original producer
audits and the analytic and semantic correspondence documents.

Extraction changes the selected input pair and output primaries.
It supplies no assertion that an older assignment's auxiliary flags
remain valid. Universal necessary predicates can be applied to a newly
normalized formula with their coefficient gates and flags recomputed
from that same formula. A packet fixing a particular selected position
would require a separate common-permutation and literal proof. This
release contains no numeric packet or production action. The certified
full tensor interval remains 16–18.

Run the read-only comparison with
`python -B proofs/T_7_2/residual_constant_slice_extraction/verify_component_release.py`.
Its native finite receipt is separately reproducible with
`python -B proofs/T_7_2/residual_constant_slice_extraction/verify_actual_tables.py`.
Neither command starts a compiler, solver or production replay.
