# Representative27: 48 linear negatives, six paired-point caps, ten retained minor leaves

This supplement gives a complete classification of the64 near orientations for representative27 in the reviewed FLAG near-five, middle-weight-ten cover. It replaces the old generic capacity reasoning with48 coefficientwise linear separators and six elementary paired-point contradictions. The remaining ten choices use the separately frozen original minor chains. This supplement alone is not a whole-representative exclusion or a new global rank bound.

The canonical FLAG point is `x=1`, with radical basis `W=[1,2,32,64]`. Both opposite families have point weight five, on the same outside five-slot set `I`. Every outside opposite factor evaluates to one at `x`, and every inside opposite factor annihilates `x`. The selected outside factors vanish on `W`. No normalization or restriction of their full extensions is added here.

The six selected near inputs, in the frozen local `W` order, are `[8,10,11,12,14,15]`. At each such point the near-tight theorem supplies a zero radical-restriction side. Choosing that side at all six inputs gives all64 ordered orientations. The full physical covector domains intersect the original tight and chosen near annihilators. All domain elements, including zero and repeated factors, remain allowed. No FLAG-six line choices are imposed by this supplement.

For each orientation, relax each ordinary slot product to an arbitrary matrix in its two full covector domains. The selected restriction has196 coefficients. In48 cases a stored196-bit functional evaluates to one on the actual target and zero on every full slot-matrix generator. The verifier checks those pairings directly. These48 cases include44 formerly classified by capacity and all four previously stored linear-separator orientations.

The linear relaxation survives on16 choices. Six of them, with orientation indices `12,14,17,46,49,51`, have a direct full-domain inside point capacity of two in one opposite mode, at quotient input five or seven. These are physical pairs `{66,67}` or `{98,99}`. Each pair is `y,y+x` and has actual contraction ranks four and six, in either order.

Let `j` be that mode's inside point weight at `y`; it is the same at `y+x`, because every inside factor annihilates `x`. Let `k` of the five outside factors evaluate to one at `y`. Their evaluations at `y+x` are complementary, because every outside factor evaluates to one at `x`. Consequently the two full point weights are

`j+k` and `j+5-k`,

with sum `2j+5`. The actual rank floors require that sum to be at least ten. The full-domain capacity `j<=2` gives a sum at most nine, a contradiction. Thus an inside lower bound of three suffices. This argument uses no common outside line, eight-way line split, inside-live-eleven theorem, or neighbor-inside-six theorem. It follows directly from the original five-slot support and actual paired contraction ranks.

For the last ten orientations the data records `RETAINED_OLD_MINOR`; their original full-affine preimages and Boolean minor-XOR certificates remain in [the original two-representative packet](../flag_middle_ten_minor_obstruction18/README.md). This supplement neither changes nor rechecks those ten minor chains. Its exact disjoint union is48 linear negatives, six paired-point negatives and ten retained leaves. Combining it with those independently reviewed original leaves closes representative27; no solver proof is required.

The verifier reconstructs all64 domain pairs and their full coefficient generators, every separator, the six direct point capacities and both actual physical contraction matrices, and all84 scalar pairs `j=0..13`, `k=0..5`. It pins the original source and static data plus the physical tensor helper. It preserves all original full-factor lifts and uses no Gaussian negative as an unchecked premise.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_middle_ten_rep27_mode_reduction18/verify.py`.

Data SHA256: `976cf8a4bd6577ff01cf657a495720694d1d6a5ac3f9442c55db365e18815778`.
Verifier SHA256: `90dd98e26f312e1f9e7bae86fd7455c96c0e4cf42aacf207de429dbac68bb951`.

Primary ordinary replay and the independent review pass. The independent audit reconstructs all64 full orientations,48 duals, six paired-point capacities and the exact ten retained minor choices. Lean composition is tracked separately. The certified global interval remains18–19.
