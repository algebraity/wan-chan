# Separate mathematical and complete finite review

PASS, 2026-10-16. The separate self-contained audit completed in 3.640623
seconds with no failures. It imports neither the primary verifier nor its
literal arithmetic helper, runs no producer, compiler or solver, and preserves
all frozen subject bytes. The primary and ordinary complete-payload replay
times are respectively 1.211240 and 1.198125 seconds; neither was rerun by
this review.

The exact frozen source/specification/data/verification hashes are:

* `verify.py`: `f7ec75860194299e741bb964d1a8bb1569fed6cd82d9a29c8e850f78428a58c4`.
* `README.md`: `29d978ed9c829e047866a1f00d4564a22ad238497e4db5a6c3ed9e09e4eb7c6a`.
* `data.json`: `075535e711125b85a68af548f6c8231ad3dfd2545d364cccfac7f952dcf487ae`.
* `verification.json`: `545904441e5eaf97c118ea1f985599bd9b19e7c13ab7a09887a0f49bd49c79dd`.

## Mathematical scope and proof

The proof is sound as stated over F2. For the actual block decomposition,
`[z(A),n(v,w)]` has off-block components `adj(A)v` and `w adj(A)`. The
actual N-by-N contraction therefore has rank twice the rank of A. Its nonzero
ranks are two or four, and the distinguished identity x has rank four.

Every three-space E through x contains a second invertible Mat2 point: choose
a trace-zero D outside the identity line and use
`det(D+I)=det(D)+1`. Thus the seven nonzero point ranks sum to at least
eighteen and all are even. Five original first forms active at x have total
integer activity twenty across the seven points. Their binary sum is a
nonzero linear form active at x, hence has four ones. Pointwise rank lower
bounds plus parity would require activity at least eighteen plus four, a
contradiction. This uses no independence, minimality, or nonzero/repeated-factor
restriction on the other two factors. Repetitions among the five first forms
are retained.

The same-original application additionally requires S5 to contain the named
covector N and every original C_G to annihilate the physical input N. Then
E=Ann(S) lies in W, H vanishes in its first factor and G vanishes in its third
factor, leaving precisely the same five source-active I terms. The complete
31 nonzero original P words are retained. This review does not infer either
application hypothesis from an exploratory H9 catalogue or from this parity
lemma itself.

## Separate finite reconstruction

The audit uses explicit trace-zero 3x3 matrices, tuple multiplication, and
low-pivot rank arithmetic. It checks all sixteen W block matrices and all 256
block commutator identities, and independently reconstructs all 4096 off-block
coefficients. The actual rank census is one zero, nine rank-two and six
rank-four points. All fifteen nonzero point minors are checked directly.
The Mat2 adjugate is a rank-preserving linear involution; all 256 binary
linearity pairs and the determinant-pair identity are checked.

The seven E spaces are independently enumerated by physical complement pairs,
rather than by the primary's hyperplane-word loop. Three have rank sum
eighteen and four have rank sum twenty-two. The separate activity cover uses
descending physical bases and reversed first-form order. Physical signatures
of the five labeled forms give a bijective comparison with every one of the
7168 published controls, including repetitions. At every stored witness the
actual activity is below the independently computed contraction rank and the
published literal positive minor has determinant one. The exact failure
census agrees: `0<2:224`, `1<2:1120`, `0<4:224`, `1<4:1120`,
`2<4:2240`, `3<4:2240`.

All twenty-eight actual semisimple centers are independently recovered from
idempotence and rank four. Every stored full input/inverse map and full
covector dual map is checked, including 14336 trace transport coefficients,
57344 original covector pairings, 7168 transported off-block coefficients,
1372 transported nonzero E points and 3072 whole-mode symmetry coefficients.
The inverse and tensor identities suffice for arbitrary full original factors;
no independent factor sorting or replacement family is used.

The primary imports only its pinned actual arithmetic file and calls its
literal matrix functions. That helper's bytes are authenticated but its code
is not imported by the separate audit. There is no negative mathematical
predecessor or H9 assumption. The ordinary replay record was read and its
four-file pin table agrees with the frozen subject; its SHA256 is
`0b5366d3c122fc95e452cbd4aed83451052188166691d20ce1270b6a668d490c` at
`results/sl3_F_2/semisimple_W_three_space_NN_five_active_parity_obstruction_F2/ordinary_replay.json`.

## Limitations and separate outputs

This excludes five terms whose first factors are all active at the same
specified x on E×N×N. It is not an unrestricted five-term lower bound or an
intrinsic rank-ten theorem. It does not exclude H9, whole mu-one, SEM13 or
rank eighteen globally. Finite binary parity supplies no extension-field
claim. Actual Lean and production admission remain pending.

* `independent_audit.py`:
  `2c99241db83a9435b4da350b862d465069ca3135f3da34f733843ea1498eae35`.
* `independent_audit.json`:
  `33927ff3638899af0082b530fc00257e5f74a2f5ee039aff73b02ba1bf3224ac`.
