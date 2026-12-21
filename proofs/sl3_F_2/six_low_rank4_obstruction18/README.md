# Complete six-exception obstruction for the two classified odd factor codes

For either fixed Code19 or Code20 first-factor family, an 18-term decomposition of the actual binary `sl3` tensor must have **at least seven weight-six inputs whose actual contraction rank is four**. This is conditional on the selected family being equivalent to one of these two codes. It does not assume a global minimum distance six, does not classify every factor family, and does not prove rank 19. The certified global interval remains 18–19.

The complete proof covers all 65,892 six-subsets of the two low-weight input sets through 581 explicit representatives. Of those, 526 have direct homogeneous-minor radical contradictions. The other 55 have complete finite tensor-image leaves: 12,743 candidates fail a contraction-rank premise, while all 381 surviving candidates have a short affine rank-one-minor XOR equal to one as an ordinary polynomial. There is no large polar/diagonal-pattern leaf, tensor-rank solver call, or catalogue assumption in this package.

## Exact conditional theorem

Use the two 18-column binary covector arrays pinned in `data.json` from the canonical code-equivalence artifact. In either array `Q=(q_t)`, let

`Y={y in F2^8 : #{t:q_t(y)=1}=6}`.

Their sizes are 19 and 20. For **every** subset `E` of `Y` of size six, there is no decomposition

`T=sum_(t=0)^17 q_t ⊗ b_t ⊗ c_t`

such that:

1. `T` is symmetric and alternating;
2. `rank T(y,-,-)=6` for every `y in Y\E`;
3. `rank T(x,-,-)>=4` for every nonzero binary input `x`.

All factors lie in binary eight-dimensional covector spaces. Zero and repeated factors are allowed. No premise says the six omitted inputs themselves have rank four. Accordingly this theorem excludes an outside-tight relaxation, not just an exact-six exception set.

The actual `sl3(F2)` tensor is symmetric and alternating under trace identification, and its nonzero contractions have ranks four or six. If at most six inputs of `Y` had rank four, choose `E` of size six containing all of them. Every retained input would have rank six, contrary to the theorem. Hence there are at least seven rank-four inputs in `Y`.

An invertible change of input coordinates and a simultaneous permutation of whole terms preserve all hypotheses. Thus the conclusion holds for any selected factor family equivalent to these arrays. The theorem says nothing about families outside the two-code branch; the separate residual/lift classification is needed whenever that branch is invoked.

## 1. Explicit complete orbit cover

`six_cover.json` contains one source-to-representative invertible eight-input map and one 18-coordinate permutation for **every literal six-subset**. It covers `C(19,6)=27,132` and `C(20,6)=38,760` subsets, totaling 65,892. There are 443 and 138 representatives, totaling 581.

For each record, the verifier checks that its input map is invertible, sends the source set to the representative, and preserves the fixed code up to the specified whole-term permutation. The latter identity is checked on all eight message basis vectors, giving 527,136 basis identities in total. Linearity supplies all inputs. The set of record sources is checked equal to the complete set of six-subsets, and each representative has exactly one case proof. This does not assume a group enumerator produced a complete orbit list: the explicit maps give the required complete coverage themselves.

To spell out the convention, the stored identity is

`code(H z)=perm_pi(code(z))`.

If the original tensor is transformed by `H^-1` in all three arguments, its term `pi^-1(t)` has first factor `q_t`. Reindexing the full terms by this permutation therefore restores the canonical factor order. Ranks, symmetry and alternation are preserved, and the retained exception set is the listed representative. No raw SAT lexicographic order is used.

## 2. Necessary domains from retained tight contractions

For a retained `y`, precisely six first factors are active. Writing `M_y=B C^T` on their six slots, rank six forces both active column maps injective. Alternation gives `M_y y=0`, so injectivity of `B` gives `C^T y=0`; symmetry yields `B^T y=0`. Thus `b_t(y)=c_t(y)=0` for every active slot.

For each slot define

`H_t=span {y in Y\E:q_t(y)=1}` and `D_t=H_t^perp`.

Both opposite factors belong to `D_t`. The verifier reconstructs this space and checks the stored independent basis. The proof needs only these point-annihilation domains; it does not introduce a stronger full-radical premise.

In the independent domain basis, a product slot has coefficient matrix `A_t=beta_t gamma_t^T`. Every 2-by-2 coefficient minor vanishes, including for zero slots. If arbitrary matrices are provisionally allowed, the tensor is a linear combination of the explicit generators `q_t⊗d_ti⊗d_tj`. Their scalar coefficient vector is `theta`.

## 3. Homogeneous source system and square consequences

Symmetry and alternation give 1,088 binary homogeneous equations in `theta`: 512 first-two-input exchanges, 512 last-two-input exchanges, and 64 diagonal entries. For every case, the data supplies a unit-pivot RREF whose rows are explicit XORs of these source equations. Its free coordinates give a complete homogeneous parameterization `theta=sum lambda_a K_a`. The verifier checks the RREF certificates, pivot identity, free-coordinate basis and all original equations on every `K_a`.

For each square-reduction round, substitute this homogeneous parameterization into all slot 2-by-2 minors. The polynomial monomials are ordinary squares `lambda_a^2` and mixed terms `lambda_a lambda_b`, kept separate. The saved XOR hints cancel all mixed terms and leave

`sum l_a lambda_a^2=(sum l_a lambda_a)^2`.

The vanishing minors imply the necessary linear equation `sum l_a lambda_a=0` because a field has no nonzero square-zero element. A second explicit unit-pivot RREF gives the next parameter space. Several cases repeat this operation after substitution. It is always homogeneous; **no Boolean square reduction is used in these rounds**.

These implications and parameterizations are valid over any characteristic-two field with the same fixed binary factors and domains. This field observation is limited to the direct cases below, unless an additional field-independent argument is supplied for a finite leaf.

## 4. Direct radical certificates in 526 cases

For each direct case, the data gives an input `x`, an independent radical basis and an entry certificate for each pair `(matrix row,radical vector)`. If there was a square round, an entry certificate expresses the coefficient vector of `T(x,e_j,w)` as an XOR of the last round's necessary linear rows, in the parameters before that round. If no round was needed, it is an XOR of source RREF rows in `theta` itself. All these entries consequently vanish for every product decomposition.

There are two types of contradiction. In 261 cases, `x` is a retained weight-six input and at least three independent radical vectors force rank at most five. In 265 cases, `x` is nonzero and at least five radical vectors force rank at most three, contrary to the minimum-four premise. These certificates do not rely on completeness of a final image or a finite parameter search.

All 526 direct case proofs hold over every characteristic-two field satisfying the same retained-rank and binary-input minimum-rank hypotheses. This does not extend the binary code classification or establish a lower bound for the algebraic-closure tensor.

## 5. Complete binary image leaves in 55 cases

After the necessary square-linear equations, the tensor image in each remaining case has a listed independent basis of dimension at most twelve. The data gives coordinates in that basis for the tensor of every parameter-space basis vector. Hence every binary solution has a tensor among the explicitly covered `2^d` image coordinate vectors. This remains true even when the coefficient parameter space has many zero-tensor directions.

There are 13,124 image candidates in all 55 leaves. For 12,743 candidates the data supplies a contraction-rank contradiction: independent radical vectors force a retained rank below six or a nonzero-input rank below four; alternatively a stored retained matrix has rank eight, contradicting its stipulated rank six. The verifier checks each witness directly on the candidate tensor.

The remaining 381 candidates survive these relaxed rank tests but have no product-slot preimage. For each affected case, a second explicit RREF is supplied for the **entire 512-entry tensor map**, with unit pivots and a complete free-coordinate homogeneous kernel. The candidate has a stored particular preimage `theta0`. Every coefficient solution for that fixed tensor is therefore

`theta=theta0+sum z_a K_a`.

The argument is exactly the subtraction and free-coordinate proof used for the homogeneous system. The verifier checks the particular image, every kernel generator and every RREF XOR, so no preimage is omitted.

Substitute these affine entries into selected slot minors. The verifier computes their **ordinary** polynomial XOR, retaining constants, linear terms, squares and mixed products. The saved hint satisfies

`XOR(selected minors)=1`.

Every linear, square and mixed coefficient is zero; the constant coefficient is one. All minors would vanish for product slots, giving zero instead. This is a contradiction. All 381 affine hints therefore hold over any characteristic-two field for their fixed targets, with no Boolean square reduction. Hints have explicit distinct bounded indices, and only the selected minors need be rebuilt. The complete image leaf is nevertheless binary: its preceding list of `2^d` tensors covers binary image coordinates and does not cover arbitrary extension-field coefficients.

This covers all image coordinate vectors, including zero, with either a rank contradiction or a full-preimage minor contradiction. No affine kernel or tensor census is taken on faith.

## 6. Scope, controls, and replay

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/six_low_rank4_obstruction18/verify.py` from the repository. It changes no input and calls no solver. It checks the complete transport cover, reconstructs all domain and tensor columns, replays every source and reduced RREF, reconstructs all ordinary homogeneous minor XORs, and checks every radical, image coordinate, full affine preimage and selected-minor contradiction.

`data.json` and `six_cover.json` are static proof inputs. `verification.json` pins both and the replay source. Shared helper arithmetic and the two canonical arrays are also pinned. The companion [six fixed-target package](../code19_six_fixed_target_minor_obstruction18/README.md) preserves six actual-GL8-equivalent relaxed tensor controls with full 29-dimensional preimages; they are not ordinary rank-one decompositions. Those controls are separate and not required for coverage here.

The arithmetic proof and its independent review are distinct from Lean formalization. Formalization is pending. No new solver constraint is admitted by this directory, and no global rank-19 claim is made.
