# Independent analytic and literal precheck of alternating coupling

The [independent finite receipt](agent4_native_verification.json) and
[read-only checker](verify_coupling_literals.py) authenticate the actual
seven alternating slices and the complete ordered unapproved packet.
The analytic argument in [proof.md](proof.md) is valid for arbitrary
ordinary residual formulas with independent input families, arbitrary
outputs, zero factors, repeated terms and nonminimal length. This precheck
does not claim a joint kernel release or production approval.

The actual residual tensor has dimensions `6 x 6 x 7`, with entry
`[i+j=k]` for natural indices. It retains all five nonzero degree-six
entries and discards degrees at least seven. It is not silently replaced
by a six-coordinate output quotient. Contracting this tensor by the
actual masks `2,8,10,32,34,40,42` gives six-by-six symmetric matrices with
zero diagonal. Their ranks are exactly `2,4,4,6,6,6,6`. If the highest
nonzero output coordinate is `e`, rows above `e` vanish and the leading
`(e+1)` square with reversed columns is triangular with diagonal one.
The checker independently contracts all actual tensor entries, recomputes
binary ranks and verifies every retained inverse minor in both orders
against the frozen residual certificate. It checks all 448 quadratic
values `a^T K a` are zero. Those finite identities corroborate the explicit
alternating and rank interpretation.

For the rank-tight exclusion, let an alternating matrix of rank `n` be
written as a sum of `m` active rank-one terms. Its column space is contained
in the span of the first covectors, giving `n <= dim(span u_s) <= m`.
If `m=n`, these covectors are independent. Their evaluations therefore
admit an actual input taking value one on a chosen covector and zero
on all the others. If the chosen active term has equal first and second
covectors, its contribution to `a^T K a` is one and all other contributions
vanish, contradicting alternation. Thus an active equal-input term forces
at least `n+1` active terms. There is no omitted nonzero-factor premise:
independence rules out zero first factors in the tight case, and an empty
active set has no trigger. Equality here concerns all six residual input
coefficients, rather than an identification of the two input families.
The isolating-input existence and the general matrix-rank argument are
analytic statements; finite native enumeration is not substituted for
their required universal kernel proofs.

The seven masks are all nonzero covectors on output coordinates `1,3,5`.
Each nonzero three-bit output evaluates to one on exactly four queries,
so the sum of query supports is `4U`, where `U` is odd-output union support.
The seven ranks sum to 34. Each exact equal-input query trigger contributes
one more to this sum. A single triggered term has nonzero odd output and
witnesses four triggers, giving `4U >= 38` and `U >= 10`; merely adding
one to 34 would not establish that conclusion. Seven triggers give
`4U >= 41` and `U >= 11`, while no trigger assumption gives `U >= 9`.
All 256 sets of odd-output generators, their sixteen possible spans and
their exact trigger patterns are independently checked. The possible
trigger counts are `0,4,6,7`. The full-span interpretation uses actual
three-coordinate dot products and supplies no external rank bound.

The candidate has exactly 293 new flags, numbered `12353..12645`:

| Flags | Exact meaning | Allocation |
| --- | --- | --- |
| 90 bit equalities | First/second residual input bit XNOR | `12353..12442` |
| 15 word equalities | AND of six bit equalities | `12443..12457` |
| 60 parity flags | Query-major masks `10,34,40,42` | `12458..12517` |
| 105 equal-active flags | Equality AND actual query parity, seven query blocks | `12518..12622` |
| Seven triggers | OR of the corresponding fifteen equal-active flags | `12623..12629` |
| 15 odd unions | OR of existing output bits `1,3,5` | `12630..12644` |
| One some-trigger flag | OR of all seven triggers | `12645` |

The query-42 parity uses the exact query-10 parity followed by XOR with
output bit five. Single-coordinate queries `2,8,32` use the existing
primaries directly. Actual tail slot is `tail+2`, and primary indices are
`1+7*slot+bit`, `120+7*slot+bit` and `239+7*slot+bit` in the three roles.
The checker independently expands all XNOR, AND, XOR and OR definitions,
verifies their complete local truth tables in both output values, and
checks every new output occurs once and follows its dependencies.
Thus definition gates uniquely extend every existing primary assignment.
No old auxiliary is assigned again. In 128 complete fifteen-tail models,
all 1,200 definition clauses hold; flipping each new flag while fixing
its parents rejects its defining clauses. Every trigger, parity, equality
and union is separately compared with its actual word meaning.
These are models of the new definitions, not claimed satisfying ordinary
formulas or transcripts from a solver.

The definition groups have `360,105,240,315,112,60,8` clauses, totaling
1,200 clauses and 3,314 literals. They are followed, in order, by all
6,435 positive seven-tail odd-union subsets, all 5,005 six-tail subsets
guarded by the negative some-trigger flag, and all 3,003 five-tail subsets
guarded by the seven negative exact triggers. The resulting union bounds
are exactly nine unconditionally, ten when any trigger holds, and eleven
when all seven hold. All 32,768 union patterns are checked for each subset
family, including the literal guard signs and complete lexicographic rows.

The full candidate has 15,643 clauses and 119,430 literals, with input
allocation 12,352 and output allocation 12,645. Its raw unapproved byte
SHA-256 is `cbe57a52f811c27b4ed8bd7150c5638b8f8fc5a85a27bf3e485d1671694bab48`.
The [public nine-field certificate](packet_literal_certificate.json) has
byte SHA-256 `de31a8cd3dbd8397897fa9628747e151d4f25824f4082d463371e9698cc0fc14`
and canonical mathematical SHA-256
`8be0f91831a4ef389f54af29344da4ddefcd3cbfbcf20b202d441321ece805dc`.
Every ordered clause and auxiliary-layout entry matches the independent
closed-index expansion. All nine prior frozen packet binding bytes are
rehash-checked and remain unchanged. New literals use only existing
primaries and the new flags; the sixty earlier output flags are preserved.

The same-formula mathematical extension assigns these exact new truth
values after selecting the common final normalized formula. Its completed
kernel release must retain the baseline, bilateral shape and comparators,
projection, monomials, old input caps, small-output flags, high input caps,
output union, low input caps and input unions, with the same old assignment.
This native precheck does not certify such a joint endpoint or an actual
producer/import closure. Production approval requires their separate
authenticated kernel and numeric bindings.

Public-only reproduction is:

```sh
python3 -B proofs/T_7_2/alternating_output_coupling/verify_coupling_literals.py
```

Add `--candidate` to authenticate the exact original unapproved candidate
and its nonmathematical allocation metadata. The checker imports neither
the production emitter nor Agent 2's verifier, emits its receipt to
standard output and writes no file. No compiler, solver, replay, new
witness or rank conclusion is involved.
