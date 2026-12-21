# Tight SEM-four slices force rank loss in the eight-slot remainder

Let `x` be a rank-four SEM input of actual `sl3(F2)`, and let `W=ker(M_x)`. Suppose a selected family `B` has exactly twelve slots live on `W`, and its point weight at `x` is four. Write

`J={i:B_i|W !=0}`, `K={i:B_i(x)=1}`, `R=J minus K`.

Then `|K|=4`, `|R|=8`, and each full opposite column family on `R` has rank at most six:

`rank(A_R)<=6`, `rank(C_R)<=6`.

Each family has a common annihilating input outside `W`, in addition to `x`. These inputs are existential; no particular actual input, matrix type or orientation is fixed.

The result is a necessary condition, not an exclusion of this selected point-weight-four branch. It does not require an opposite weight-five trigger, the new no-FLAG-five/all-FLAG-live-fourteen theorem, a term-count bound, or a global minimum-six premise. It applies already to any twelve-term algorithm for the SEM one-mode restriction. All original full factor extensions, zeros and repetitions are retained; nonzero statements used below are derived from the selected live set or minimality. No global rank bound or extension-field classification is asserted.

## The eight terms alone carry the alternating quotient

The ordinary rank of the SEM one-mode restriction is at least twelve. Its twelve live terms are therefore minimal. Pair-product independence and contraction at the central input give

`A_i(x)=C_i(x)=0` for every `i in J`.

The four slots `K` give a tight decomposition of the rank-four matrix `M_x`. Their opposite full columns span `Ann(W)`. In particular `A_K|W=C_K|W=0`.

Terms outside `J` have selected factor zero on `W`. Consequently only the eight terms `R` contribute when the selected input and one opposite input are in `W`. Their selected restrictions `q_i=B_i|W` are nonzero and annihilate `x`; their opposite restrictions `alpha_i=A_i|W` and `gamma_i=C_i|W` also annihilate `x`.

The actual three-input restriction to `W` descends to a nonzero alternating three-form on `U=W/span(x)`, which has dimension three. In a basis of `U` it is the binary volume form, with all three flattening ranks equal to three. The finite records verify this for every one of the twenty-eight SEM inputs. Thus both families `alpha_i` and `gamma_i`, `i in R`, span `U*`.

## A formal quadratic argument

Identify a formal input `Z` in the selected and first opposite copies of `U`. Alternation of the actual tensor gives the identity

`sum_(i in R) q_i(Z) alpha_i(Z) C_i = 0`.

This is a vector identity of **formal homogeneous degree-two polynomials**, not merely an identity evaluated on binary points. The other slots contribute zero because their selected restrictions vanish or their first opposite restrictions vanish. Squares such as `Z_1^2` remain independent quadratic monomials; no Boolean reduction is used.

Suppose the full eight-column matrix `C_R` had rank at least seven. Its column-relation space has dimension at most one. Each coefficient vector of the displayed polynomial identity lies in that relation space. If the relation space is zero, every product `q_i alpha_i` is zero. Since every `q_i` is nonzero and the polynomial ring is a domain, every `alpha_i` is zero, contradicting their span of dimension three.

Otherwise write the relation space as `span(lambda)`. Coefficientwise there is one formal quadratic `h` such that

`q_i alpha_i = lambda_i h` for every `i in R`.

If `h=0`, the same contradiction follows. If `h!=0`, choose a slot with `lambda_i=1` and write `h=L M` for its two nonzero linear factors. Every slot with `lambda_i=0` has `alpha_i=0`. Every other slot has `q_i alpha_i=L M` and hence `alpha_i` is one of `L,M` over `F2`. Therefore all `alpha_i` span a space of dimension at most two, again a contradiction.

The last factor assertion can be proved without any outside classification: a nonzero linear polynomial is prime, since after a linear coordinate change its quotient ring is a polynomial ring in two variables. Thus it divides one of the two linear factors on the other side. Equal degrees and the only nonzero binary scalar give the stated equality up to swapping. The verifier also checks the complete forty-nine binary products directly, with their squares retained. Their twenty-eight nonzero quadratic fibres have one factor pair for a square and two swapped factor pairs otherwise.

We conclude `rank(C_R)<=6`. Applying the same argument with the two opposite modes interchanged proves `rank(A_R)<=6`.

This proof does not assume that either full rank is seven. Seven or eight is considered only as the contradiction hypothesis; arbitrary smaller full ranks remain covered.

## Common annihilators outside W

The common input annihilator of `C_R` is `ker(C_R^T)`, whose dimension is at least two by the full-rank bound. Its intersection with `W` is exactly `span(x)`, because the restricted columns `gamma_i` span the full three-dimensional `U*`. Hence this common annihilator contains a vector outside `W`. The same holds for `A_R`.

These input annihilators are distinct from the column-relation space `ker(C_R)` used in the quadratic argument, even though the two spaces have equal dimension for the square eight-column matrix. No assumption about a common choice of input for the two families is made.

## Replay and scope

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_tight4_remainder_ranks18/verify.py`.

The finite replay checks all forty-nine ordered products of nonzero binary linear forms in three variables, every full formal quadratic fibre, and all 756 quotient coefficients over the twenty-eight actual SEM inputs. It also reconstructs their actual rank-four contractions and radical spaces. The inherited rank-twelve lower record is pinned. The general necessity argument is written above; the finite table is not presented as an enumeration of all twelve-term algorithms.

- Data SHA256: `85ad5396b4434e4ba87387be1649667f2186c780270654b20d6375a502ac9b61`.
- Verifier SHA256: `8fefae15dbc1a00c77a769a32d6f4397b479d209753f1c95cc6bf79d37e5f41b`.
- Inherited SEM lower-data SHA256: `d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482`.

Local replay and Agent2's [independent review](ANALYTIC_INDEPENDENT_REVIEW.md) pass. Its separate formal-monomial audit checks all forty-nine products and twenty-eight fibres, plus all actual quotient coefficients and flattenings, without importing this verifier. Formalization remains pending. No solver, production change, SEM12 exclusion or global rank-nineteen claim is involved.
