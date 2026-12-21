# The three-dimensional alternating binary matrix space has ordinary rank five

Let A12,A13,A23 be the 3-by-3 binary matrices with ones at the indicated two
off-diagonal symmetric positions. The generator tensor of their span has
ordinary tensor rank exactly five over F2. This is a local result and positive
control, not a rank bound for the full sl3 tensor. It prevents assigning a
rank-six floor to a semisimple radical quotient that is this alternating space.
Formalization and production use are pending.

## Explicit upper bound

In the common 3-dimensional column coordinates define five rank-one matrices

    R1=e1 tensor(e2+e3), R2=(e2+e3)tensor e1,
    R3=e2 tensor(e1+e3), R4=(e1+e3)tensor e2,
    R5=e3 tensor(e1+e2).

Their exact slice identities are

    A12=R2+R4+R5,
    A13=R1+R4+R5,
    A23=R2+R3+R5.

Thus the tensor has five ordinary summands with first factors, respectively,
e2, e1+e3, e3, e1+e2 and e1+e2+e3. Every identity is binary entry arithmetic.
Permuting its first-mode basis identifies the tensor with the alternating
three-form on F2^3. All three input bases are kept explicit.

## Lower bound by quadratic images

Define a linear map sigma from 3-by-3 matrices to the six coefficients of the
formal quadratic polynomial x-transpose M x. Its kernel is exactly the
3-dimensional alternating matrix space: diagonal entries vanish and opposite
off-diagonal entries agree. This is a polynomial coefficient map, not evaluation
on only the eight binary vectors. Those two notions must not be confused.

There are 49 nonzero binary rank-one matrices, all b tensor c with nonzero
3-bit columns b,c. Each has nonzero sigma. There are 28 different images:
seven fibres contain one rank-one matrix and twenty-one fibres contain two.
The verifier checks these 49 matrices directly. Equivalently the polynomial
(b dot x)(c dot x) determines its two nonzero linear factors up to their order.

Suppose at most four rank-one matrices span a space P containing all three
alternating slices. Then dim P is at most four and its sigma-image has
dimension at most one, because the kernel on P contains that3-dimensional
space. All nonzero rank-one generators therefore have the same nonzero image
over F2. A fibre contains at most two distinct rank-one matrices, so dim P is
at most two, contradicting its containment of a3-dimensional space. This
argument permits repeated generators and any dependence among them.

The equivalence between ordinary tensor decomposition and rank-one generation
of the slice space is elementary: expanding a decomposition gives the matrix
generators; conversely each expression of a slice in those generators supplies
the first-factor coefficients. No external tensor-rank classification is used.

## Verification and scope

[verify.py](verify.py) checks all 512 matrices for the exact kernel, all 49
rank-one matrices for their 28 image fibres, and all 27 entries of the five-term
upper-bound tensor. It also records all 651 two-dimensional quadratic-image
spaces as a diagnostic: seven permit an alternating intersection of dimension
three, explaining why five generators can succeed while four cannot.
The diagnostic is not needed for the lower bound.

This proof is binary. Its displayed upper decomposition also holds over
characteristic-two extensions, but no binary code counting or complete sl3
rank claim is lifted to them. The result does not by itself exclude any
weight 4/5/6 branch. It supplies a verified local control and a small polynomial
method worth considering for other radical restrictions.

The motivating primary-source scope is recorded in
[the Ye–Lim review](../../../references/sl3_F_2/Ye_Lim2016_structured_matrices/REVIEW.md)
and [the Byrne–Cotardo review](../../../references/sl3_F_2/Byrne_Cotardo2021_tensor_codes/REVIEW.md).
Their field restrictions and printed pencil caveat are kept separate from this
independent proof. The certified ordinary sl3 interval remains 18–19.
