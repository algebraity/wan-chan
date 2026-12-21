# A tight plane65 direction forces weights at least ten at the other two points

For any ordinary decomposition of the actual trace tensor with at most
eighteen terms, and for each plane65 centralizer R, the following hold:

1. No mode has weight seven at any nonzero point of R.
2. If a mode has weight six at x∈R, its weights at the other two points
   are at least **ten**, and its live count on R is at least thirteen.

These are necessary conditions, not a global rank19 theorem. They allow
zero and repeated factors. The premises are the newly written universal
plane65 live-twelve theorem, common-centralizer tight uniqueness, actual
rank-six slice geometry, the tight/near radical lemmas, the certified
plane65 pencil rank nine (through live-twelve), and the generic matrix
radical-defect lemma. All new proof composition remains pending Lean.

## Excluding weight seven

At a weight-seven rank-six slice, near-tightness selects one opposite
family which annihilates the common radical R on all seven active
slots. That family is live at most18−7=11 times, contradicting the
universal live-twelve lower bound. Thus a regular point weight is six
or at least eight.

## A weight-six direction

Suppose A has weight six at x. Let G be its six active slots. Tightness
makes B,C vanish on R on G. Their live counts are at most12, and hence
equal12 by the universal lower bound. Cross-mode common-centralizer
tight exclusion forbids weight six in B,C at every point of R; the
preceding paragraph forbids seven. All their point weights are therefore
at least eight. Their sums are twice12=24, forcing the exact profiles
8,8,8 in both modes. Each of the three nonzero binary covectors on R
consequently occurs exactly four times in each family. Their zero
restriction sets are precisely G.

Let H be the remaining A-live slots, and m=|H|. Since A-live≥12, m≥6.
All A restrictions in H are the same nonzero covector annihilating x.
Every B and C restriction in H is nonzero, because H is outside G.
Neither H restriction matrix can have rank one: over F2 that would make
all m≥6 columns equal, while that covector occurs only four times in
the entire family. Both restriction matrices therefore have rank two.

Put N=Σ_{t∈H} b_t c_t^T. As in the preceding matrix-defect package, N
annihilates R on both sides because it is the actual y slice minus
its G contribution. The generic rank-defect lemma gives

`rank(N) ≤ m − 2 − 2 = m − 4`.

Choose either other nonzero point y∈R. Let p be the number of G slots
also active at y. Since all H restrictions have value one at y,
w_A(y)=p+m. The actual y slice is the sum of p G rank-one matrices and
N, so

`6 = rank(M_y) ≤ p + rank(N) ≤ p + m − 4 = w_A(y) − 4`.

Thus w_A(y)≥10. The same argument applies to x+y. The binary plane
identity then gives A-live≥(6+10+10)/2=13.

## Proposed clauses and scope

For each ordered distinct point pair x,y of each of the eight planes,
in each of three modes, the positive clause is

`(weight at x ≥7) OR (weight at y ≥10)`.

There are144 such clauses. The live-thirteen conditional consequence
also gives72 clauses `(weight at x ≥7) OR (live_R ≥13)`.
The no-weight-seven condition is the implication
`weight≥7 → weight≥8`; it uses a negative threshold-seven literal and
must be composed with the precise proved counter semantics, not treated
as an unconditional weight-eight floor.

In particular this proof **does not exclude weight six itself**.
It restricts its companion weights and the other mode profiles. The
numeric eleven/twelve/pencil premises and binary rank-one/count facts
are specific to F2, so this is not an extension-field claim.

`verify.py` checks the actual planes, the exact8,8,8 covector-count
identity, the rank-one-versus-multiplicity obstruction, and all actual
512 coefficients and proposed conditions on the known19 controls.
The latter are larger-length controls only. Matching Lean proof and
packet admission are pending, and the certified global interval remains
18–19.
