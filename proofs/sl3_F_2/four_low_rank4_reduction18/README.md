# Four-exception reduction: code19 needs five; code20 has two remaining orbits

For a selected family of an actual ordinary eighteen-term sl3(F2) decomposition:

* The classified code19 family must have at least FIVE physical rank-four inputs
  among its nineteen weight-six words.
* The classified code20 family already needs at least four such inputs. If there
  are exactly four, their code-input set belongs to one of TWO explicitly covered
  code-automorphism orbits, represented by {1,3,29,225} or {4,6,24,26}.

Under the no-flag-weight-six premise all these required rank-four inputs are
semisimple. No minimum-six premise on the other families is imposed. This is
a conditional code-class reduction; it does not prove a global rank-nineteen
bound or exclude either remaining code20 orbit.

## Complete four-exception normalization

Use the two canonical column families from triangle_free_min6_equivalence18.
Their weight-six sets Y have sizes19 and20 and nonzero parity covectors p=62
and120. Pull back all three inputs by the same selected-code isomorphism and
permute terms together. The resulting tensor S=sum_t q_t tensor b_t tensor c_t
is symmetric and alternating and has matrix rank at least four at every nonzero
input. Suppose at most four low inputs fail to have contraction rank six;
enlarge the exceptional set to a four-subset E of Y.

The frozen quad_cover.json lists an explicit invertible input map H and whole-
term coordinate permutation for EVERY3,876 code19 four-subset and EVERY4,845
code20 four-subset. It checks the codeword identity on all256 inputs and carries
E to a retained representative. Applying H simultaneously to all tensor inputs
preserves every stated rank/tensor property. There are78 code19 representatives
and35 code20 representatives. No physical GL8 enumeration or term-lex assumption
is made. The two unhandled code20 representatives are explicitly recorded rather
than implicitly treated as proved cases.

## Tight domains and independence

For every handled representative define

    H_t=span{y in Y minus E:q_t(y)=1}, D_t=Ann(H_t), W=ker(p).

Every retained slice has rank six and exactly six active terms. Its tight
alternating matrix decomposition forces each active b_t,c_t to annihilate its
input y. Thus b_t,c_t belong D_t. Every handled slot remains active at some
retained input. Both opposite active column matrices there have rank six, and
b_t=c_t would contradict the alternating diagonal by isolating its B column.
Therefore every handled slot pair is nonzero and independent. All D_t contain p.

Polarize S(x,z,z)=0 with x in the FULL first-input space and z in W. This gives
sum_t q_t tensor Omega_t=0, where Omega_t is the alternating product of the two
opposite restricted factors. Expand Omega_t in the wedge basis of D_t/span(p).
In all78 code19 and33 handled code20 cases the resulting full392-row polar map
is injective. Direct XOR row certificates isolate every coefficient, forcing
Omega_t=0. The independent full pair plane therefore intersects Ann(W)=span(p)
and contains p. This argument allows domains larger than dimension two.

## Exhaustive diagonal patterns and a necessary linear relaxation

The product b_t(z)c_t(z) on W is now a linear quotient form w_t in D_t/span(p).
The diagonal-zero identity gives sum_t q_t tensor w_t=0. Expand in explicit
quotient bases. Checked RREF equations and a kernel basis cover every coefficient
pattern, including a direct bijection from kernel vectors to the free-coordinate
choices. There are835 nonzero patterns across the111 handled cases.

The zero pattern has p in one opposite factor at every slot, giving each first-
mode contraction rank at most two. For a nonzero product pattern choose its
forced representative v_t at each nonzero-product slot. There the opposite pair
is v_t+epsilon_t p, v_t+(epsilon_t+1)p and contributes

    q_t tensor v_t tensor (v_t+p)
       +epsilon_t q_t tensor (p tensor v_t+v_t tensor p).

At a zero-product slot, one factor equals p and the other belongs D_t. Permit
the whole linear space q_t tensor (p tensor D_t+D_t tensor p), including vectors
that are not rank-one. Its quotient-basis generators in both orientations and
q_t tensor p tensor p include every actual possible contribution. This is a
necessary relaxation, never an extra restriction on the factor choices.

All actual tensors with this product pattern therefore lie in a generated
affine tensor space S0+sum_j theta_j G_j. Symmetry under the two generating
transpositions and zero repeated-input entries give1088 necessary scalar
linear equations. The static data replays either an XOR contradiction0=1 or64
XOR consequences determining every contraction entry at nonzero input31.
Every latter contraction has an explicit row span of dimension at most two.
Thus every835 handled pattern contradicts symmetry/alternation or the actual
nonzero contraction rank floor four. No completeness claim about an external
Gaussian solver is required: every used scalar consequence is explicitly checked.

## Why the two remaining code20 cases are genuinely separate

For E={1,3,29,225}, slots2 and5 are inactive at EVERY retained tight input.
Their domains become the full eight-dimensional space, and their opposite pair
independence cannot be inferred from retained tightness. The other sixteen
slots have dimension-three domains sharing span(p,1). The polar map also has
a nonzero kernel. The handled proof does not apply to this case.

For E={4,6,24,26}, all slots remain tight-active, but the polar map has a
one-dimensional kernel. Nonzero opposite wedges may survive; assuming that
all pair planes contain p would be an unjustified extra restriction. This
second exceptional set is an affine four-point zero-sum subset of the regular
low-input orbit. Its full analysis remains open.

All other code20 four-subsets transport to one of the33 proved representatives.
If exactly four rank-four low inputs occur, the exceptional set must therefore
belong to one of the two remaining orbits. The previous three-exception theorem
excludes fewer than four. For code19 every four-subset is handled, so its number
of rank-four low inputs is at least five.

## Frozen replay and scope

verify.py checks all8,721 quad transports and2,232,576 codeword identities,
retained slot activations and domains, polar injectivity certificates, complete
diagonal coefficient patterns and all affine scalar certificates. Unhandled
cases and their domains are retained explicitly in data.json. It uses no solver
and modifies no earlier frozen proof data.

The canonical code families, actual tensor symmetry/alternation and nonzero
contraction rank floor are inherited premises. A universal triangle-free/minimum-
six application additionally requires the separate complete classification.
Under the minimum-six/no-flag-six reduction, code19 requires at least five
semisimple low inputs, while a code20 family with exactly four is confined to
the two stated code-input orbits. General flag/semisimple point weights4/5/6
remain open. This package awaits independent review and Lean composition;
the certified global rank interval stays18–19.
