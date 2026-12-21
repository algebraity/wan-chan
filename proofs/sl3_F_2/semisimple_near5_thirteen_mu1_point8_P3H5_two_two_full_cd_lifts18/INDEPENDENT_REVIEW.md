# Independent review of the exact original full c,d lift families

The affine-family necessity is sound and complete in the nonzero-k
stratum. The independent audit passed in 18.337363 s. Every one of its
6,048 full sixteen-variable systems has rank ten and exactly 64 full
solutions, equal to the recorded coupled families. All 336 zero-k
contexts remain separate, with no c,d restriction from this rectangle.

The audit source [`independent_audit.py`](independent_audit.py) has SHA-256
`f881e4d256de566ddfc4d5f7aa8d1b69ead52687832aac30cac80fdd1831aacc`.
The frozen primary source and data are
`93df6c8b516e9d514830a9bdffffbed5d5363829858b663742bc34cda4ff27dc`
and `ed9c18d13791dd0f2e5a765c469cae166576e724bd5454996bb6da712e67a42c`.
All primary source, data and receipts were preserved.

## Original-factor and rectangle semantics

The inherited exact full AH3/BG7 form supplies one original common full
middle kernel v. The original P3 middle word is even. Its even-word map
to N/L is injective, so nonzero k=M_x(v) modulo S forces exactly two
original P slots active. Naming one P4, the other P2 and the inactive one
P3 is a permutation of original slots. All six choices are retained.
The full covectors c=C_P4 and d=A_P4 are the actual original factors;
no new lift is substituted. The corresponding original dual U2 differs
from the actual k by an element of L.

The whole physical Ann(S)×Ann(L) rectangle at middle v therefore has
exactly the original two P products remaining. H disappears through its
first factors, L through its third factors, and G through its full middle
factors. On this rectangle the exact equation is

`tau(a,v,b)=d(a)k(b)+k(a)c(b)+k(a)k(b)`.

The first and third spaces have dimensions five and six. The actual
rectangle has rank two; its row and column at x are k. With physical
pivots k(a0)=k(b0)=1 and t0=tau(a0,v,b0), setting epsilon=d(a0) gives
`c=tau(a0,v,-)+(epsilon+1)k mod L`. Substituting b0 then gives
`d=tau(-,v,b0)+(t0+epsilon)k mod S`. The two epsilon choices are coupled.
They cannot merge under free L/S corrections because k lies outside both
spaces. Conversely, the actual rank-two row space is spanned by k and
the a0 row: their x values are zero and one. This proves that the pivot
equations reconstruct the complete rectangle, so the formulas describe
all solutions, rather than a sufficient ansatz.

The free homogeneous differences are precisely `(l,s)` or
`(l+k,s+k)`, for l in L and s in S. The full point-one values are retained.
Alternation gives c(v)=0 if v annihilates L and d(v)=0 if v annihilates S.
Neither conclusion is imposed without its indicated full annihilator
condition. The restriction alpha=c on U is a consequence in this
nonzero-k stratum only; the zero-k forms stay independent.

## Independent completeness and provenance checks

For every context the audit independently formed all thirty literal
rectangle equations in the sixteen unknown full bits of c and d. Its
Gaussian solver did not use the proposed affine formulas. Every system
had coefficient rank ten, and its complete independently generated
64-element solution set matched the recorded affine family exactly.
All 387,072 resulting full pairs were checked against all thirty
equations, for 11,612,160 literal coefficient checks. The rank-two
rectangles, physical pivot memberships, coupled epsilon, original point
values and conditional v evaluations were separately checked.

All 6,384 S,v keys and all six original-slot permutations were covered.
The 336 zero-k rectangles were checked to be literally zero; no affine
family or alpha=c equation was imposed there. The independent dependency
traversal authenticated 411 pins, 218 JSON payload vertices and 1,147
full edges, with all legacy formats and ancillary provenance retained.
The subject verifier and graph resolver were not imported.

A separate scratch join with the reviewed full-cross domain confirmed
that its nonzero-k original c_W values already agree with the new full
families. All 3,264 common-v contexts survive that join: 360 zero-k
rank-five-cross contexts, and 2,904 nonzero-k contexts. The zero-k c_W
values remain unrestricted. This confirms compatibility and adds no new
cut; it is not an exclusion or a full algorithm.

Root replay, Lean composition and any production use remain separate.
No solver, CNF or holder action occurred. The certified global interval
remains 18–19 and no algebraic-closure rank conclusion is asserted.
