# Exact maximum size of a semisimple binary cap

Among the 28 actual semisimple rank-four inputs, the largest subset with
no three distinct inputs summing to zero has size **18**. In particular,
the necessary condition that at least seven selected weight-six inputs
be semisimple does not contradict this cap condition. An explicit
seven-point example is linearly independent.

This is a binary physical-geometry result, not a tensor decomposition,
a code-orientation classification, or a new global tensor-rank bound.

## Proof

Use the independently reviewed Segre parametrization
`X(u,v)=u v^T+(v dot u)I3`, for nonzero binary three-vectors `u,v`.
Its semisimple points are the 28 pairs with `v dot u=1`. A semisimple
triple line is an unordered set `{a,b,a+b}` of distinct semisimple inputs.
The direct reconstruction in `verify.py` gives exactly 28 such lines,
and each of the 28 points belongs to exactly three lines. These are the
Cartan planes from the reviewed pair-addition criterion; the verifier
also rebuilds them directly from all physical binary sums.

Let `S` be a cap. Its complement meets every one of these 28 lines.
Counting incidences between complement points and lines gives
`28 <= 3*(28-|S|)`. Since the size is an integer, `|S|<=18`.
This proof counts every complement incidence and permits a line to be
hit more than once. No exhaustive enumeration of subsets is needed.

The bound is attained by the semisimple inputs on which the covector
`q=63` evaluates to one:

`66,72,80,92,96,99,129,130,132,142,144,177,193,196,200,203,224,244`.

For distinct inputs `a,b` in this affine halfspace, `q(a+b)=0`, so their
sum cannot lie in it. The verifier checks every pair explicitly and
reconstructs the rank-four contractions from direct 3-by-3 products.
The cap spans the full eight-dimensional input space. Its first seven
listed inputs are independent and give the stated seven-point control.

There are 28 covectors whose one-halfspace contains 18 semisimple points.
For the displayed cap, 27 Cartan lines have two cap points and one has
none. Of the 14 Segre ruling three-spaces, six contain four cap points,
six contain two, and two contain none. All these incidences are saved
literally in `data.json`.

## Conditional use and limits

Each classified Code19/Code20 weight-six input set is a binary cap.
Under a GL8 placement, any semisimple subset of it remains a cap, so the
bound above supplies a necessary upper bound of 18 semisimple low inputs.
It does not prove that the displayed cap or its seven-point subset
extends to either canonical code placement or satisfies the factor
coupling equations. It shows that the cardinality lower bound seven,
even with independence and the cap property, leaves compatible physical
geometry. Additional code relations or tensor coupling are needed.

The statement and its finite completeness apply to `F2`. No bound over
its algebraic closure is asserted. The certified global interval remains
18–19 and Lean formalization is pending.

## Replay

Run `PYTHONDONTWRITEBYTECODE=1 python
proofs/sl3_F_2/semisimple_binary_caps_F2/verify.py`. The verifier rebuilds
all semisimple matrices, all triple lines, every incidence and the
explicit control; it makes no solver call. It compares the generated
mathematical data to the existing file rather than changing a frozen
input. `verification.json` records source/data hashes and runtime.

Data SHA-256:
`66347c5d62941f918314d3c05c61ab54c4ebf1c33bf4d8c1e10b033ac859bc45`.
Verifier SHA-256:
`f19912e95e17113379a229c44566d920abca70bdb85a00a68506023f96ee5c22`.
Successful replay: 0.015948 seconds. The pinned Segre dependencies are
unchanged.
