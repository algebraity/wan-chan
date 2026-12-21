# Separate mathematical review of the commuting-diagonal map obstruction

I read the complete mathematical specification with SHA256
`5e303b044a614997766372a6c8eacad41d3d14cdeda1505439cbacc04c721673`.
Its local argument and its explicitly conditional same-original-slot
application are valid. This is a review of the author's argument, not a
claim that I independently originated the direct-sum/center idea. No finite
calibration, Lean theorem, H10 exclusion or production admission is accepted
by this mathematical review alone.

## Local linear algebra

For the displayed semisimple matrix `x=diag(1,1,0)`, the actual trace-zero
matrix space splits into its block-diagonal centralizer `W` and the
off-block space `N`. The map `ad_x` is zero on the former and the identity
on the latter. The block-diagonal space is a Lie subalgebra and is
isomorphic to `Mat2` by `A ↦ diag(A,tr A)`. Its Lie center is the scalar
line, which corresponds in characteristic two to `span{x}`.

If `[u,f(u)]=0` for all `u∈W`, the value at `x` puts `f(x)` in `W`.
Polarization at `x,u` puts `[x,f(u)]` in `N` and `[u,f(x)]` in `W` with
sum zero. Directness forces the second term to vanish for every `u`, so
`f(x)` belongs to `span{x}`. A codomain that does not contain `x` then
forces `f(x)=0`. This contradicts injectivity, without asserting that all
commuting-diagonal maps are zero. In particular, a finite kernel
calibration must retain nonzero maps that kill `x`.

The trace-pairing implication is justified: the annihilator of `sl3` in
the full matrix trace pairing is the scalar line, and that line meets
`sl3` trivially because `tr(I3)=1` in characteristic two. Thus vanishing
of the actual trace tensor against every first input forces the actual
commutator to vanish. Calibration should check the literal coordinate
Gram matrix rather than identify it with an unrelated coordinate dot
product.

## Conditional same-H application

The same ten full first columns of rank six have a four-dimensional
coefficient kernel. Each of the two displayed rank-four evaluation maps
has image in that kernel and therefore has exactly that image. Their
common kernel image defines one invertible map between the two physical
four-dimensional input spaces. This argument requires the same original
ten column labels; it does not justify replacing their restriction maps
by independently chosen codes.

On the stated H-only cross restriction, the graph of this one map turns
each product into the square of the same original middle evaluation.
Over `F2`, squaring equals evaluation. The original first zero-product
identity therefore kills the graph contraction, and trace
nondegeneracy gives the local commuting-diagonal condition above.

The local map obstruction extends to the displayed characteristic-two
matrix setup. The tensor-decomposition application uses `b²=b` and is
binary. It gives no tensor-rank assertion over extension fields. A
subsequent H10 application still has to derive the same H set, both zero
products, both restriction ranks, noncommutation of the two centers and
the original I/G cross vanishing. None of those hypotheses is supplied
by this local lemma.

The planned universal 32-variable system, all noncommuting semisimple
16-variable target systems, positive row-space certificates, trace Gram
calibration and full physical transports are appropriate separate finite
checks. They have not been executed or reviewed in this report.
