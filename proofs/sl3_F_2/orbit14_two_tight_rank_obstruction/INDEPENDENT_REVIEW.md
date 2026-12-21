# Independent review of the two-tight matrix obstruction

The stated conditional contradiction for fixed histogram cases 4 and 5 is
correct. Independent complete regeneration and rank replay passed on
2026-10-13. This review establishes the finite matrix claim and its necessary
decomposition coverage; formal Lean composition is still required. It makes
no global rank claim and does not change the status of the bare CDCL runs.

Frozen data SHA256:
`98bf41447490619a645f0c9c7d2c9c1ecc64272814aab3c1c9265edb69946f1a`.
The independent programs are [independent_audit.py](independent_audit.py) and
[independent_audit.cpp](independent_audit.cpp), with their exact output in
[independent_audit.json](independent_audit.json). Run the Python program from
any working directory; it puts executables and temporary input in `.work`.
It imports neither the tensor encoder nor the author's matrix checker.

## Necessary coverage

The first-U factors correspond to edges on the four affine inputs. For the
two tight inputs p,q and the two near inputs r,s, every edge has two terms
except rs, which has three. This follows directly from the frozen first-family
counts and extension bits, independently replayed for both cases. Equivalently,
`2*m(i,j)=w(i)+w(j)-w(i+j)`: tight-tight has weights 6,6,8;
tight-near has weights 6,7,9; near-near has weights 7,7,8.

At a tight input, six factor columns in either opposite mode are independent,
since the actual matrix has rank six. The shared edge consequently has rank
two, its factors annihilate both radicals, and the two exclusive edge matrices
give a rank-four residual. For a shared B factor b_j, a preimage under the tight
matrix has C-factor coordinate vector e_j, because the B-factor matrix is
injective. Thus `c_i dot G(b_j)=delta(i,j)` in both tight matrices. Pairing is
independent of the preimage choice because c_i annihilates its radical. These
are exactly the eight conditions used to enumerate the shared edge. Symmetry
of the actual contractions puts both opposite factors in the same annihilator;
symmetry of an individual edge summand is never assumed.

For a rank-four residual `P=U V^T`, the two rank-two exclusive edge summands
have column and row spaces contained in those of P. Hence the first is
`X=U H V^T` for a unique 4 by 4 matrix H, and the complement is
`P+X=U(I+H)V^T`. Independent full-rank U,V preserve ranks, so the necessary
conditions are precisely `rank(H)=rank(I+H)=2`. They also suffice for the
rank-two split. These conditions imply `H^2=H`: the images of H and I+H have
dimension two, span the entire four-dimensional space, and intersect trivially;
`H(I+H)` has image in their intersection. There are 35 two-dimensional image
spaces and 16 complementary two-dimensional kernels per image, giving 560
projections. No factor ordering, opposite floor or near-seven selector enters
this reduction.

Every genuine decomposition therefore supplies one enumerated shared matrix
and two enumerated rank-two residual summands. Their sum with the actual near
matrix must be the three-term edge rs, of rank at most three. The finite test
contradicts this last requirement.

## Independent replay

The checker rebuilt the trace bracket directly with binary 3 by 3 matrix
arithmetic in the documented sl3 basis. All actual contraction matrices in
both cases match the frozen data and have rank six. In each case the two
radicals have dimension two and their common annihilator has dimension four.
All ordered nonzero independent B pairs and all satisfying C pairs were
enumerated: 192 frames, exactly 32 shared matrices, six frames per matrix.
Every recorded shared matrix has rank two and leaves rank four in both tight
matrices.

All 65,536 binary 4 by 4 matrices were independently tested. Exactly the frozen
560 projections pass. The checker reconstructed all 64 residual factorizations
per case, using reverse-column bases that differ from the recorded bases for
56 and 53 residuals respectively. The split sets from those bases agree exactly
with the sets from the recorded factorizations, and each consists of 560
distinct rank-two matrices with rank-two complements. Both recorded sharp
examples were verified.

A separate C++ implementation used explicit row swaps and elimination from
the lowest column, independently of the author's highest-pivot rank code.
It replayed all 10,035,200 pairs in each case. Both resulting histograms are
exactly:

| Remainder rank | Count per case |
|---:|---:|
| 0, 1, 2, 3 | 0 |
| 4 | 5,376 |
| 5 | 273,664 |
| 6 | 2,622,464 |
| 7 | 5,471,744 |
| 8 | 1,661,952 |

The minimum is four. The prior independently reviewed actual-automorphism
cover transports these two representatives to the six histograms of profile
(4,4,5). The (3,5,5) branch, the other extension orbits, and formal composition
remain separate obligations.
