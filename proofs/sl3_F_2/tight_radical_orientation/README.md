# Tight-radical orientation obstruction for a fixed factor family

## Claim and scope

Let τ be the actual symmetric trace tensor of sl3(F2), and suppose

    τ = sum_{t=0}^{r-1} a_t ⊗ b_t ⊗ c_t.

For x∈F2^8 let M_x=τ(x,-,-), S_x={t:a_t·x=1}, and w_A(x)=|S_x|. Call x tight when w_A(x)=rank(M_x). For each slot t define

    R_t = span{ y : M_x y=0, x tight, a_t·x=1 },
    L_t = { v : v·y=0 for every y∈R_t }.

Then b_t,c_t∈L_t for every t. If dim R_t=8, both opposite factors are zero. In an18-slot decomposition of this τ, at most one slot can have dim R_t=8, since the established bound rank(τ)≥17 excludes two zero summands.

This is a necessary orientation condition on a supplied first-family A. It is not a classification of all18-factor families, an unrestricted UNSAT result, or a new global rank bound. It makes no assumption that rank18 is exact or that the decomposition is minimal.

## Full proof

Fix a tight x and write d=rank(M_x)=|S_x|. Make8×d matrices B_x,C_x whose columns are the active opposite factors. The coefficient equality gives M_x=B_x C_x^T. Thus

    d=rank(M_x) ≤ rank(B_x) ≤ d,
    d=rank(M_x) ≤ rank(C_x) ≤ d.

Both matrices have full column rank d. The image of M_x is contained in the image of B_x; these images have equal dimension d, so they are equal. Every active b_t therefore lies in im(M_x). Because τ is symmetric, M_x is symmetric. If y∈ker(M_x) and b_t=M_x u, then

    b_t·y = u·M_x^T y = u·M_x y = 0.

The same argument after transposing M_x gives c_t·y=0. The case d=0 has no active slots and is vacuous. This argument permits zero factors initially; a tight nonempty active set itself forces the required full column ranks.

For a fixed slot t, apply that conclusion to every tight direction x active at t and every y in its radical. Both b_t and c_t annihilate all generators of R_t, hence annihilate R_t by linearity. This proves membership in L_t.

If R_t=F2^8, annihilation of all coordinate basis vectors gives b_t=c_t=0. The corresponding outer product is zero. If two distinct slots in an18-slot representation have this property, delete their zero summands. The remaining16 summands still represent τ, so rank(τ)≤16. This contradicts the already certified lower bound17. Consequently no supplied A with two such slots can extend to an18-slot decomposition. By symmetry the same argument applies in any trace-tensor mode; the raw bracket output family must first be converted using the trace Gram matrix.

## Exact finite certificates

[certificate.json](certificate.json) records17 supplied first-family arrays (seeds11–27), pins each source file by SHA-256, and gives two distinct forced-zero slots per family. For each selected slot it supplies eight independent radical vectors y, each linked to a tight direction x active at that slot. The finite verification checks:

1. The complete512 coefficients of τ are built from the actual3×3 basis matrices using tr([A,B]C).
2. Each recorded x has contraction matrix rank6 and exactly six active first factors.
3. Every supplied y lies in ker(M_x), and the recorded slot is active at x.
4. The eight y vectors for each selected slot have binary matrix rank8.
5. The chosen slots are distinct.

There are respectively12,12,7,16,12,10,18,14,9,11,7,14,10,16,16,12,12 forced-zero slots in seeds11–27. Each finite certificate uses only two of them. These finite facts combine with the generic proof above; the checker does not enumerate unknown B or C factors.

Run the independent checker:

    python3 proofs/sl3_F_2/tight_radical_orientation/verify.py

It also reconstructs the actual trace decomposition associated with `data/D19_F2.json`, verifies all512 coefficients, and checks that the domains retain both actual opposite factors in every slot and all three modes. Those positive controls passed. No SAT solver is invoked and no proof trace is stored.

## Lean specialization requested

The generic active-factor annihilation theorem is already `Decomp.tight_slice` in `lean/Sl3Rank/SliceRadical.lean`. The new formalization should establish the finite x/y/rank/weight checks for each record, specialize `tight_slice`, and use the invertible radical basis to conclude zero opposite factors in the two slots. The generic `hasRankLE_of_vanish` plus `Sl3.rank_tau_ge_17` closes the contradiction without a minimal18 premise.

The matching target is `lean/sl3_F_2/tight_radical_orientation/`, with a semantic Markdown audit tying each theorem to the actual trace tensor and fixed first-family array. Until that audit passes, these certificates are research evidence and sampler guidance; they must not be admitted as a new lower-search theorem.

## Stronger sampler conditions

After excluding zero domains, a tight slice also requires each active opposite-family column set to be independent. Therefore, for every I⊆S_x,

    dim span(union_{t∈I} L_t) ≥ |I|.

This follows because the actual b_t for t∈I form an independent subset inside that span. The same holds for c_t. Failure can exclude a family even when every individual L_t is nonzero. This is a necessary condition; no sufficiency assertion is made.

There is also a coefficient-span relaxation. Since b_t,c_t∈L_t, each unknown product b_t⊗c_t belongs to L_t⊗L_t. Thus the full trace tensor must lie in

    sum_t a_t ⊗ (L_t⊗L_t).

One can test this membership by binary Gaussian elimination on at most512 coordinates, using basis products for each L_t. Passing the test only shows that arbitrary per-slot matrices can fit the tensor; rank-one products are still required. Neither stronger condition is admitted to CDCL by this document.
