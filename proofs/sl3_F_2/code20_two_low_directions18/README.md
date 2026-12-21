# Code20 also requires at least two physical rank-four low inputs

A selected factor family with the classified code having twenty weight-six
words cannot have just one physical rank-four input among those words.
At least TWO are required in any actual ordinary eighteen-term decomposition.
If no flag input has selected weight six, both required inputs are semisimple.
Together with `code19_two_low_directions18`, this refines all four odd
semisimple anchor branches. It does not exclude those branches entirely or
prove rank nineteen. No other family's minimum distance is assumed.

The argument uses the actual nonzero contraction rank floor four, symmetry,
alternation, and the two-orbit code-point cover. All new finite facts are
explicit linear certificates; no solver or catalogue premise is used.

## Canonical code and one-exception domains

The canonical columns are

    q=[39,83,121,159,235,1,110,182,218,2,28,4,8,16,224,32,64,128].

Their parity covector is p=120. Pull back all three tensor inputs through
one invertible selected-code identification and permute terms together.
The resulting tensor is S=sum_t q_t tensor b_t tensor c_t, symmetric and
alternating, with every nonzero contraction rank at least four.

If at most one weight-six input u fails to have rank six, the complete code
point cover takes it to u=1 or u=4; if there is no exception, choose u=4.
For every slot let D_t annihilate the span of its active weight-six inputs
OTHER THAN u. Tightness at all these retained inputs forces b_t,c_t into
D_t. Every slot remains active at some retained input, so the opposite
pair is independent by the rank-six tight alternating slice argument.

For u=4, all D_t are UNCHANGED from the earlier code20 intrinsic proof:
there are sixteen dimension-two domains and the same two dimension-four
domains at slots2 and5. All original domain/pair hypotheses still hold;
the independently checked intrinsic code20 obstruction applies directly.
The finite data checks the domain equality and retained slot activations,
rather than presuming a theorem requiring rank six at the removed input.

For u=1, the four domains at slots0,1,3,4 have dimension three. The two
exceptional domains at slots2 and5 have dimension five. All other domains
have dimension two. All contain p. The enlarged selected columns have
exactly one relation:

    q0+q1+q3+q4=0.

Slots2 and5 are independently isolatable in their full first-input space.

## Polarization still makes every pair plane contain p

Put W=ker(p). Polarizing S(x,z,z)=0 for z in W gives

    sum_t q_t tensor Omega_t=0,
    Omega_t=b_t|W tensor c_t|W + c_t|W tensor b_t|W.

The dimension-two terms vanish because their full pair plane contains p.
Explicit full-input isolators for the enlarged selected columns imply

    Omega2=Omega5=0,
    Omega0=Omega1=Omega3=Omega4.

On W the two domain spans at slots0 and1 are

    span(1|W,138|W), span(1|W,134|W),

respectively. Each is two-dimensional, and each possible alternating
pair product is a multiple of its single nonzero wedge. Those two wedges
are different nonzero vectors (explicit seven-by-seven entries are given
in data.json). Over F2 their one-dimensional spans intersect only in zero.
Therefore Omega0=Omega1=0, and consequently ALL enlarged Omega_t vanish.

Each full b_t,c_t pair is independent. Its restrictions to W are dependent,
so its two-dimensional plane meets Ann(W)=span(p) nontrivially. Thus EVERY
pair plane contains p, including the two dimension-five domains. No actual
opposite factor is silently permitted to be zero or dependent.

## The expanded diagonal system has exactly four possible patterns

For a pair plane containing p, its product on W is either zero or one
nonzero quotient representative v_t|W. Expand that product in an explicit
basis of D_t/span(p). The alternating diagonal equation is

    sum_t q_t tensor w_t=0.

There are28 scalar coefficients. The56 binary source rows have rank26;
explicit XOR row certificates and two kernel vectors K0,K1 give the complete
solution space. It has four patterns:

* all w_t=0;
* w_t=1|W at slots0,1,3,4, and zero elsewhere;
* all w_t nonzero, with representatives
  [138,134,172,50,62,172,187,27,15,175,177,169,165,189,53,141,149,45];
* the previous representatives with1 added at slots0,1,3,4.

These are exhaustive coefficient patterns, not sampled pair assignments.
The first pattern means every tensor term has p in an opposite factor,
so each first-mode matrix slice has rank at most two.

For the second pattern, the four nonzero-product slots have the SAME
pair plane span(p,1). Their tensor contributions can be written as a
common base q_t tensor 1 tensor (1+p), plus switches with p in an opposite
factor. The common base sum vanishes because q0+q1+q3+q4=0. All other slots
already have p in an opposite factor. Thus this pattern also gives every
first-mode slice rank at most two. Both contradict the rank floor four.

## The two all-nonzero patterns are impossible

For either all-nonzero pattern, every pair is

    b_t=v_t+epsilon_t p, c_t=v_t+(epsilon_t+1)p.

The tensor is therefore affine in eighteen epsilon bits, exactly as in the
previous intrinsic proofs. For the third pattern, seventeen checked XOR
row combinations of necessary symmetry/diagonal equations determine the
switches up to complement. Both assignments produce the same512 tensor
coefficients. Its contraction at nonzero input31 has rows

    [0,0,0,0,0,192,160,96],

spanned by96 and160, so it has rank at most two. For the fourth pattern,
a directly replayed XOR combination of necessary equations gives0=1.
No tensor in that affine switch family is symmetric and alternating.

These contradictions exclude the u=1 case. Together with the unchanged
u=4 domain obstruction and the complete two-orbit code-point cover, this
proves that every actual code20 family has at least two rank-four low inputs.

## Exact scope and verification

[verify.py](verify.py) reconstructs the one-exception domains, certifies the
selected-column isolators and polar wedge entries, checks the complete
28-variable kernel by RREF row combinations, and replays both switch-system
certificates. For u=4 it checks equality with the frozen previous domains
and records that proof's exact SHA256. The new data is separate; all earlier
proof files remain unchanged.

All code automorphism, actual tensor rank, and intrinsic code20 premises
are explicitly inherited. Formal composition and any new production
constraints belong to Agents3 and1. Neither minimum six for every family
nor a global rank-nineteen lower bound is asserted here.
