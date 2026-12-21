# One actual representative for the42 unordered host and semisimple sets

Every configuration in the complete
[physical host cover](../code20_special_quad_hosts18/README.md) transports by
an explicit actual tensor automorphism to

    z=1,
    U=span(1,2,32,64,24,128),
    E={72,74,200,203}.

The cover is for the physical pair(U,E as an unordered set). It does not
classify full GL8 selected-code identifications, factor assignments, or
ordered exceptional-input labelings. No tensor-rank or branch exclusion is
claimed here. However, the dimension of the union or intersection of the
four contraction row spaces is unchanged when those four points are permuted.
Such simultaneous-congruence invariants may therefore be checked at this one
representative without a code-automorphism S4 premise.

## Explicit actual tensor transport

The verifier enumerates the168 invertible binary3x3 matrices P, together with
the optional transpose action, and constructs336 eight-coordinate linear maps
X maps to P X P^-1 or P X^T P^-1. Each P inverse and each eight-dimensional
map inverse is checked explicitly. These are actual matrix actions, rather
than arbitrary GL8 normalizations.

For each of the42 literal physical configurations, the data gives an action
carrying the representative to it and the inverse action carrying it back.
It records the inverse eight-input images, the induced invertible six-by-six
coordinate map from its chosen U basis to the displayed canonical U basis,
and the permutation of its four exceptional points. The z vector, complete
U point set and E point set are checked under every action.

Every retained action preserves all512 actual trace-bracket tensor coefficients,
checked from direct3x3 matrices, with21504 checks overall. An additional9072
restricted tensor coefficient checks verifies the corresponding U transport.
Thus contraction ranks and simultaneous row-space dimensions are preserved.
No claim that the constructed336 actions exhaust every abstract tensor
automorphism is needed; explicit coverage of all42 configurations suffices.

## Replay and limits

[verify.py](verify.py) reads the pinned complete host data, constructs every
action directly, and writes [data.json](data.json) with42 literal transport
witnesses and [verification.json](verification.json). It invokes no solver
and modifies no frozen host or tensor data. This is a binary finite cover
awaiting independent review and Lean composition. The ordinary tensor interval
remains18–19.
