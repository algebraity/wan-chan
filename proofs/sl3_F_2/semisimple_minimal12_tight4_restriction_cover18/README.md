# A six-core cover for a tight SEM point in a minimal twelve-live restriction

Let an ordinary decomposition of the actual trace tensor of `sl3(F2)` have
at most eighteen summands. Fix a rank-four semisimple input `x`, let
`W=ker M_x`, and suppose a selected factor family `B` has exactly twelve
slots live on `W` and point weight `B(x)=4`. Let `J` be its twelve live
slots, `K` its four point-active slots, and `R=J\K` its eight remaining
slots. Pad the complementary set `I` to six slots if necessary.

After an actual simultaneous tensor automorphism, an optional exchange of
`A,C`, and whole-summand permutations within `K,R`, the restrictions

`(B_t|W,A_t,C_t), t in J`

are one of the **six explicit local cores** in `data.json`. All six are
genuine ordinary twelve-term algorithms for the actual one-mode
restriction. This is a necessary finite cover of full eighteen-term
completions in this branch. It does not exclude the six cores or classify
all local rank-twelve algorithms outside this branch.

Every `B_t`, `t in J`, retains all four free coordinates annihilating `W`:
there are **48 unrestricted selected-factor extension bits**. The six
outside terms retain all full factors, subject only to their actual
restriction `B_i|W=0` and any separately derived necessary conditions.
No original nonzero/distinct-column assumption, minimum-six code premise,
no-FLAG-five theorem, or new global rank bound is used. The ordinary
centralizer rank twelve is sharp; these local controls preserve it.

## The eight remainders have full ranks six

The twelve live terms minimally express the actual restriction, since its
ordinary rank is at least twelve. Pair-product independence gives
`A_J(x)=C_J(x)=0`. The tight four-term slice at `x` puts both full
`A_K,C_K` bases in `Ann(W)`. The actual `W/span(x)` tensor is the nonzero
three-dimensional alternating tensor. Thus the three quotient evaluation
rows of each `A_R,B_R,C_R` have rank three.

Use the canonical actual input `x=64`,

- `W=[1,4,64,128]`, quotient complement `U=[1,4,128]`;
- `Z=im(ad_x)=[2,8,16,32]`, so `V=W direct_sum Z`.

The actual mixed slices `tau(W,Z,W)` vanish. Consequently the four
`Z`-evaluation rows of `A_R` lie in the kernel of the eight-column map
`[B_t|U tensor C_t|U]`. Its kernel meets the three-dimensional
`U`-evaluation row space of `A_R` only in zero: a nonzero row in the
intersection would give a zero contraction of the concise alternating
three-tensor. Since the `x` row is zero,

`rank(full A_R)=3+rank(A_R evaluated on Z)`.

The same identity holds for `C_R`. The separately reviewed
[tight-four remainder bound](../semisimple_minimal12_tight4_remainder_ranks18/README.md)
therefore bounds both `Z` row ranks by three.

Let `P_t=A_t|Z tensor C_t|Z` for the four slots in `K`. Their full factors
are the two dual bases of an actual tight decomposition of `M_x`.
The frozen [complete frame cover](../rank4_tight_frames18/README.md)
contains 59 representatives, with all 840 unordered bases covered by
actual stabilizers of `x`, opposite-mode exchange and term permutations.
These stabilizers preserve both `W` and `Z`. They need not preserve the
chosen quotient complement `U`; adding an `x` component changes the four
selected coefficients uniformly and is included in the free coefficients
below.

For each of the three fixed quotient inputs, the four selected `K`
evaluations are arbitrary binary bits. There are exactly `59*16^3 =
241664` residual pencils

`N_u = tau(u,-,-)|ZxZ + sum_(t in K) B_t(u) P_t`.

Each is supplied with either a nonzero four-by-four minor of its stacked
row or column matrices, or it is listed among the 39 pencils whose two
stacked ranks are at most three. **Every one of those 39 has both ranks
exactly three.** Since `N_u` is supplied by `R`, this forces both `Z`
row ranks to equal three. Thus `rank(full A_R)=rank(full C_R)=6`.
This step is independent of the subsequent projected P5 classification.

## Complete 4284 projected patterns

For eight `R` slots write `q=B|U`, `a=A|U`, `c=C|U`. Every `q` is nonzero.
The global radical-pair inequality gives both opposite families at least
thirteen slots live on `W`. The four `K` factors vanish on `W` and at most
six outside slots are available, so at most one of the eight `a` values,
and at most one of the `c` values, can be zero.

Formal alternation gives the six quadratic coefficient rows of `q*a`
in the two-dimensional kernel of full `C_R`. The pair span contains the
three-dimensional alternating slice space, so the reviewed P5 theorem
forces it to be one of the seven spaces with nonzero rank-one points

`q tensor (q+m), q !=0,m`.

Apply this separately to `q*a` and `q*c`, with `m_A,m_C` any nonzero
three-bit covectors. Thus a nonzero `a` equals `q+m_A`, and a nonzero `c`
equals `q+m_C`; projected zero factors remain allowed.

The actual cube equation is the alternating volume tensor. If
`m_A=m_C`, the six nonzero cubic generators are independent and their sum
is the target. An eight-slot list therefore has either all six generators
once and one twice more (six lists), or all six once and two zero-product
slots. In the latter case the zero slots must have respectively `a=0`
and `c=0`, with their other factors nonzero (36 lists). This gives 42
lists for each of seven equal pairs.

If `m_A!=m_C`, there are five independent nonzero cubic generators, again
summing to the target. Seven nonzero slots consist of each generator once
and one twice more. The last slot has zero product: six possibilities
with only `a=0`, six with only `c=0`, and seven with both zero. This gives
`5*19=95` lists for each of 42 unequal pairs. The total is
`7*42+42*95=4284`, up to whole-term sorting. Independence, target sums,
zero-factor bounds and every generated cube are checked directly.

## Full lift coverage, actual equations and six-core reduction

For each projected list the pair maps `[q tensor c]` and `[q tensor a]`
have rank five. Their three-vector kernels parametrize **all** opposite
`Z` evaluation rows, since the mixed `W,Z,W` target is zero. Both full
remainder ranks six require each four-by-three lift matrix to be
injective. The resulting residual offblock pencil is

`N_u = L_A H_u L_C^T`,

where the three explicit three-by-three matrices `H_u` are computed from
the two pair kernels and the selected `q` evaluations.

Among the 39 frame pencils, eleven have the seven exact contraction ranks
of any projected pattern. There are 66 frame/pattern pairs. Forty-eight
have a selected-family pencil deficit within `W`, which no outside term
can repair. For each of the remaining eighteen pairs the exact
simultaneous matrix equivalence has precisely one solution. Its full
opposite factors are reconstructed and all 256 actual coefficients
`tau(W,V,V)` are checked.

The equivalence computation is exhaustive: the stacked image and coimage
spaces of `N` both have dimension three, so choose any bases for them.
The two lift matrices then differ from these bases by invertible
three-by-three matrices. In all eighteen cases the seventh contraction
`H_7,N_7` is invertible. Enumerate all 168 possible first invertible
matrices `S`; the second matrix is uniquely determined by
`T^T=(S H_7)^(-1) N_7`. The other three slice equations decide validity.
No lift coordinate is normalized away.

Twelve reconstructed local algorithms have an opposite-family pencil
with fewer than `floor-6` inside live terms, excluding every full
at-most-eighteen completion of those algorithms. The six remaining
controls pass that necessary capacity check and are the asserted cover.
Their additional global factor lifts and equations are open.

## Replay and status

`verify.py` reconstructs the complete finite cover, validates every stored
four-by-four minor, repeats the small exact equivalences and all genuine
local target coefficients, and checks the specific twelve repair
exclusions. The data pins every frozen dependency. The verifier uses no
SAT/CDCL, no external classification and no solver outcome.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_tight4_restriction_cover18/verify.py`.

Independent review and parent replay pass; see [INDEPENDENT_REVIEW.md](INDEPENDENT_REVIEW.md). Formalization remains pending. The certified global
interval remains eighteen to nineteen.
