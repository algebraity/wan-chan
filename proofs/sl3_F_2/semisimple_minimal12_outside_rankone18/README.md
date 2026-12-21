# Universal rank-one outside block for a minimal SEM12 restriction

Let an ordinary decomposition of actual `sl3(F2)` have at most eighteen terms. Fix a rank-four SEM input `x`, put `W=ker(M_x)`, and suppose a selected family `B` has exactly twelve slots live on `W`. Let `J` be these twelve slots and `I` the complement, padded with zero terms to six slots if needed.

Both opposite point weights belong to `{5,6}`. Moreover the outside contribution

`F_I=sum_(i in I) (A_i|W) tensor B_i tensor (C_i|W)`

has ordinary rank at most one. If both point weights are six, `F_I=0`. The previously proved zero case with two weight-five supports having different omitted slots also remains valid.

No original opposite weight-five trigger is assumed. The point weights and the resulting case distinction are derived. No no-FLAG-five/all-FLAG-live-fourteen theorem, global minimum-six condition, code catalogue or factor distinctness assumption is used. All full extensions and original zeros/repetitions remain allowed. This is a necessary completion normal form, not an exclusion of SEM12 or a change to its sharp local ordinary rank twelve.

## Both opposite point weights are five or six

The twelve live terms give a minimal expression for the actual SEM restriction, whose ordinary rank is at least twelve. Pair-product independence forces

`A_J(x)=C_J(x)=0`.

Thus both opposite point-active supports lie in the six outside slots `I`. Their weights are at least four, the actual matrix rank, and at most six.

If `A(x)=4`, the corresponding four-term matrix slice is tight. Its four full `C` columns lie in `Ann(W)` and therefore all evaluate to zero at `x in W`. Hence the four `A(x)`-active slots and at least four `C(x)`-active slots are disjoint, requiring at least eight outside slots. This is impossible. The same argument rules out `C(x)=4`. The only pairs are consequently `(5,5),(5,6),(6,5),(6,6)`.

Whenever one weight is five, apply the independently reviewed [near-five outside-block lemma](../semisimple_near5_outside_double_restriction18/README.md), swapping the opposite modes if necessary. That lemma keeps the full middle factor and proves `rank(F_I)<=1`. If both weights are five with different omitted slots, it proves `F_I=0`.

## The remaining pair (6,6)

All six outside slots are active in both opposite point evaluations. Every full `B_i`, `i in I`, belongs to the four-dimensional space `Ann(W)`. The rank-four slice forces their column matrix `P` to have rank four. Its binary kernel `L=ker(P)` has dimension two.

The zero double contraction `tau(x,V,x)=0` gives `P*1=0`, where `1` is the six-coordinate all-ones vector. Thus `1 in L`.

For each `w in W`, write `a(w)=(A_i(w))_(i in I)` and similarly `c(w)`. The zero slices `tau(W,V,x)=0` and `tau(x,V,W)=0`, together with point vanishing on `J`, imply

`a(w),c(w) in L`.

Every two-dimensional binary subspace containing `1` has a basis `{1,p}` and is closed under coordinatewise multiplication. Indeed `1*1=1`, `1*p=p`, and `p*p=p`, since each coordinate is in `F2`. Therefore

`a(w)*c(z) in L` for all `w,z in W`.

It follows that `P(a(w)*c(z))=0`. This is precisely the full middle covector

`sum_(i in I) A_i(w) C_i(z) B_i`.

All its coefficients vanish, so `F_I=0` on `W x V x W`. No full `B_i` is projected or fixed in this calculation. The opposite full covectors outside `W` remain free.

The coordinate-idempotence step is explicitly binary. A general two-dimensional subspace over an extension field containing the all-ones vector need not be closed under coordinatewise multiplication. This package makes no such extension-field claim.

## Finite replay and limitations

The verifier records all nine point-weight pairs in `{4,5,6}^2`, checks the five impossible weight-four cases, and links the three pairs containing a five to the frozen earlier lemma. It independently enumerates all two-dimensional binary subspaces of `F2^6` containing the all-ones vector. There are thirty-one, with complete representatives `{1,p}`, `p=1,...,31`. All 496 coordinate-product identities in these kernel planes are checked. The enumeration retains planes containing unit vectors, so it does not silently exclude a possible zero full column.

As explained in the earlier lemma, this rank-one condition by itself is not a negative certificate when the full selected-factor lifts on `J` remain free. Its purpose is to record the exact outside contribution for coupling to the other full matrix slices and radical-live constraints. The genuine twelve-term SEM restriction controls remain valid.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_outside_rankone18/verify.py`.

- Data SHA256: `e89d273485d171a2f3389c311ba0a640c6fbe7ccf116fe62508db3d52f2bf914`.
- Verifier SHA256: `4e5636eb261192f288601b8d89e29174bf7b41b844b8acdb213ba7e141f1c57d`.
- Earlier near-five data/source pins: `35be5648e66f3b8a7e049b432c697d1c09cb2931bbeb752eec9964b6fa12ac08` / `6641048a0fd79fcd6bef02c9b86ee99ddb6da23c0ae4c93b72ea8017ad41a8b1`.

Local replay and Agent2's [independent review](ANALYTIC_INDEPENDENT_REVIEW.md) pass. Its separate audit reconstructs all thirty-one kernel planes and all 496 coordinate products without importing this verifier. Formalization remains pending. No solver, repository admission, full eighteen-term witness or global rank-nineteen claim is involved.
