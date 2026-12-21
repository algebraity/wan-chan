# The beta-zero rank-two-defect branch forces selected point weight ten

Use the precise SEM13 near-five normal form with `A(x)=5`, selected `B_W`-live count thirteen, `mu=1`, `C(x)=6`, outside kernel support `P3` and inside relation support `H3`. Assume the common selected restriction `beta=B_H|W` satisfies `beta(x)=0`. Then `B(x)=10`, and both active opposite restriction spans on `W` have dimension three.

This is a necessary reduction, not an exclusion of that weight-ten case. The `beta(x)=1` branch also remains open. The independently closed `P2/H4` split is separate. No new global rank bound is claimed.

## Complete active-rank reduction

Let `I5` be the original outside slots, `H3` the inside `C(x)` support, `K` the selected `B(x)` support of size `k`, and `R` the remaining slots. Both `I` and `H` are selected-point-inactive, so `4<=k<=10` and `|R|=10-k`.

The existing point-six normal form gives `A_H|W=0`, a common active `A_P` line and a common nonzero `C_P` line, with both lines evaluating one at `x`. The full `B_P` columns sum to zero. All inside `A` factors annihilate `x`; all `C_K(x)` vanish because `K` is disjoint from `P union H`.

The analytic SEM12 closure gives at least thirteen radical-live factors in each mode. Thus `A` has at most five radical-zero slots, already including `H3`, and `C` has at most five, already including `I minus P` of size two. Since `k>=4`, both active `K` radical ranks `p,q` are positive and at most three. The selected rank-four slice gives `p+q<=k-4`.

On `W cubed`, every outside contribution vanishes because the selected factor annihilates `W`; every `H` contribution vanishes in mode `A`. If an active opposite span has dimension one, restrict its input to its kernel: the resulting quotient-plane alternating tensor has ordinary rank at least four, so `|R|>=4`. If that span has dimension two, a nonzero quotient-line contraction has rank two, so `|R|>=2`. The complete27 defect-admissible ordered cases therefore leave only

`(k,p,q)=(6,1,1), (8,2,2), (10,3,3)`.

At weight eight the `K` tensor lies in a `P2 tensor Vdual tensor Q2` block and only two `R` terms remain. This contradicts the separately reviewed [two-plane block lemma](../alt3_two_plane_block_rank3/README.md): a nonzero three-dimensional alternating volume requires at least three ordinary terms outside such a block. That lemma allows every zero and repeated factor; no full-coordinate restriction is added here.

## The weight-six case forces a forbidden five-term action restriction

At weight six, let `a,c` be the active `K` radical lines. On `W_A tensor V_B tensor W_C`, the whole `K` contribution compresses to one ordinary product

`a tensor b tensor c`,

where `b` is the **weighted full sum** of the selected `B_K` columns: each weight is the product of the two binary line markers. It is not assumed to be the unweighted sum of all six columns. Zero line markers remain covered.

The original `I` contribution to this restriction is zero. On `P3`, the first and third restricted factors are common, while the selected full columns sum to zero; on `I minus P`, the third restricted factors vanish. The `H3` contribution is zero because its first restricted factors vanish. Hence the actual double-`W` tensor has an expression with one compressed `K` term and four `R` terms.

This actual tensor is the embedded three-dimensional alternating volume, of ordinary binary rank exactly five. Its displayed five-term expression must be minimal. Therefore its five first/third pair products are linearly independent: a dependence would absorb one middle factor and give at most four ordinary terms. The full middle image of the actual tensor is the fixed physical three-space `D=[W,W]` of trace covectors. Contracting at any input annihilating `D` and using that pair-product independence shows that every displayed full middle factor belongs to `D`. In particular all four **full** `B_R` columns belong to `D`; this is not merely a statement about their restrictions on `W`.

Now take `E=ker(a) inside W`, a three-space containing `x`, and choose a physical four-space `O` annihilating `D` and complementary to `W`. On `E_A tensor O_B tensor O_C`, all `K` terms vanish in the first mode, all `H` terms vanish in the first mode, and all `R` terms vanish in the middle mode. Only the original five `I` terms remain.

For every actual SEM input and every such `E`, this action restriction contains a binary `2 x 4 x 4` pencil whose invertible `x` slice normalizes the FLAG slice to a rank-two square-zero matrix. Its ordinary rank is six by the [reviewed two-Jordan-pencil hand proof](../binary_two_jordan_pencil_rank6/README.md). The remaining five terms cannot realize it. It is essential to use `E=ker(a)` here; the individual `K` terms need not vanish on the entire `W tensor O tensor O` restriction.

The verifier reconstructs all196 physical `E` cases, both32-entry action matrices, the invertible slice, and the rank-two square-zero relative matrix. It checks that `O` annihilates the full `D` computed in the original physical coordinates. No physical tensor automorphism or normalization of original factor extensions is assumed.

## Scope and replay

Thus weight six and weight eight are excluded, leaving only `(k,p,q)=(10,3,3)` in the beta-zero `P3/H3` branch. The positivity of active ranks uses the reviewed analytic SEM12 closure and its inherited analytic FLAG chain; final Lean composition remains pending. Global lower eighteen is not needed once the stated support split is assumed. All original full factors, zero factors, repeated factors and outside lifts remain free.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_mu1_six_rank2_beta_zero18/verify.py`.

Data SHA256: `9f4e0af270f9780c44975e582dc001bb5ee39cee3c614167087fba4857bcfef6`.
Verifier SHA256: `480bfa087a63b46e0b7404259780e5d3383d943820fc6d00b0d6aef4cf5a998c`.

Primary freezing, ordinary replay and [independent review](INDEPENDENT_REVIEW.md) pass. The peer checks the exact27 rank cases, all262,144 weighted compression marker combinations and all196 physical action pencils. Final Lean composition remains pending. No solver is used; the certified global interval remains18–19.
