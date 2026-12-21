# Twelve retained-tight rank-one minor obstructions

The twelve pairs `(Q,E)` in `data.json` admit no 18-term decomposition of an alternating symmetric tensor whose contractions at all retained weight-six inputs have rank six and whose nonzero binary-input contractions have rank at least four. Here `Q` is one of the two fixed binary first-factor arrays labelled Code19 and Code20, and `E` is the listed six-input omission set. **The omitted inputs need not themselves have rank four.** Consequently this result applies to the exact-six exception branches, and also to their broader outside-tight relaxations.

Nine cases already contradict the retained rank-six hypothesis without using the rank-four floor. These nine arguments hold over every field of characteristic two with these same binary first factors. The other three cases use a complete list of at most eight binary tensors and are asserted here over `F2` only. This does not extend the binary code classification to other fields.

This is a conditional branch result. It does not by itself supply a complete classification of all six-exception branches or exclude tensor rank 18 globally. The certified global interval remains 18–19. The remaining classification and Lean composition are separate work.

## Statement and coordinates

Let `V=K^8`, where `K=F2` for the twelve-case theorem. A binary integer `x` denotes its eight coordinate bits in `V`; an integer `q` denotes the covector `q(x)=sum q_i x_i`. Tensor entries are packed with bit index `64i+8j+k`. Fix the 18 covectors `q_t` from the selected code array. Let

`Y = { y in F2^8 : #{t:q_t(y)=1}=6 }`.

For the selected omission set `E`, suppose

`T = sum_t q_t ⊗ b_t ⊗ c_t`

is symmetric and alternating, `rank T(y,-,-)=6` for every `y in Y\E`, and `rank T(x,-,-)>=4` for every nonzero binary `x`. Then no such factors `b_t,c_t` exist in any of the twelve cases below. Zero and repeated factors are allowed; no minimality or distinctness premise is used.

| Code | Omitted inputs E | Square-linear ranks by round | Forced contradiction |
|---|---|---|---|
|19|1,6,11,12,18,21|13,2|8 binary image candidates, each rank at most 2 somewhere|
|19|6,11,35,36,98,113|20|rank at input 1 at most 4|
|19|6,11,35,36,162,168|20|rank at input 1 at most 4|
|19|6,24,64,113,141,162|12|rank at input 1 at most 5|
|19|6,24,84,98,128,168|12|rank at input 1 at most 5|
|20|1,3,4,6,24,29|21|rank at input 225 at most 4|
|20|1,3,4,6,29,225|27|4 binary image candidates, each rank at most 2 somewhere|
|20|1,3,4,6,44,206|16|rank at input 29 at most 4|
|20|1,3,4,24,96,128|20|rank at input 29 at most 5|
|20|1,3,4,29,44,225|27|4 binary image candidates, each rank at most 2 somewhere|
|20|1,4,6,44,72,168|12|rank at input 3 at most 4|
|20|1,4,6,44,84,180|12|rank at input 3 at most 4|

## Proof

### 1. Tight contractions give linear slot domains

Fix `y in Y\E`. Exactly six first factors evaluate to one there. Write the contraction as `M_y=B C^T`, using the six active columns. Since its rank is six, both column maps `B,C:K^6 -> V*` are injective. Alternation gives `M_y y=0`, hence `C^T y=0` because `B` is injective. Symmetry gives the corresponding statement for `B^T y`. Therefore every active factor has `b_t(y)=c_t(y)=0`.

For each slot define the binary space

`H_t = span_F2 { y in Y\E : q_t(y)=1 }`

and its annihilator `D_t=H_t^perp`. The factors lie in the scalar extension of `D_t`. The data lists an independent binary basis of each `D_t`. These are necessary domains; we impose no further radical restriction in this proof.

Write `b_t=sum_i beta_ti d_ti` and `c_t=sum_j gamma_tj d_tj`. The coefficient matrix `A_t=(beta_ti gamma_tj)` has rank at most one. Conversely any rank-at-most-one coefficient matrix gives a product in that domain. Only necessity is required, so zero matrices are included. The tensor is a linear combination of the generator tensors

`G_tij=q_t ⊗ d_ti ⊗ d_tj`.

The scalar coefficient vector of all the matrices is denoted `theta`.

### 2. A canonical homogeneous parameter space covers every alternating tensor

The source system has 1,088 homogeneous equations: the 512 coordinate identities for exchanging the first two inputs, the 512 for exchanging the last two, and the 64 diagonal identities `T(e_i,e_i,e_k)=0`. Every symmetric alternating tensor satisfies them. These equations have binary coefficients in `theta`.

The stored RREF rows are explicit XORs of source rows. Their pivot columns form an identity matrix. Let the remaining coordinates be free. Every solution of the source equations consequently has the form

`theta = sum_a lambda_a K_a`,

where the stored `K_a` is one at its own free coordinate, zero at the other free coordinates, and has the pivot values prescribed by the RREF. This statement is valid over any characteristic-two field: it uses unit-pivot linear equations, not an enumeration of binary assignments. The verifier also checks every `K_a` against every original row.

### 3. Rank-one minors yield genuine Frobenius-square consequences

For each slot, every 2-by-2 minor of `A_t` vanishes. After the homogeneous substitution above, a minor is an ordinary homogeneous quadratic polynomial in the `lambda_a`. The stored monomial order contains first the squares `lambda_a^2`, then every mixed product `lambda_a lambda_b`, `a<b`. **No replacement of squares by variables is made.**

For each stored `pure_square_rows` entry, XORing its listed minors cancels all mixed monomials and leaves precisely

`sum_a l_a lambda_a^2 = (sum_a l_a lambda_a)^2`.

All coefficients `l_a` are binary. Since a field has no nonzero element with square zero, the vanishing minors imply `sum l_a lambda_a=0`. These necessary linear equations are again reduced using explicit unit-pivot RREF certificates. In the first Code19 case the process is repeated once after the new homogeneous substitution; all other cases require one round. Substitution remains homogeneous throughout.

This establishes the field scope for the square-linear deductions. In particular, their correctness does not rely on the Boolean identity `lambda^2=lambda`.

### 4. Nine cases have direct radical certificates

For each direct case, the final square-linear rows imply explicit coefficient identities `T(x,e_j,w)=0`, for every `j=0,...,7` and each listed independent radical vector `w`. Each identity is stored as an XOR of those linear rows, computed in the parameters *before* the last reduction. Thus its necessity needs neither an enumeration nor completeness of the final tensor image.

The listed vectors span a radical of dimension at least three. Hence `rank M_x<=5`; in the six sharper cases they have dimension four and force `rank M_x<=4`. The listed `x` belongs to `Y\E`, where the assumed rank is six. This is a contradiction. The verifier checks each target coefficient and every XOR. All nine proofs are valid over arbitrary characteristic-two fields under the fixed binary factors and retained-tight premises.

### 5. Three cases have tiny complete binary image leaves

For the remaining cases, the final parameter space maps into a tensor space with the listed two or three independent basis tensors. The data gives coordinates in this basis for the tensor of **every** final parameter vector. This proves coverage of the image directly: every binary parameter assignment produces one of the 4 or 8 listed tensors. The final parameter space itself can have much larger dimension; its zero-tensor directions do not enlarge the image.

For each image coordinate vector, including zero, the data provides a nonzero input `x` and at least six independent vectors annihilated by all rows of `M_x`. Thus `rank M_x<=2`, contrary to the stipulated minimum-four floor. There are only 16 candidate tensors in these three leaves together. The proof does not use a rank census, actual tensor equivalence, or an exhaustive large parameter search.

These leaves use binary image coefficients. Their extension-field analogues are not asserted.

## Replay and dependencies

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/six_low_rankone_minor_obstruction18/verify.py` from the repository. The script reconstructs all domains and tensor generators, replays the source RREF, reconstructs every unreduced quadratic minor, checks every pure-square XOR and reduced RREF, and checks all direct radical entries and all 16 binary candidates. It makes no solver call and changes no proof inputs.

`data.json` pins the canonical two-code arrays and the shared intrinsic helper. The helper supplies only elementary binary arithmetic, tensor coordinate evaluation and labels; this theorem does not assume its older all-tight obstruction. `verification.json` records the frozen source/data hashes and successful replay. Formalization is pending; no new production constraint is admitted by this package.
