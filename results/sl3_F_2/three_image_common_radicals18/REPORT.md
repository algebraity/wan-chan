# Field-generic common radicals for three image leaves

The three finite image cases in the
[twelve-case obstruction](../six_low_rankone_minor_obstruction18/REPORT.md)
now have independently reviewed proofs over every characteristic-two field
with their fixed binary first factors. Each entire necessary tensor space
has a common six-dimensional radical at one nonzero input, forcing a
contraction of rank at most two against the stipulated rank-four floor.
Together with the nine original direct cases, all twelve arrangements
have field-generic conditional obstructions. The certified ordinary rank
over F2 remains **18–19**.

The [proof](../../../proofs/sl3_F_2/three_image_common_radicals18/README.md)
uses the parent's field-generic homogeneous minor chain and directly
checks every one of its 129 final parameter tensor generators. The
[independent audit](../../../proofs/sl3_F_2/three_image_common_radicals18/INDEPENDENT_REVIEW.md)
reconstructs the three domain/minor chains and checks all 6,192 scalar
radical entries by a separate factor-coordinate calculation. No binary
parameter enumeration is used. Root's [fresh replay](parent_audit.json)
passed from 19:53:54.872299 to 19:53:55.767566 UTC on 14 October 2026
(0.895260 seconds).

The [reproducer](../../../code/sl3_F_2/verify_minor_obstructions_parent.py)
pins the parent and supplement inputs. No solver ran; CDCL counts do not
apply. Lean composition is pending and no production clause was added.
The argument does not classify factor families over extension fields,
complete the whole six-exception cover, or establish an algebraic-closure
rank bound.
