# Full-domain moment inference without code-rank case splits

Let `E=F2^d`, and let `g_1,...,g_n` be nonzero linear functionals on `E`, with repetitions permitted. Put `wt(x)=#{t:g_t(x)=1}` and let `A_i=#{x in E:wt(x)=i}`. Then

`A_i>=0`, `sum_i A_i=2^d`, `A_0>=1`,

`sum_i A_i K_1(i)=0`, and `sum_i A_i K_j(i)>=0` for every `2<=j<=n`.

These conclusions require no dimension calculation for an image code and no separate treatment of rank-deficient evaluation maps.

## Proof of the moment identity

For each input `x`, expand the product

`product_t (1+z (-1)^(g_t(x)))`.

Its coefficient of `z^j` is the Krawtchouk value `K_j(wt(x))`: choosing `h` of the `wt(x)` negative signs and `j-h` of the remaining positive signs contributes `(-1)^h binom(wt(x),h) binom(n-wt(x),j-h)`.

The same coefficient, expanded by subsets of coordinates, is

`sum_{J subset {1,...,n}, |J|=j} (-1)^(sum_{t in J} g_t(x))`.

Sum over all `x in E`. For each fixed subset `J`, its exponent is a linear functional. If that functional is zero, the inner sum is `2^d`. If it is nonzero, exactly half of the inputs have each value (translation by any input where its value is1 pairs them), and the inner sum is0. Therefore

`sum_x K_j(wt(x)) = 2^d #{J:|J|=j and sum_{t in J} g_t=0}`.

This is nonnegative at every moment. For `j=1` the counted subsets are exactly the zero coordinate functionals, and there are none by hypothesis. Grouping inputs by their weight gives the displayed moment identities. The zero input has weight0, proving `A_0>=1`, and partitioning all inputs by weight gives the total.

## Zero coordinates and the all-moments variant

The same character-sum identity holds when some coordinate functionals are zero. Every moment, including the first, is still nonnegative; only the assertion that the first moment is exactly zero must be removed. Thus an alternative system uses the total as its sole equality and imposes all moments1..n as nonnegative inequalities. It permits zero and repeated coordinates and has no minimality or nonzero-factor hypothesis.

Every one of the53 Q/D updates in the completed rank17 chain admits an exact certificate for this weaker system as well, recorded in `../multiset_floor_chain/domain_all_moments_certificates.json`. Combined with the monotone zero-slot replacement in the Pmulti proof, this removes the global rank17/nonzero-factor premise from the complete contradiction. Its necessary inputs become the flag floor6, the elementary matrix slice floors, the certified pencil ranks and the listed3D restriction ranks. The initial lower bound17 remains a previously known result but is no longer a dependency of this stronger inference chain.

## Profile constraints and Farkas inference

Suppose there is a valid lower bound `kmin(x)<=wt(x)` at each nonzero input, and write `H_k=#{x!=0:kmin(x)<=k}`. Every input of weight at most `k`, apart from the zero input, belongs to these `H_k` inputs. Hence

`sum_{i=0}^k A_i <= H_k+1`.

If the resulting nonnegative-real linear system is infeasible by an exact rational Farkas certificate, no such coordinate family exists. There is no optimizer-dependent or integer-feasibility claim in this inference.

## Application to the rank17 multiset chain

For a proposed plane live count, the factors vanishing on the plane define the `g_t` on the quotient of dimension6. For a proposed direction weight, factors vanishing on the direction define them on the quotient of dimension7. In both cases every retained factor is nonzero, so it stays nonzero on the quotient, while repetitions remain allowed. The corresponding `kmin` bounds are precisely those established in `../multiset_floor_chain/README.md`.

The exact certificates in `../multiset_floor_chain/domain_certificates.json` prove all46 Q steps and all7 D steps of the completed128-step contradiction using this single system. Thus the formal proof can avoid every code-rank case split and every kernel-size formula used by the earlier certificates. The older, separately checked rank-specific certificates are retained as additional computational evidence.

Alternatively, formalization may count all256 inputs of `V=F2^8` directly. If the retained factors annihilate an `s`-dimensional subspace `W`, the full-input weight histogram is `2^s` times the quotient histogram. The total is256, the zero-word count is at least `2^s`, and each profile right-hand side is `2^s(H_k+1)`. Multiplying every right-hand side of the quotient certificate by this positive factor preserves its contradiction. This implementation avoids introducing the quotient type at all.

## Exact full-input prefix discharge for formalization

Fix the annihilated subspace `W` of dimension `s` (a direction or plane) and retain `S={t:f_t|W=0}`. Define `c(y)=#{t in S:f_t(y)=1}` on all 256 vectors. For every `w in W`, all retained factors vanish at `w`, so `c(y+w)=c(y)` and `c(w)=0`.

For `y` outside `W`, put `U_y=W+span(y)`. Its live-count identity is `c(y)=live(U_y)-live(W)`. This follows by separating a factor live on `U_y` according to whether it is already live on `W`; a factor vanishing on `W` is live on `U_y` exactly when it evaluates to1 at `y`. Every valid extension bound therefore gives `c(y)>=kmin(U_y)`.

The extension sets `U minus W` partition `V minus W`: if `y` lies outside `W`, there is exactly one extension `W+span(y)` containing it, and each such set has `2^s` vectors since `dim(U)=s+1`. The subspace `W` itself has `2^s` vectors, all of weight0. Thus define `low(y)=0` on `W` and `low(y)=kmin(U_y)` elsewhere. Pointwise `low(y)<=c(y)`, so

`#{y:c(y)<=k} <= #{y:low(y)<=k} = 2^s (1+#{U:kmin(U)<=k})`.

This proves the full-input prefix hypothesis required by the generic histogram/Farkas lemma. It also proves the zero-count lower bound `A_0>=2^s` because every vector of `W` has weight0.

For Q, all63 extensions and their exact bounds are present in the U certificate records for that step. For D, the127 extensions are the planes through the representative direction, and the established pencil live bounds and paired direction floors give their `kmin`. These finite partitions may be kernel-checked directly from the bit-vector tables: `W` has respectively4 or2 elements including0, the listed extension sets outside `W` are disjoint, have respectively4 or2 elements, and their union is `V minus W`. Therefore no abstract quotient-cardinality theorem is necessary for this semantic connection.
