# Admitted positive radical-live pair packet

The certified ordinary rank remains **18–19**. This packet entered production at
2026-10-14T17:48:24.190988+00:00 after complete actual-tensor Lean semantics,
exact full bytes and independent parent audit passed. The
[generic proof](../radical_live_pairs19/README.md) and
[independent review](../radical_live_pairs19/INDEPENDENT_REVIEW.md) show that,
for a symmetric tensor with term count r < rho + 2d, any two factor families
cannot both attain the radical restriction minimum rho. Each live count is
already at least rho, so the necessary clause for a pair is
`live_left >= rho+1 OR live_right >= rho+1`.

The mathematical support proof works over any field under its stated
radical and restriction-rank premises. The current application uses the
actual binary tensor and inherited binary restriction certificates. The
[generic Lean theorem](../../../lean/sl3_F_2/radical_live_pairs19/Support.lean)
is currently formalized over F2; no algebraic-closure rank bound follows
from this packet. No global minimum weight, tight trigger, factor
nonzeroness or distinctness is assumed by the support proof.

The frozen 255 actual direction records share 190 radical conditions:
133 two-dimensional radicals with rho=8; eight two-dimensional radicals
with rho=9; 21 flag four-dimensional radicals with rho=13; and 28
semisimple four-dimensional radicals with rho=12. All satisfy rho+2d>19,
so all three mode-pair conditions hold through 19 terms. The
[frozen data](../radical_live_pairs19/data.json) SHA256 is
`062354aa526ca70e8ae7879bcc75f22f917a7ffa2b4597174b107679710cac57`.

The [emitter](../../../code/sl3_F_2/radical_live_pairs_capacity18.py) traverses
modes 0,1,2, then the 190 shared groups in frozen JSON order. Within each
group it evaluates the 2 or 4 ordered basis rows for each slot, folds them
with left-associated OR gates, and builds the threshold rho+1 after all
slots. Only the 432 raw factor bits and fresh new gates are referenced.
After all circuit clauses, the 570 positive guards are emitted in group
order and pair order (0,1), (0,2), (1,2). No old auxiliary gate is reused.

The packet starts at variable 831,046 and adds 135,243 variables and
362,208 clauses: 361,638 circuit clauses and 570 guards. The admitted full
formula has 966,289 variables and 2,760,202 clauses, SHA256
`272c207d5690d63b40e5720420cdb4c3377f7e7a414e1c71ed612763b3d60fbf`. Packet SHA256:
`09bff844f930393136263923d2c9c73cb40fc4ee5b10fb79032cc790496f8f12`. The
[preparation metadata](../../../.work/sl3_F_2/radical_live_pairs_preparation.json)
and [full-byte preparation](../../../.work/sl3_F_2/radical_live_pairs_full_preparation.json)
pin inputs and RAM formula bytes. These preparations were checked again in the
[independent parent admission](../../../results/sl3_F_2/radical_live_pairs_capacity18/parent_admission.json).

The genuine D19 control includes every pair guard. It ran from
2026-10-14T16:58:01.662306+00:00 to 2026-10-14T16:58:02.243774+00:00 with
144,753 variables and 385,836 clauses, passing full SAT-model verification
in 0.558 seconds. Control CNF SHA256:
`ace40aaa4acad804b668dcebbeeeb750e3d59273b0e183750f7834812089efb1`. This is a positive encoding control; the
support theorem supplies necessity. The
[parent auditor](../../../code/sl3_F_2/verify_radical_live_pairs_parent.py)
independently instantiated the unconditional actual model, compared its
axioms with the existing lower18 theorem, and compared all emitted bytes
before append-only production admission. The
[result report](../../../results/sl3_F_2/radical_live_pairs_capacity18/REPORT.md)
records actual verification times and unchanged live solver identities.
The full model uses exactly the same 124 inherited axioms as lower18.
