`Sl3Rank.Sl3.FlagEight.flag_impossible` in [Main.lean](Main.lean) proves the
full ordinary FLAG profile `(5,8,5)` impossible for every actual binary tau
decomposition with at most eighteen terms and every input in `flagsL`.
Zero and repeated factors and all full-factor extensions are permitted.

The public theorem has exactly the three standard axioms and the inherited
certified FLAG restriction rank-thirteen premise. It adds no native premise.
The generic plane and compression theorems have only the three standard
axioms. No caller supplies a catalogue, coordinate normalization, active
plane, remaining rank, pair-space containment or point-floor hypothesis.

The inherited near-five profile gives the actual common five-slot block I,
the eight middle-active slots K and the five remaining middle-live slots R.
The compiled line-block exclusion and active defect show both opposite
active radical restriction ranks are two. `ChoosePlanes` constructs binary
planes containing their three-coordinate restrictions; it does not assume
they are the same plane.

The new compression preserves all full-factor lifts. `FourCompression` and
`FourSums` expand every active product in the four basis products of the two
chosen planes. `FourAugmented` aggregates its middle coefficients and retains
every one of the five R products. This produces a nine-column AC family
containing the actual Alt3 slice space and satisfying the actual zero U-cube.
If the R middle restrictions had rank three, the augmented middle columns
would retain that rank, so the zero-cube kernel inequality would give AC span
dimension at most six. The augmented AC family also contains the complete
four-dimensional tensor product of the two planes. The frozen generic
`rankone_sup_impossible` excludes this: different planes require span at
least seven, while equal planes force the six-dimensional
Alt3+(P tensor P), whose nonzero rank-one matrices all have both factors in P
and cannot generate six dimensions. Thus R's middle span has dimension at
most two. Aggregate middle coefficients may vanish; they are retained and
are never assumed nonzero.

The already frozen conditional image lemma now applies internally. Evaluating
the actual BA Alt3 pair space at any annihilator of the R middle factors
leaves only the first opposite active plane. Every such annihilator therefore
specifies that plane. Two independent annihilators would specify different
planes, so the R middle span equals the chosen plane and has dimension two.
This is `remaining_plane`.

`PairCounts` binds that plane to the actual paired physical inputs y and x+y.
All middle terms outside K vanish on both; each of the eight K terms is
active on exactly one. Their two middle point weights sum to eight. The
actual matrix floors force both weights four, and the only possible paired
inputs are the FLAG pairs `[2,3]` or `[32,33]`. No independent projected-factor
coordinate change is made.

On the first opposite family, every K term vanishes at both paired inputs.
The common I covector takes complementary values there. `SmallOpposite`
chooses the input where all I contributions vanish; only the five R slots
remain, so that opposite point weight is at most five. The actual FLAG
weight-four theorem proved in the R9 package forces both other point weights
at least six, a contradiction. `Canonical` instantiates this with the same
D throughout. `Main` uses actual conjugations for all twenty-one FLAG inputs
and the near-five length equality for r≤18.

[verification.json](verification.json) pins all eighteen Lean sources. The
seven initial geometry sources retain their separate frozen
[geometry_verification.json](geometry_verification.json). The
[fresh-source reproducer](../../../code/sl3_F_2/verify_flag_eight_obstruction18_lean.py)
checks all eighteen hashes, recompiles the eleven later sources in an isolated
package overlay, and checks an explicit actual at-most-eighteen alias and the
standard-axiom generic compression alias.

This is a local full-completion obstruction, not an increase of the sharp
intrinsic FLAG restriction rank thirteen. It supplies a dependency of the
pending no-FLAG-five composition. No production formula or solver process is
changed here; the certified global rank interval remains18–19.
