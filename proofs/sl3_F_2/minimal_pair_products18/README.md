# Pair-product independence in a minimal eighteen-term decomposition

Once the independently certified lower bound `rank(T)>=18` is assumed, every 18-term decomposition has linearly independent pair products in each of its three pairs of modes. In particular **two different terms cannot agree in both factors of any two modes**. The latter yields 459 inexpensive pair inequalities for the full raw 18-term tensor encoding.

This is a minimality consequence, not a new lower-bound premise. The actual unconditional lower18 is already proved and admitted through [minimal_factors18](../minimal_factors18/README.md) and its formal model. Pair-distinction is not admitted by this proof directory; Agent1 owns its prospective emitter and production admission after Agent3 checks the mathematical and encoding links. The global certified interval remains 18–19.

## Arbitrary-field proof

Let K be a field and suppose

`T=sum_(t=1)^18 a_t⊗b_t⊗c_t`.

Assume `rank(T)>=18`. If the pair products `p_t=b_t⊗c_t` had a nontrivial linear relation `sum lambda_t p_t=0`, choose s with `lambda_s!=0`. Then

`p_s=-sum_(t!=s) (lambda_t/lambda_s) p_t`.

Substitution and bilinearity give

`T=sum_(t!=s) (a_t-(lambda_t/lambda_s)a_s)⊗b_t⊗c_t`.

There are only seventeen simple tensors, some possibly zero, so `rank(T)<=17`, a contradiction. The two other pair families have the same proof after exchanging tensor modes. No symmetry, characteristic, nonzero-factor, distinctness, or conciseness hypothesis enters. Independence itself supplies nonzero and distinct pair products.

For the proposed inexpensive corollary even this linear-relation argument can be shortened: if `b_s=b_t` and `c_s=c_t`, replace the two terms by `(a_s+a_t)⊗b_s⊗c_s`. This gives a decomposition with seventeen terms over every field, contrary to the lower bound. The conclusion permits equal factors in one mode; only simultaneous equality in two modes is prohibited.

Over F2, a product of two nonzero factors has a unique ordered factorization, so pair-product inequality and ordered-pair inequality coincide. The proposed packet needs only the direct ordered-pair inequality proof and does not depend on this uniqueness observation.

## Raw-bit semantics and deterministic layout

The existing tensor encoder has eight raw binary coordinates per factor, in term-major, then mode-major order. Its DIMACS variable for term t, mode m, bit i is `24*t+8*m+i+1`. The third factor is the trace-coordinate covector; the Gram change of coordinates from output factors is invertible, so equality is preserved.

For every term pair s<t and mode m, introduce the eight bits

`d_(s,t,m,i)=raw_(s,m,i) XOR raw_(t,m,i)`.

There are `C(18,2)*3*8=3672` such XOR outputs. For each of the three mode pairs `(0,1),(0,2),(1,2)`, impose the positive clause consisting of the sixteen corresponding difference outputs. It is true exactly when the two terms do not agree in both selected factors. There are `C(18,2)*3=459` such clauses.

The XOR outputs are shared between the two mode-pair clauses that use that single mode. With the usual four-clause equivalence for every XOR, the tail has 14,688 XOR clauses and 459 positive clauses, totaling 15,147, with 3,672 new variables. The data fixes the term-pair/mode/bit iteration order and zero-based tail offsets. Agent1 must choose the actual prefix boundary after the currently admitted packets; this file does not allocate live variables or alter a production CNF.

For any actual 18-term decomposition, sorting the whole terms only permutes pair products and preserves all inequalities. Extend the existing satisfying raw assignment with the intended XOR values. The four-clause gates and each positive pair clause are satisfied. Thus these requirements preserve every actual decomposition once lower18 and the base raw-model semantics are composed.

The stronger all-pair-product independence is recorded for analytic use. An existential left-inverse encoding of the full 18-by-64 product map would be substantially larger and is not part of this proposed packet.

## Exact finite controls and scope

`verify.py` checks the deterministic 459-clause indexing, all four binary inputs of each XOR truth table, and genuine saved 19/20-term algorithms in all three mode pairs. Every control's full 512 actual tensor coefficients are reconstructed. The control audit also reports its full pair-product ranks: a dependence in a genuine 19-term witness would directly supply a new rank18 construction, so it must not be silently discarded. These controls are not themselves 18-term algorithms and do not establish the minimality theorem; they validate the coordinate and pair logic while preserving genuine upper bounds.

`data.json` pins the already admitted minimal-factor/lower-bound linkage and the control sources. `verification.json` records the static proof and indexing replay. The generic argument applies over any field with the stated rank lower bound; no global algebraic-closure lower bound is inferred from the binary lower18.
