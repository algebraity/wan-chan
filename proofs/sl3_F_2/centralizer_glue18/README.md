# A constructive18-term ansatz extending the13-term flag centralizer

This is a restricted upper-bound search. Negative outcomes do not give a global tensor-rank lower bound. Every positive model must be checked on all512 coefficients and converted from the symmetric trace tensor to the bracket output convention.

Let x=1=E12 and W=ker τ(x,-,-), with raw basis[1,2,32,64]. The known13-term centralizer witness in `results/claude_rank17_20261010/constraints/flag_centralizer_rank13_witness.json` represents τ restricted to W in concise4×7×7 coordinates. Its second and third coordinates use the covector basis

    [128,16,8,4,32,192,2].

The constructor independently reconstructs that basis from the actual contraction row spaces, checks all196 concise coefficients, then embeds both opposite factor families and checks all256 full W×V×V coefficients. Every embedded opposite covector vanishes at x.

For each of the13 known terms, fix the first-factor evaluations on W to the four witness bits, but leave its other four raw coefficients free. This contributes52 unknown bits. Fix both opposite raw factors to their embedded witness values. Add five new terms whose first factors annihilate W; each has four free first coefficients. Set both opposite evaluations at x to1 and leave their other seven coefficients free. These five terms contribute90 unknown bits. The ansatz thus has142 free factor bits.

Every added term vanishes when the first argument lies in W, and the known13 terms already represent τ there. Only the4×8×8=256 remaining first-coordinate equations need unknown constraints. Nevertheless the encoder checks every one of the512 equations and discards an equation only when constant folding proves it already true. It defines ordinary Boolean AND/XOR gates and forces the final parity to the actual target coefficient. Any satisfying assignment, together with the fixed coefficients, therefore gives an actual sum of18 rank-one trace tensors.

The restriction B_t(x)=C_t(x)=1 on the five new terms is a deliberate constructive choice. With the known13 opposite factors all vanishing at x, the remaining contractions at x are carried by the added block. The choice focuses on a five-term near-tight representation of the rank4 alternating contraction. It is not claimed to cover every possible18-term decomposition. No term ordering is imposed across the known and added blocks; sorting those labelled slots would require moving their differing fixed restrictions.

The scratch builder `.work/analytic/centralizer_glue18.py` exposes `build(target=None, extra=5)` and returns the exact CNF and labelled factor expressions. A supplied target supports a deterministic positive-control model constructed from the same ansatz. The parent agent owns solver execution and result reporting. A successful actual-τ model is decoded to all18 raw factor triples, checked coefficientwise, and its third trace factor is multiplied by the Gram matrix to obtain the bracket output vector. Zero terms are removed only after verification.

The binary centralizer witness lifts to characteristic-two extension fields as an upper decomposition. The restricted parameter search here uses Boolean coefficients; negative results are confined to this binary ansatz.

## Which restrictions can usefully be relaxed

For this fixed13-term centralizer algorithm, both sets of pair columns a_W⊗b and a_W⊗c have binary rank13 (checked directly in the28-dimensional concise pair space). If one tries to lift its opposite covectors by adding arbitrary x-coordinate bits, the W×x×V coefficient equations force a linear combination of these13 independent pair columns to vanish. Every lift bit must therefore be zero. The opposite covector lifts used by the ansatz are forced once the restricted13 terms and the five W-annihilating first factors are fixed.

With those13 lifts vanishing at x, both opposite supports at x lie in the five added slots and have weight at least4. If one had weight4, its tight radical condition at x would force the other support disjoint from those four slots, leaving weight at most1, contrary to rank4. Thus both have weight5 and every added B,C evaluation at x is1. Relaxing those fixed bits cannot create a valid model with this same restricted13 algorithm.

Varying the restricted13-term algorithm is therefore the useful extension. The scratch generator `.work/analytic/centralizer_variants18.py` performs standard tensor-preserving flips between terms sharing one factor, exactly rechecks all196 concise coefficients, embeds and checks all256 full restriction coefficients, and builds the corresponding142-bit upper ansatz. Every negative result is still restricted to that specific centralizer algorithm.
