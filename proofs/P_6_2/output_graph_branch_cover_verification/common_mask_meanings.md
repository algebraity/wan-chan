# Actual meanings of the common cached masks

This supplies the common-table semantics used by the [descriptor checker](descriptor_authentication.md). All finite equalities below must be kernel checked. Native table generation, byte hashes and source agreement are reproduction evidence rather than mathematical premises.

Work in the actual packed eleven-bit covector space. Its 2,048 positions are indexed by `v=0,...,2047`, and XOR is actual field addition. Let `R(v)` be the lower color already bound to the actual inverse-minor certificate. A natural number mask represents the positions at which its `testBit` is true. Let `Full=2^2048-1`, whose bit is true at every in-range position.

## Basic colors and group masks

Check `R(v)<=6` at every actual position. For each `b=0,...,6`, check every bit of the saved color mask `C_b` satisfies

\[
v\in C_b\quad\Longleftrightarrow\quad R(v)\leq b.
\]

For each of the six checked actual linear group actions `g`, check the two saved masks have the meanings

\[
v\in N_g\quad\Longleftrightarrow\quad v\leq g(v),
\qquad
g\in\operatorname{Fix}(v)\quad\Longleftrightarrow\quad g(v)=v.
\]

The order is the ordinary unsigned order of actual packed words. The action and `R` must refer to the same checked packed decoding and group as the six-map normalization theorem.

For each of the 64 possible stabilizer bitmasks `s`, check its saved normalization mask equals the bitwise intersection of `N_g` over its indicated group bits, starting with `Full`. An empty intersection is therefore `Full`. The bitwise-AND membership identity gives

\[
v\in N_s\quad\Longleftrightarrow\quad
\text{for every indicated }g,\ v\leq g(v).
\]

This statement uses the indicated set only; the separately proved path invariant supplies its exact stabilizer meaning when a node uses it.

## Translated color masks

For `b=0,...,5`, the saved translated table supplies a mask `T_(b,u)` for every actual eleven-bit `u`. Check

\[
T_{b,0}=C_b,
\qquad
T_{b,u}=\operatorname{toggle}_k(T_{b,u\mathbin{\mathrm{xor}}2^k})
\quad(u>0,\ k=\lfloor\log_2u\rfloor).
\]

The previously checked toggle masks and half-block swap theorem say

\[
v\in\operatorname{toggle}_k(M)
\quad\Longleftrightarrow\quad
v\mathbin{\mathrm{xor}}2^k\in M.
\]

For `u>0`, removing its highest set bit gives an actual word strictly below `u`. Strong induction on `u`, the base-color meaning and XOR associativity therefore prove

\[
v\in T_{b,u}\quad\Longleftrightarrow\quad
R(v\mathbin{\mathrm{xor}}u)\leq b.
\]

All 12,288 saved translated masks are covered by these checked recurrences. No pointwise native rank computation is needed for a translated table entry.

For an arbitrary natural bound `b>=6`, return `Full` for both ordinary and translated color masks. The checked universal upper color bound `R<=6` proves both meanings immediately. For smaller bounds, return the corresponding saved mask. Thus saturation is valid for every natural weight bound, including values above six; it does not truncate a large bound to a different small color.

## Pooled dependency masks

For each projected-span pool index `i`, let `S_i` be its 256-bit projected membership mask and `D_i` its saved full dependency mask. Check `D_i=fiberMask(S_i)`. The already proved dilation/fiber theorem gives

\[
v\in D_i\quad\Longleftrightarrow\quad
\lfloor v/8\rfloor\in S_i.
\]

The constant-pool getters may return zero beyond their checked table bounds; if both defaults are zero, the same equality holds there. Node predicates still require each used pool index to be in range. The projected-span and fixed-map transition checks, initialized at the root, give these cached sets their actual along-path meanings as specified in the [cached-mask proof](cached_masks.md).

## Descriptor consequence

Instantiate the descriptor mask system with these ordinary colors, translated colors, normalization masks and dependency masks. Each supplied meaning is now an actual equivalence on every in-range covector and every natural bound. The non-evaluation mask `Full XOR 255` contains exactly the words `v>=8`. Bitwise intersection therefore computes precisely the descriptor survivor predicate. Its checked inclusion in the actual child-candidate mask proves that every semantic survivor is a saved child candidate.

Per-node prefix, selected-test, true-weight, edge and cache bindings are still required. Once those bindings and all descriptor inclusions are accepted, the generic conditional postorder theorem refutes every normalized representative embedding. This common-table argument establishes a verification component; exhaustive syndrome coverage, representative code transport and the final tensor-rank endpoint remain separate requirements.
