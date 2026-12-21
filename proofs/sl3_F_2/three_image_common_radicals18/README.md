# Common radicals replace the three binary image leaves

All twelve arrangements in the
[retained-tight minor package](../six_low_rankone_minor_obstruction18/README.md)
are impossible over any characteristic-two field under its fixed binary
first-factor and contraction-rank premises. Nine cases already had direct
radical identities. This supplement replaces the other three finite binary
image leaves by a common radical of their entire homogeneous parameter
spaces. No extension-field classification or global rank bound follows.

Let the field be K. The parent proof's domain and unit-pivot elimination
arguments cover every scalar solution over K. Its ordinary minor XORs
produce squares of binary linear forms; Frobenius injectivity forces those
linear forms to vanish. Repeated elimination therefore expresses the
coefficient vector as a K-linear combination of the parent's final kernel
vectors. This step uses no Boolean identity or binary enumeration.

Apply the tensor map to each final kernel vector. For Code19 with omitted
inputs {1,6,11,12,18,21}, the certificate lists six independent binary
vectors annihilated by every row of every resulting tensor's contraction
at x=31. For Code20 with either omitted set {1,3,4,6,29,225} or
{1,3,4,29,44,225}, the same assertion holds at x=254 with its listed common
radical basis. The verifier checks all 129 final parameter generators and
all 6,192 radical entries directly from the ordered slot tensor generators.
It does not use the parent's finite image enumeration.

By linearity, the same six vectors annihilate the contraction of every
K-linear combination. Their binary independence persists over K: unit
pivots in binary Gaussian elimination remain units in characteristic two.
Thus each putative tensor has a contraction at this fixed nonzero input
of rank at most 8-6=2. This contradicts the stipulated minimum-four
contraction rank. The omitted inputs themselves need no rank assumption.

The supplement depends on the frozen parent data and the independently
reviewed homogeneous minor chain; their hashes are in `data.json`.
Replay that chain with its independent audit and then run this directory's
`verify.py`. The supplied common-radical vectors are finite certificates
of linear identities, valid over every characteristic-two field. Lean
composition is pending, and no production packet is admitted. The
certified ordinary tensor rank over F2 remains 18–19.
