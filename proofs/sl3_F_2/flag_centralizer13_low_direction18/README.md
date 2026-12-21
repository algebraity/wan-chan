# Thirteen live flag-centralizer factors force a local low direction

In an ordinary binary decomposition of the actual trace tensor, suppose
a selected factor family has exactly thirteen factors whose restrictions
to the flag centralizer `W` are nonzero. Then **some rank-four input in
`W` has selected-family weight at most six**, hence weight four, five or
six. The statement permits repeated columns and zero values in the other
factor families. It does not require global minimality, a near-five
hypothesis, or a minimum-six factor code.

This is a necessary local cover constraint. It does not exclude the
flag near-five branch or a thirteen-live completion. In particular, the
genuine rank-thirteen centralizer algorithm remains a positive control.
The certified global tensor-rank interval remains 18–19.

## Actual input table and thirteen-column reduction

Normalize the flag point to `E12=1`. Its radical/centralizer has basis
`W=[1,2,32,64]`. A four-bit integer denotes its coordinates in that basis.
The actual rank-four inputs are

`R={1,2,3,4,5,8,10,12,15}`,

and its regular rank-six inputs are

`G={6,7,9,11,13,14}`.

The rank-four set consists of five flag inputs `{1,2,3,4,5}` and four
semisimple inputs `{8,10,12,15}`. These tables are rebuilt from actual
3-by-3 multiplication, trace and contraction ranks in `verify.py`.

Let `q_1,...,q_13` be the nonzero restrictions of the selected factors to
`W*`. The other selected factors vanish at every input in `W`. Therefore
the full selected weight at `y` is

`w(y)=sum_t (q_t dot y)`.

Contraction matrix rank is at most this active count, so `w(y)>=4` on
`R` and `w(y)>=6` on `G`. Every nonzero four-bit covector evaluates to one
at exactly eight of the fifteen nonzero inputs. Thus

`sum_(y!=0) w(y)=8*13=104`.

The argument needs exactly thirteen nonzero restrictions, with
multiplicity. It is valid regardless of the number of factors that
vanish on `W` and therefore needs no separate bound on total length.

## Parity forces six candidate weight tables

Suppose every rank-four input instead has weight at least seven. Write
`p=q_1+...+q_13`. The parity of `w(y)` is exactly `p dot y`.
If `p=0`, every weight is even, giving the impossible sum bound
`9*8+6*6=108>104`.

For nonzero `p`, exactly eight nonzero inputs evaluate to one. Let `h`
be the number of such inputs in `R`. The exact nine-point table gives
`h=4` or `h=6`. The least weights consistent with our supposition and
their parities are seven/eight on `R` and seven/six on `G`, according as
`p dot y` is one/zero. Their total is

`(72-h)+(36+8-h)=116-2h`.

If `h=4`, this is 108, again impossible. Consequently `h=6` and the
minimum total is exactly 104. Every individual weight must equal its
parity-adjusted minimum. The only possible parities are
`p=6,7,9,11,13,14`; all six forced weight tables are saved literally.

## Integer column multiplicities contradict every candidate

Let `n_a` be the multiplicity of nonzero covector `a` among the thirteen
columns. Then `w(y)=sum_a n_a(a dot y)`. For a fixed nonzero `q`, the
integer signed sum satisfies

`-sum_(y in F2^4) (-1)^(q dot y) w(y)=8 n_q`.

Indeed the corresponding signed sum for a single column `a` is eight
when `a=q` and zero otherwise. This follows by binary character
orthogonality, or by the 225 explicitly checked sixteen-input identities
in `data.json`. This equation concerns integer multiplicities, not
Fourier coefficients in the binary field.

For each of the six candidate parity tables, one such signed sum is
four: take `q=2` for `p=6,7`, and `q=1` for `p=9,11,13,14`. This would
give `8 n_q=4`, impossible for an integer multiplicity. Thus the
supposition that all nine rank-four weights are at least seven fails.
The contraction lower bound four supplies the claimed alternatives.

## Genuine restricted control and scope

The verifier reads the existing actual compatible centralizer algorithm,
reconstructs its thirteen full opposite covectors and checks all 256
coefficients of its actual `W x V x V` restriction. Its nonzero selected
four-bit columns are

`4,12,12,2,10,10,1,1,1,9,3,15,15`.

Its weights at inputs one through fifteen are

`7,6,7,5,8,7,12,7,8,5,8,4,9,6,5`.

All contraction floors pass. Low rank-four inputs occur at
`2,4,10,12,15`; the semisimple input `12`, which is physical input `96`,
has weight four. This is a valid restricted rank-thirteen control, not
a full rank-eighteen bracket algorithm. Its repeated columns demonstrate
why distinctness must not be added to the enumeration.

For a flag near-five completion, the prior reduction selects an opposite
family with exactly thirteen factors live on `W`. This result places a
rank-four weight-four/five/six direction of that selected family inside
the same centralizer. It may reduce a complete first-family partition,
but does not by itself provide the remaining cross-family coupling
contradiction. No production constraint is admitted; independent review
and Lean composition are pending. Its finite parity and integer-count
argument is specific to `F2`; no algebraic-closure classification is
asserted.

## Replay

Run `PYTHONDONTWRITEBYTECODE=1 python
proofs/sl3_F_2/flag_centralizer13_low_direction18/verify.py`.
It reconstructs the actual point table, sixteen parity cases, six
integer-count contradictions and the genuine restricted control. It
runs no solver and compares generated mathematical data with the frozen
file. Successful replay: 0.014292 seconds.

Data SHA-256:
`f5604cd779bd30b0fbdb1cbfdf1783a1eb1466cbf79016a84452378cf891013d`.
Verifier SHA-256:
`86c6821a954c1cf9de2e47ffa6db4c45769566321492597b7334e5cc11b941f1`.
