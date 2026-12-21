# Common slice images for independent rank-four quadruples

For the actual binary sl3 trace tensor, let x1,x2,x3,x4 be linearly independent
rank-four inputs, and suppose all six pair sums also have rank-four contractions.
Then the intersection of those six contraction covector images annihilates all
four inputs. The proof uses one commuting-edge certificate for each of210
complete actual quadruple cases, followed by generic trace and linear algebra.

This is a physical geometry lemma. No current code-domain argument establishes
its six pair-rank hypotheses for the open code20 distinguished-four branch.
In particular, the four three-dimensional slot domains in a code quartet are
different: their combined span is five-dimensional, and two quartets span
seven dimensions. Treating a quartet as one three-dimensional domain would
be invalid. This package supplies no code-branch exclusion or global rank bound.

## A commuting edge forces the common image to vanish

Write M_x(y,z)=trace([x,y]z). Its alternating radical contains x, so every
covector in its image vanishes on x. Thus a covector lambda in all six pair
images has lambda(x_i+x_j)=0 for all pairs and, over F2, takes the same value
on all four inputs.

Every actual rank-four matrix X obeys X^2=alpha X, with alpha=0 at its21 flag
points and alpha=1 at its28 semisimple points. In each qualifying quadruple,
an explicit edge A,B has the same scalar alpha at A, B and A+B. In characteristic
two, expansion of (A+B)^2 gives AB+BA=0, so A commutes with A+B. Consequently
M_(A+B)(A,z)=0 for every z. Symmetry of the bilinear slice says every covector
in its image vanishes on A. Our common covector therefore has value zero at
one endpoint; its equal endpoint values make it vanish on all four inputs.

The square-expansion, radical/image and equal-evaluation implications are
generic characteristic-two statements under those fixed hypotheses. Their
availability for all qualifying actual binary quadruples is a finite result.

## Complete finite edge coverage

The verifier builds the project's eight trace-zero3x3 basis matrices and all
512 trace-bracket coefficients directly. It reconstructs all255 slice matrices,
checks their symmetry, and obtains49 rank-four and206 rank-six inputs. The
square relation is checked directly for all49 rank-four points.

It enumerates all211876 four-subsets of these49 points, discards dependent
ones and those with a rank-six pair sum, and retains exactly210 quadruples.
All210 have a qualifying commuting edge, recorded with its point scalars and
pair-slice ranks. There are168 cases with three semisimple and one flag point,
each having two qualifying edges, and42 all-semisimple cases, each having four.
All recorded qualifying edges are semisimple plus semisimple with semisimple
sum. The first edge per quadruple suffices for the proof.

As corroboration, direct common-image computations give dimension zero in
the168 mixed cases and dimension two in the42 semisimple cases; every common
covector evaluates zero at all four inputs. The generic commuting-edge proof
avoids relying on these larger image-intersection computations as a formal
leaf. Ordered quadruples require no further cases, since the property and the
edge existence are invariant under their permutations.

The data also preserves the independent affine-quad check: SEM28 has98 affine
four-subsets. Their spans have types84 with five semisimple, one flag and one
rank-six point, and14 with four semisimple and three flag points. Every such
three-space has zero restricted trilinear volume. This separate fact does
not establish the missing code-domain pair-rank hypotheses.

## Scope and verification

[verify.py](verify.py) calls no solver, imports no analytic geometry generator,
and writes [data.json](data.json) with all210 edge witnesses plus98 affine
quad witnesses and [verification.json](verification.json). The root independently
checked the same210-edge criterion using a separate actual tensor implementation.
This package awaits independent review and Lean composition. The finite binary
geometry is not a result over F2-bar, and the certified ordinary interval stays18–19.
