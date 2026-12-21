# Independent review of the intrinsic code19 obstruction

The proof passes mathematical review and independent exact replay. It excludes
the classified selected code with nineteen weight-six words in an actual
eighteen-term decomposition whose selected weights are at least seven on all
rank-four inputs. It covers every physical GL8 orientation. It excludes neither
the second selected code nor all rank-eighteen decompositions.

[independent_audit.py](independent_audit.py) imports no analytic verifier and
uses explicit512-entry tensor arrays, with independently implemented F2 rank
and span operations. It checks the frozen data SHA256
`48b5ec8a8d2b1c084dd1a94f503d73bd0be67a60f747baec9aaca359b7539512`.
The replay passes in0.056 seconds and writes [independent_audit.json](independent_audit.json).

The coordinate transport is correct. If physical selected covectors satisfy
`a_t=M^T q_t`, applying `N=M^-1` to every input gives selected covectors exactly
q_t. All three tensor modes must undergo that same pullback, and all three
factor families undergo the same term permutation. Alternation and symmetry
survive the pullback. For a nonzero canonical input y, its contraction is
congruent to the actual contraction at Ny; matrix rank and nonzeroness are
preserved. The high-rank-four selected premise makes every canonical
weight-six input an actual rank-six contraction.

All nineteen weight-six inputs and every slot's activation set are rebuilt.
Each activation set spans dimension six, its annihilator has exactly four
elements, and the common nonzero parity form p=62 lies in it. The recorded
second generator v_t gives precisely the domain `{0,p,v_t,p+v_t}` for each
opposite factor. Tightness at an active weight-six input makes all six B
columns and all six C columns independent. Since every slot is active at
some such input, no opposite slot factor can be zero.

The additional claim that each slot's opposite pair is distinct is valid.
Fix a tight activation containing slot t. If b_t=c_t, column rank six of B
gives a vector z with B^T z equal to the t-th coordinate vector. Then
`z^T B C^T z=c_t(z)=b_t(z)=1`, contradicting the alternating contraction.
Over F2, distinct nonzero vectors in a two-dimensional domain are independent.
Thus all six ordered domain bases are covered; neither a hidden nonzero
premise nor original decomposition minimality is needed.

The diagonal argument on ker(p) is exact: for all six ordered bases and all
128 kernel inputs, the audit checks
`b_t(z)c_t(z)=delta_t v_t(z)` with the stated delta convention. It independently
reconstructs the56 source rows and replays all17 explicit row-combination
certificates. These certificates force every delta_i to equal delta_0, so
only the all-zero and all-one patterns remain. Their source rows also vanish
on both patterns. No completeness assertion about a Gaussian elimination
program is required. The all-zero case has every contraction equal to a sum
of two rank-one matrices, contradicting the nonzero contraction rank floor.

For the all-one case, the eighteen switch bits parameterize every remaining
ordered domain basis. The audit directly reconstructs the affine tensor
family and all1088 necessary symmetry/diagonal equations. Seventeen static
row combinations force each epsilon_i XOR epsilon_0 to the listed value,
leaving exactly49365 and212778. Both satisfy every necessary equation and
agree on all512 tensor entries. The diagonal basis equations, together with
symmetry, imply repeated-input vanishing for arbitrary vectors; the audit
also directly checks all2048 first-two-repeated input evaluations.

The unique remaining tensor's contraction at the nonzero canonical input31
has rows `[0,0,0,0,0,192,160,96]`. Every row belongs to the span of96 and160,
which are independent, so its rank is exactly two. The corresponding physical
input N31 is nonzero, and congruence preserves rank. This contradicts the
actual rank-four-or-six contraction floor for every possible orientation.

The complete two-code cover and actual contraction floor remain inherited
premises. Their earlier independent checks apply; this proof does not use the
published918-code catalogue. The obstruction itself is intrinsic finite
linear algebra and contains no CDCL proof or orientation enumeration.
Agent3's semantic formal composition and Agent1's admission remain pending.
The global tensor interval remains eighteen to nineteen.
