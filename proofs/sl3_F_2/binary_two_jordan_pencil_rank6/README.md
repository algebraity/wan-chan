# A short binary two-Jordan pencil proof

Let N be a four-by-four binary matrix with rank two and N squared zero. The ordinary tensor with two slices I and N has rank exactly six. This generic pencil statement does not assume that its matrices are alternating. It supplies a short possible replacement for finite first-profile obstructions once an actual restricted pencil is explicitly shown to satisfy these hypotheses.

## Lower bound

The three nonzero first-input slices are I, N and I+N, of ranks four, two and four. A binary term with a nonzero two-dimensional first covector contributes to two of these three slices. Summing their ranks gives ten, so a representation with at most five terms must have exactly five nonzero first terms and all three active counts equal their ranks.

The three possible nonzero first covectors are10,01,11. Solving the three active-count equalities shows that there are three terms shared by the two invertible slices, and one further term in each. Thus there are rank-at-most-one matrices A,B and a matrix S of rank at most three such that

`I=S+A`, `I+N=S+B`, and `N=A+B`.

Since I has rank four, A has rank one and S has rank three. Write A=u phi and B=v psi, with column vectors u,v and row covectors phi,psi. The rank-two equality N=A+B forces both pairs u,v and phi,psi to be independent.

Because S=I+A is singular, phi(u) cannot be zero: in that case A squared is zero and (I+A) squared equals I, making S invertible. Hence phi(u)=1 over F2. Expanding N squared, the coefficient of its independent column u is

`phi + phi(v) psi`.

This row is nonzero because phi and psi are independent. Therefore N squared cannot be zero, contradicting the hypothesis. This excludes every five-term expression. Zero terms and repeated terms cause no exception: zero first terms are deleted, zero opposite products cannot meet the tight rank equalities, and no distinctness hypothesis was used.

## Upper bound and finite calibration

The image and kernel of N coincide in dimension two. Choose a basis u,v of that image and preimages a,b with N(a)=u and N(b)=v. The four vectors u,a,v,b are independent and give the canonical matrix with nonzero entries(1,2),(3,4). In this basis four diagonal matrix units represent I and two off-diagonal units represent N, for six ordinary terms. Independent invertible transformations of matrix rows and columns preserve ordinary rank, so this constructs the upper bound for every N.

The verifier enumerates all210 binary rank-two square-zero matrices, explicitly checks their conjugating bases and all sixteen entries, and checks a canonical six-term control. It also checks all21 length-five first multisets, finding the single profile used above. As an algebra calibration it verifies the expanded coefficient identity for all23,520 independent rank-one factor pairs with phi(u)=1. The lower-bound proof is the preceding short algebra argument, rather than a tensor-orientation catalogue.

Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/binary_two_jordan_pencil_rank6/verify.py`. Both freezing and ordinary JSON round-trip replay pass. Data SHA256 `b5e89938cc7a1e64e499ab09d2f4c3f0531fb733abcf44cc12a3ad88b46c730f`; source SHA256 `7eac5f726557e40ddf4764140103a6c2013f6d17a05bcb9c946b28fef4aa8e8c`.

The first-covector count here is binary. No extension-field lower bound or actual tensor normalization follows merely by citing this lemma. Any application must separately verify its actual restricted matrices and all discarded full lifts. Independent analytic review passes; Lean formalization remains pending. There is no solver, production change or global tensor-rank claim.

## Literal196 actual SEM action calibration

`actual_sem_action.py` independently constructs a two-Jordan pencil inside each of the196 actual three-dimensional actions from the [reviewed zero-mu point-nine proof](../semisimple_near5_thirteen_zero_mu_point9_obstruction18/README.md). For its literal E and O bases, it finds a nonzero actual FLAG input f in E. It directly computes the two matrices M_x and M_f on O×O, verifies that M_x is invertible, and checks that N=M_x^{-1}M_f has rank two and square zero. The displayed matrix inverse is checked on both sides. The change of matrix rows here is only ordinary-rank invariance for this restricted pencil; it is not asserted to be an actual tensor automorphism.

All196 physical pencils pass, covering6,272 actual tensor entries. Thus the generic hand lemma also proves that each whole three-dimensional action has ordinary rank at least six, avoiding the462-first-code core enumeration. It supplies an alternative proof of that local lower bound; the original336 static duals and all previous frozen packages remain unchanged. This actual calibration does not use a decomposition or SEM12/FLAG decomposition theorems. Applying it to the zero-mu weight-nine branch still inherits that branch's existing analytic hypotheses.

Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/binary_two_jordan_pencil_rank6/actual_sem_action.py`. Freeze and ordinary round-trip pass. Actual data SHA256 `1682e0841cd7f39743e8b83036c9b06527f90021c30c4b584fd1dc7824562491`; calibration source SHA256 `f764e51c35b61111643a1188e736a2eb572abd29e6c131acac1f2c1cf187a10e`.

Independent analytic replay passed in0.805s; see `ANALYTIC_INDEPENDENT_REVIEW.md` and its owned audit files. It rebuilt all210 nilpotent matrices and all196 actual pencils without importing the primary verifier. Original data, sources and primary receipts are unchanged.
