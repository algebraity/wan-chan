# Compact exact prefix-dependent support scopes

Status: complete analytic scope implication and exact finite-table equivalence, with a simultaneous Boolean extension retaining all previous states. Formal verification and exact emitted-literal binding are required for certified use. The full actual inverse-minor foundation remains unchanged.

The [complete prefix-dependent theorem](../complete_prefix_conditional_output_support/proof.md) proves, for every actual nonzero quotient mask \(q\) and every three-bit prefix evaluation word \(t\),

\[
\bigl(a_0(q),a_1(q),a_2(q)\bigr)=\operatorname{bits}(t)
\quad\Longrightarrow\quad W(q)\geq R(q,t).
\]

Its unchanged certificate supplies actual inverse minors for all 2,040 records. The original quotient-output support packet also proves \(W(q)\geq L_q\). The [one-bit conditional packet](../all_prefix_conditional_output_support/proof.md) retains 342 separate necessary scopes. The result here preserves every one of those scopes and every previous primary, parity flag and auxiliary state, and adds only 635 further necessary scopes.

## Finite partial-prefix conditions

The [compact certificate](certificate.json) lists 977 records \((q,m,v,r)\). A mask \(m\in\{1,\ldots,7\}\) specifies one, two or three of the prefix evaluation bits. The value \(v\) has no nonzero bits outside \(m\). Define its complete compatible-word set

\[
T(m,v)=\{t\in\{0,\ldots,7\}:t\mathbin{\mathrm{and}}m=v\}.
\]

Every record lists this set exactly, together with the source minor-record indices \(8(q-1)+t\). The saved actual lower table obeys

\[
R(q,t)\geq r\quad\text{for every }t\in T(m,v).
\]

The listed \(r\) is the minimum of these source values, although only the displayed inequality is needed for necessity. In an exact shaped formula, let \(t\) be its actual three prefix dot-product bits for \(q\). If the specified bits match \(v\), this \(t\) belongs to the listed compatible set. The complete theorem then gives \(W(q)\geq R(q,t)\geq r\). Thus every compact scope is necessary:

\[
\boxed{\operatorname{bits}(a(q))\text{ match }(m,v)
\quad\Longrightarrow\quad W(q)\geq r.}
\]

No new field-minor or native-rank assertion is used. The source certificate hash authenticates every referenced actual lower value.

Exactly 342 records have a one-bit condition mask. Converting their mask and value to the corresponding prefix row and bit gives exactly the unchanged 342 old scopes, including their lower values. The remaining 635 records have two-bit or three-bit conditions. Their distribution is:

| Specified prefix bits | Lower bound | Additional scopes |
| --- | --- | --- |
| 2 | 4 | 12 |
| 2 | 5 | 48 |
| 3 | 5 | 3 |
| 2 | 6 | 444 |
| 3 | 6 | 128 |

The record order is by \((q,r,m,v)\), with no duplicates. Scope selection or optimization is not a correctness premise; the finite identities below suffice.

## Exact equivalence to the full selected-record predicate

For every one of the 2,040 actual pairs \((q,t)\), the certificate checks the equality

\[
\max\bigl(\{L_q\}\cup
\{r:(q,m,v,r)\text{ is listed and }t\in T(m,v)\}\bigr)
=R(q,t).
\]

The maximum is nonempty because it includes \(L_q\). This finite equality gives the complete strength of the original selected-record bounds when the unconditional support packet is retained.

For each full-table cell, the certificate also supplies an explicit attaining-scope index. Index 977 is a sentinel asserting that the unconditional \(L_q\) already equals the cell's source value. Every other index points to a listed matching scope with that exact lower value. These 2,040 witnesses prove the needed maximum lower inequality without searching the entire scope list during formal verification. The compatible-word inequalities give the opposite inequality.

Indeed, suppose all original unconditional and compact conditional predicates hold, and fix the actual three-bit prefix word \(t\) for \(q\). The natural weight \(W(q)\) is at least every bound in the maximum: the unconditional one, and each compact bound whose condition matches. Hence \(W(q)\geq R(q,t)\). Conversely the complete selected-record predicate implies every compatible compact bound by the preceding argument. The source table also verifies \(R(q,t)\geq L_q\), so it implies the unconditional predicate. These statements prove exact logical equivalence for the actual prefix and tail evaluation values.

[verify.py](verify.py) authenticates the unchanged full lower-minor, unconditional and one-bit source certificates, checks every compatible-word and source-index list, verifies all 2,040 maximum equalities, and compares the one-bit records exactly to the old 342 scopes. It imports no rank computation or scope-selection routine.

## Add only the 635 new guarded cardinal families

Keep all existing prefix parity flags \(g_{j,q}=a_j(q)\) and tail flags \(f_{s,q}=q\cdot x_s\). For an additional record \((q,m,v,r)\), include one guard literal for each specified bit \(j\) of \(m\): use \(g_{j,q}\) when \(v_j=0\), and \(\neg g_{j,q}\) when \(v_j=1\). A guard is false exactly when that bit matches the record's value.

For every actual tail subset \(A\) of size \(14-r\), add the clause

\[
\bigvee_{j:m_j=1}\operatorname{guard}_j(q,m,v)
\quad\lor\quad\bigvee_{s\in A}f_{s,q}.
\]

If any specified prefix bit differs, a guard satisfies the clause. If all match, the proved compact bound gives at least \(r\) active tail flags, so at most \(13-r\) flags are false. A set of size \(14-r\) cannot consist only of false flags. Every added clause holds. Conversely a matching condition with fewer than \(r\) active flags produces a false clause by choosing that many false flags. Thus the full scope exactly expresses its necessary predicate.

All its atoms already exist. This addition allocates no primary or auxiliary variables and changes no previous value. Its exact counts are

\[
\boxed{0\text{ fresh variables},\quad776061\text{ additional clauses},
\quad7970820\text{ additional signed literals}.}
\]

The two-bit lower-six scopes contribute \(444\binom{13}{8}\) ten-literal clauses; the three-bit lower-six scopes contribute \(128\binom{13}{8}\) eleven-literal clauses. The lower-five scopes contribute \(48\binom{13}{9}\) eleven-literal and \(3\binom{13}{9}\) twelve-literal clauses. The lower-four scopes contribute \(12\binom{13}{10}\) twelve-literal clauses. These sum to the displayed totals.

For every exact shaped formula satisfying all prior gates and scopes, keep the complete old assignment. Its actual prefix/tail meanings and the compact necessity theorem satisfy every added clause. Projection is the identity on all variables and simply removes the additional clause requirement. This same-assignment theorem is compatible with all previously approved shape, input sorting, factorization, selector and support predicates. It requires no formula normalization, output permutation or factor reselection.

## Complete standalone allocation

The [342-condition sorted standalone projection](../prefix_refined_output_profile_projection/proof.md) has 4,236 variables, 430,961 clauses and 3,760,452 signed literals. Keeping all its states and clauses and appending exactly the 635 additional scopes gives

\[
\boxed{4236\text{ variables},\quad1207022\text{ clauses},
\quad11731272\text{ signed literals}.}
\]

Its 128 primary bits and all variable indices remain fixed. Equivalently, the original sorted profile plus prefix DAGs and all 977 compact scopes uses 1,020,474 guarded clauses and 10,359,375 guarded literals. Those predicates are exactly equivalent to the full 2,040-case selected-record packet on the checked actual flags. The original full-table certificate and emitter remain independent evidence and need not be changed.

The ordinary-formula projection and common whole-tail output sorting construction remain those already proved for the prefix-refined profile. Every added scope depends only on actual prefix evaluations and permutation-invariant tail counts. A satisfying model still has no asserted converse to a tensor formula. A rank consequence requires the formal same-assignment and standalone projection theorems, exact emitted-literal mapping and a checked refutation.

The formal data bridge must bind every compact record to its source indices, prove the compatible actual prefix-bit condition and lower-value inequality, and verify the complete maximum table. The new emitter must retain all 342 old scopes, emit only the 635 records with condition arity two or three, use the existing prefix and tail flags at their exact indices, and enumerate each required tail subset without allocating new states.
