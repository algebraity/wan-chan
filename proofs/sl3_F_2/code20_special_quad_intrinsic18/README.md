# The distinguished code20 domains alone force a contraction below rank four

The distinguished code20 exact-four branch is impossible for ANY physical
types of its exceptional inputs. This closes the84 mixed two-flag/two-semisimple
configurations that survived the restricted matrix-completion test. Combined
with the complete reviewed quad reduction and the regular-quad obstruction,
each actual eighteen-term factor family equivalent to canonical code20 needs
at least FIVE rank-four weight-six inputs. Code19 already has that conditional
lower count. No minimum-six premise is assumed for the other families, and no
global minimum-six or rank-nineteen theorem is claimed.

The proof needs only tight-domain consequences and alternation. The earlier
hook shape, nonzero scalar, exact product coefficients, physical host cover,
flag slack-line lemma and factor-lift enumeration are unnecessary. It even
applies to the broader linear relaxation allowing arbitrary matrices in each
opposite slot domain tensor product.

## Selected factors and retained tight inputs

Use the canonical eighteen code20 covectors q_t in data.json. Set

    E0={1,3,29,225}, p=120, l=1,
    U=ker(p) intersect ker(l), z=1+3+29+225=254,
    HB=[4,2,40,30,100,254].

Let Y0 be the sixteen selected weight-six inputs outside E0. Assume every
input in Y0 has contraction rank six, or all but at most ONE do. At a rank-six
contraction with exactly six active summands, both active opposite families
annihilate the radical; in particular they evaluate to zero at the contracted
input itself. Thus each opposite factor c_t annihilates every retained input
y in Y0 with q_t(y)=1. Equivalently c_t belongs to the annihilator D_t of the
span of those inputs. The same holds for b_t, although this proof only needs c.

From the displayed canonical factors, those domains have dimension three
at sixteen regular slots, and are the full space at slots2,5. Omitting ANY
one input of Y0 leaves every domain unchanged. The complete288 one-omission
span/domain checks are inherited from
[the regular-low parity package](../code20_regular_low_parity18/README.md),
and independently replayed here. No omitted contraction is assumed tight.
No assumption at all is made about the actual ranks of the four E0 inputs.

## A five-dimensional coefficient identity

Let a be the first coordinate functional in basis HB. For every regular slot,
the image of D_t under restriction to U is the line with nonzero generator

    r_t = q_t restricted to U + a.

The two free selected factors q2=121 and q5=1 vanish on U. Also

    q_t(z)=1 at every regular slot,
    q2(z)=q5(z)=0.

Define the five-dimensional subspace

    K=ker(a) inside U = span(2,40,30,100,254).

For w in K, every permitted c_t at a regular slot has
c_t(w)=gamma_t q_t(w), with gamma_t in F2, including gamma_t=0. Consequently

    q_t(z)c_t(w)=q_t(w)c_t(w)

at every slot. At a regular slot this follows from q_t(z)=1 and
q_t(w)^2=q_t(w). At a free slot both selected evaluations are zero, regardless
of the opposite factor. No product-coefficient normalization is used.

There is an even more direct way to verify the identity on the displayed
basis of K: whenever q_t(z) differs from q_t(w), the finite table explicitly
expresses w as an XOR of retained active inputs at slot t. Therefore c_t(w)=0.
There are exactly32 such(slot,basis-vector) conditions. Explicit span witnesses
are supplied for the full retained set and for every one of its16 one-input
omissions. This formulation does not require quotient coordinates.

## Alternation forces K into the z radical

Write the ordinary decomposition in the canonical pulled-back coordinates as

    S(x,v,w)=sum_t q_t(x)b_t(v)c_t(w).

The preceding termwise identity gives, for every basis vector w of K and
arbitrary v,

    S(z,v,w)=S(w,v,w)=0.

The last equality is alternation of the actual trace-bracket tensor and its
invertible linear pullbacks. By linearity, S(z,v,w)=0 for every w in K. Thus
the contraction at nonzero z has a radical containing five independent
vectors. Its eight-by-eight matrix has rank at most THREE. Every nonzero
actual sl3(F2) contraction has rank at least FOUR, and input isomorphisms
preserve that rank. This is the contradiction. Evenness of alternating rank
would sharpen the upper bound to two, but is not needed.

All original opposite factors may be zero or repeated. The two free slots
have arbitrary full opposite factors, and no full-rank premise is used for
either free pair. The identity also holds on every elementary matrix
b tensor c with c in D_t, hence on the full domain tensor-product relaxation.

## Consequences and exact scope

Actual nonzero contraction ranks are four or six. If at most one of the
sixteen Y0 inputs has rank four, the others are tight rank-six inputs and
their unchanged domains give the contradiction. Therefore EVERY actual
selected code20 family requires at least TWO rank-four weight-six inputs in
its sixteen-point orbit Y0, independently of what occurs at E0.

In particular the distinguished exact-four set E0 is impossible for every
FLAG/SEM mixture. The prior complete quad cover leaves only E0 and
{4,6,24,26}; the latter is already excluded by its separate intrinsic linear
certificate. Code20 therefore needs at least five rank-four low inputs in
total. E0 plus a single extra regular rank-four input is also excluded directly.
Other configurations with five or more low exceptions remain open. These are
conditional code statements, not a universal lower bound of nineteen.

## Replay and formal status

[verify.py](verify.py) leaves every inherited frozen file unchanged. It checks
all3200 scalar identities over ALL permitted opposite-domain elements,
including zero and both full free domains; all32 base and512 one-omission
span witnesses; the five independent radical vectors; and the actual rank
floor from255 direct packed3x3 trace-bracket contractions.

For a compact alternative formal bridge, data.json also has40 exact XOR
certificates from the frozen1088 symmetry/alternation equations of the272-
variable domain-matrix relaxation. They force each of the8-by-5 entries
S(z,e_i,w_j) to zero. The proof can use either those row identities or the
short generic termwise span argument above. No Gaussian completeness or
solver result is assumed.

Independent review and Lean composition are requested from Agents4 and3;
Agent1 owns production admission and rank-result reporting. The certified
ordinary interval remains18–19.
