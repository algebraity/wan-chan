# The general distinguished-four branch reduces to84 mixed configurations

Without assuming no flag weight six, a code20 family with exactly four actual
rank-four low inputs has a complete necessary reduction to84 physical(host,E)
configurations. Every surviving E has two flag and two semisimple points,
with four configurations at each of21 flag-sum hosts. Each admits one necessary
rank-two matrix correction. These completions are not eighteen-term tensor
algorithms or complete GL8 identifications; all84 cases remain open to further
product and flag-slack coupling. No global tensor-rank claim is made.

## The host and product premises do not require semisimple exceptions

The complete quad reduction first leaves the distinguished code-input set
E0={1,3,29,225}. Its sixteen other low words are actual rank-six inputs. The
six-space hook theorem and the735-to21 host filter use only those retained
rank-six slices and the ordinary nonzero rank floor. They do not use a no-flag
premise. Only the previous exceptional-set enumeration restricted E to SEM28.
Here that last enumeration is replaced by all49 actual rank-four inputs.

The same fixed-product proof remains necessary: projected regular domains
are one-dimensional, the sixteen product coefficients equal one, and the
four regular blocks are alternating rank two with combined row-space dimension
three. The common contribution from the two free slots is an alternating
matrix N of rank at most two. These conclusions concern the canonical selected
columns, not the physical type of an exceptional point.

## Complete588 physical sets and six literal action classes

At each of the21 surviving hosts, the verifier examines every four-subset
of actual rank-four points in each nonzero U coset, retaining the independent
sets with sum z. It obtains28 sets per host,588 total. Their semisimple counts
are0:42,1:168,2:168,3:168,4:42. All are retained as literal point sets.

Explicit conjugation and transposed-conjugation actions cover those588 sets
by six representatives at the host z=1 and U=span(1,2,24,32,64,128):

| Exceptional set | Class size | Necessary completion |
|---|---:|---|
| {4,69,132,196} | 84 | one |
| {8,10,168,171} | 42 | none |
| {8,10,200,203} | 84 | none |
| {8,16,168,177} | 168 | none |
| {8,112,177,200} | 168 | none |
| {72,74,200,203} | 42 | none |

Every literal source configuration has an eight-input tensor-preserving map,
an invertible six-space coordinate matrix and an exceptional-point permutation
to its representative. All used actual actions preserve the tensor coefficients;
every four-matrix restriction satisfies the recorded congruence. This is an
explicit physical cover, not an assertion that all abstract tensor symmetries
or GL8 selected-code orientations have been classified.

## Static completion witnesses and the remaining84 cases

The pinned completion theorem's4096 outer-pair map covers exactly652 alternating
rank-at-most-two matrices in any binary six-dimensional basis. At each of the
six representative configurations, all652 corrections are recorded. For3911
of the3912 representative/correction choices, a three-by-three minor in one
completed block or a four-by-four minor in the stacked rows has determinant one.
These contradict the required block ranks two or combined row-space dimension
at most three. Every determinant is checked as an explicit permutation sum.

The first representative has one correction left. It gives four alternating
rank-two completed matrices with combined dimension three and common row
intersection zero. Its positive correction and row bases transport to all84
members of that class. All five other classes, totaling504 literal physical
configurations, are excluded by their transported complete minor tables.
The proof requires only simultaneous-congruence and point-permutation invariance
of ranks and row-space dimensions. No code-S4 normalization is assumed.

For example, at z=1,U=span(1,2,24,32,64,128), the set {4,69,132,196} has packed
six-coordinate correction N=1073741856. It passes only the necessary restricted
matrix conditions; no complete tensor decomposition is asserted. The two flag
weight-six inputs in each surviving case are natural targets for the stronger
active-rank and radical-line constraints.

## Replay and limits

[verify.py](verify.py) leaves the frozen host and product data unchanged,
reconstructs all588 coset sets from actual rank-four points, builds every
action directly, checks complete652-correction minor tables and transports
the84 positive necessary completions. [data.json](data.json) contains all588
cases, all six representative tables, and every positive correction/basis;
[verification.json](verification.json) records the counts and checks.
No solver is called. This binary finite reduction awaits independent review
and Lean composition, and is not asserted over F2-bar. The certified ordinary
interval remains18–19.
