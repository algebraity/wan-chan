# Binary full-product support averaging proves lower sixteen

Status: complete analytic argument and saved actual-field certificate, with a fresh independent read-only native audit. The finite field/minor/activity/embedding scopes and actual formula bridge require kernel verification before certified use. No published lower bound is a premise.

Work over \(F=\mathbb F_2\) with the genuine map \(F[x]_{<6}\times F[x]_{<6}\to F[x]_{<11}\). An ordinary exact formula of length \(r\) has independently arbitrary first covectors \(u_s\), second covectors \(v_s\) and eleven-coordinate outputs \(w_s\). Its coefficient equations are \(\sum_s u_s(i)v_s(j)w_s(k)=[i+j=k]\). Zero and repeated factors are permitted. For an explicit list of input vectors \(E\), let \(S_u(E)\) count positions whose first covector is nonzero on at least one listed vector.

## Point and plane bounds

For a nonzero input polynomial \(a\), the map \(b\mapsto ab\) is injective on the six-dimensional second input space, because \(F[x]\) is a domain and all product coefficients are retained. Contracting an exact ordinary formula factors this map through its first-active positions, so at least six positions are active on \(a\).

For an independent pair \(a,b\), all three nonzero vectors \(a,b,a+b\) consequently need at least six active positions. A nonzero binary functional restricted to this plane takes value one on exactly two of these vectors; a zero restricted functional takes value one on none. Hence \(18\le2S_u(a,b)\), giving plane support at least nine.

The actual product matrix of a plane has eleven rows and twelve columns, with column \((t,j)\) equal to the full product of its basis vector \(E_t\) with \(x^j\). In mask notation that column is simply \(E_t\ll j\); its degree never exceeds ten. Its coefficient formula factors through the active first positions and therefore has rank at most \(S_u(E)\). A checked \(q\)-by-\(q\) right-invertible minor proves rank at least \(q\), hence support at least \(\max(9,q)\). The supplied two-by-two input left inverse verifies the pair's actual independence. These are field equations, not an assumption that a rank-discovery algorithm is correct.

## Canonical coordinate kernels and averaging

In \(F^d\), for each nonzero row \(h\) choose its lowest nonzero index \(p\). Its canonical kernel basis has vectors
\[
e_j+h_j e_p\qquad(j\ne p).
\]
Every vector is annihilated by \(h\). The basis is independent, since its coordinates outside \(p\) are the distinct unit vectors. If \(h\cdot x=0\), then \(x=\sum_{j\ne p}x_j(e_j+h_j e_p)\), so it spans the entire kernel.

There are \(2^d-1\) such kernel lists. A nonzero functional vanishes on precisely one of them, its own kernel; binary projective classes have a unique nonzero row. It is therefore active on exactly \(2^d-2\) lists. The zero functional activates none. For \(d=2,3,4,5,6\), these activity caps are respectively \(2,6,14,30,62\), with family sizes \(3,7,15,31,63\). They can also be kernel-checked over all \(2^d\) actual coordinate rows.

Given any ambient input list \(E\) of length \(d\), embed every canonical coordinate kernel in it by the displayed linear combinations. A formula position's evaluations on \(E\) are a coordinate functional; summing its activity indicators proves
\[
\sum_{h\ne0}S_u(\operatorname{kernel}(h)E)
\le(2^d-2)S_u(E).
\]
This includes positions vanishing on \(E\). Independence of \(E\) is not needed for this averaging inequality.

Every saved member record references an already bounded lower-dimensional input list \(B_h\), together with an actual coefficient matrix giving \(B_h\) as linear combinations of \(\operatorname{kernel}(h)E\). A covector active on \(B_h\) must be active on that embedded list, so its proved bound transfers in the required direction. If the referenced lower bounds sum to \(z\), then \((2^d-2)S_u(E)\ge z\). The checked strict inequality \((2^d-2)(L-1)<z\) proves \(S_u(E)\ge L\).

This procedure uses explicit field inclusions into canonical embedded families. It does not identify unreduced coordinate-kernel lists with reduced catalog bases by their labels. Correctness of subspace enumeration or row reduction is not a premise once all saved actual inclusions and original index references are checked.

## Saved finite scope

[certificate.json](certificate.json) retains actual bit-coordinate witnesses in the six-input/eleven-output bases, all selected minor rows/columns and inverse coefficients, and every nested member reference and inclusion. The bound distributions are:

| Input-list length | Records | Lower-bound distribution |
| ---: | ---: | --- |
| 2 | 651 | 203 with 9, 192 with 10, 256 with 11 |
| 3 | 1,395 | 186 with 11, 646 with 12, 563 with 13 |
| 4 | 651 | 10 with 12, 188 with 13, 453 with 14 |
| 5 | 63 | 6 with 14, 57 with 15 |

The final sixty-three records are separately linked to every nonzero ambient row word \(h=1,\ldots,63\). Each link gives explicit inclusion of its bounded five-vector list into the actual canonical \(\ker h\) list. Thus every exact ordinary formula has
\[
S_u(\ker h)\ge
\begin{cases}
14,&h\in\{1,27,32,45,54,63\},\\
15,&\text{otherwise}.
\end{cases}
\]
The words use little-endian coefficient bits. The three rational evaluation rows are \(1,32,63\); the other three weak rows \(27,45,54\) are additional exceptions of this particular averaging certificate. No stronger bound on them is silently assumed.

## Ordinary lower sixteen and rank-sixteen consequences

Each nonzero first covector is active on exactly sixty-two of the sixty-three ambient kernel lists; a zero covector activates none. Therefore
\[
62r\ge\sum_{h=1}^{63}S_u(\ker h)
\ge6\cdot14+57\cdot15=939>15\cdot62=930.
\]
Every exact ordinary formula consequently has \(r\ge16\), including arbitrary shorter formulas and zero terms. The second-slot statement follows by exchanging the independent inputs, since the target is commutative. This proof does not exclude length sixteen and makes no symmetric-rank assertion.

In an exact sixteen-slot formula there cannot be a zero first row: it would limit the kernel support sum to \(15\cdot62=930\), contradicting 939. Commutativity excludes zero second rows. If an output were zero, replacing its first row by zero would preserve exactness and create the preceding contradiction; hence no zero output is possible either.

A first row equal to \(h\) is inactive on its canonical kernel. If it occurs at \(m\) positions, support plus those specified inactive positions is at most sixteen. The established bounds therefore imply multiplicity at most one for every row outside \(\{1,27,32,45,54,63\}\), and at most two for each of those six exceptional rows. The same necessary statements hold in the second slot. Any Boolean word-exclusion, multiplicity, sorting or cardinality packet still needs its own exact clause and model-extension bridge before application.

[verify.py](verify.py) reads only the saved certificate. It independently checks every actual product minor and input inverse, all nested field inclusions and strict sums, every coordinate-functional activity count, and all sixty-three hyperplane links/annihilations. It launches no solver or discovery generator. Reproduce with:

```sh
python3 proofs/P_6_2/support_averaging_lower_bound/verify.py
```

The finite scopes and actual full-polynomial field/support semantics require formal verification. Native checks alone do not authorize these necessary constraints or declare a new certified rank result.
