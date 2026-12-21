# Independent opposite factors in a tight alternating slice

## Statement

Let M be an alternating bilinear form over F2: `y^T M y=0` for every y.
Suppose

    M = Σ_{t=1}^d b_t c_t^T,    rank M=d.

Then b_t and c_t are linearly independent for each t. In particular, both
are nonzero and they are unequal.

For the actual sl3(F2) trace tensor τ, every contraction `M_x=τ(x,-,-)` is
alternating. If x is tight for a first-factor family A, the opposite factors
at every active slot satisfy the statement. Combining this with the permitted
spaces L_t from [tight radical orientation](../tight_radical_orientation/README.md)
gives the necessary condition `dim L_t≥2` for every slot active at any tight x.
A slot with no such active x has no radical constraints and L_t=F2^8, so
`dim L_t≥2` holds for every slot of any decomposition.

Consequently a *single* slot with dimension zero or one excludes a supplied
first-factor family. This deduction does not require the separate rank≥17
theorem, an assumption that rank18 is exact, or a minimal decomposition.

## Complete proof

Let B and C be the matrices with columns b_t and c_t. Since `M=BC^T` and
rank M=d, both B and C have column rank d. In particular, each b_t,c_t is
nonzero. Moreover B^T is surjective onto F2^d.

Fix t. Surjectivity gives a vector y satisfying `B^T y=e_t`, where e_t is
the t-th coordinate vector. If b_t=c_t, then

    y^T M y
      = (B^T y)^T (C^T y)
      = e_t^T (C^T y)
      = c_t^T y
      = b_t^T y
      = 1.

This contradicts alternation. Thus the two factors are nonzero and unequal.
Over F2 these conditions imply linear independence: the only possible
nontrivial dependence has coefficient pair (1,0), (0,1), or (1,1), which
would respectively force b_t=0, c_t=0, or b_t=c_t.

For the trace tensor, `τ(x,y,y)=tr([x,y]y)=0`. Expanding the commutator,
the two terms are `tr(x y^2)` and `tr(y x y)`. Cyclicity of trace makes
them equal, and their sum vanishes in characteristic two. Equivalently,
every finite contraction matrix is symmetric with zero diagonal. The
checker independently constructs τ from the actual 3×3 matrices and checks
these finite facts. Tightness says its rank equals its number of active
summands, so the proved alternating matrix statement applies.

The previously established radical condition places both opposite factors
in L_t. Two independent vectors in L_t imply its dimension is at least two.
If the slot was active at no tight x, the spanning set defining R_t is empty
and L_t has dimension eight; this covers the remaining slots.

## Finite certificates and controls

[verify.py](verify.py) uses the independent matrix-derived tensor and the
orientation checker. It chooses one bad slot in each current supplied
18-factor family, gives a tight active direction, and records seven or eight
independent radical vectors linked to tight active directions. These vectors
force its permitted space to dimension at most one. The checker verifies
every linked radical, active-slot condition, weight, and contraction rank.

Run:

    python3 proofs/sl3_F_2/alternating_tight_pairs/verify.py

The checker also tests the original D19 and five independently verified
replacement witnesses in all three trace modes. In every slot active at a
tight direction, the two actual opposite factors have binary rank two.
Their permitted spaces therefore have dimension at least two. Passing is
not a sufficient criterion for tensor decomposition.

## Formalization requested

Prove the generic full-rank alternating matrix statement using column rank
and the surjectivity of B^T, specialize to the active terms of `Decomp`, and
combine with `Decomp.tight_slice` plus the finite radical-basis certificates.
The matching target is `lean/sl3_F_2/alternating_tight_pairs/`, with a semantic
Markdown audit. The finite certificate and sampler threshold remain research
evidence until this formalization is checked; no new global lower bound or
CDCL clause admission is claimed here.
