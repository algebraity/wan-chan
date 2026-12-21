# sl3_F_2 continuation tooling

These tools support the four-agent WAN-CHAN process. The certified ordinary
rank interval is recorded in [the campaign status](../../results/sl3_F_2/campaign_20261013/STATUS.md).
Candidate contradictions and constructive-search failures do not establish an
exact rank. No transfer to WAN-CHAN occurs before exact rank certification here.

`ram_cdcl.py` regenerates a deterministic DIMACS instance in an anonymous RAM
file and pipes CaDiCaL's LRAT proof through `lrat-check`. It accepts UNSAT only
when both processes finish successfully and the checker reports verification.
SAT assignments are checked against every original clause; mathematical witness
verification belongs to the calling tool. Timeouts and checker failures remain
explicit unknown or failed results.

`point_multiset.py` permits repeated nonzero annihilator covectors in arbitrary
six-bit slots. Its circuit uses exact XOR/AND gates, lexicographic ordering and
one-direction counters with positive threshold units. The full mathematical
reduction is in [the floor-chain proof](../../proofs/sl3_F_2/multiset_floor_chain/README.md).
`run_point_replay.py` reproduces one supplied local instance; its UNSAT status
is a local obstruction, not a global tensor-rank statement.

`replay_subspace3.py` rebuilds the 22 material restriction problems using the
generic Lean-compatible encoder. Their old archive hashes came from another
encoder. This tool records new hashes and independent RAM-LRAT verification;
[the comparison manifest](../../lean/sl3_F_2/subspace3_capacity17/cnf_comparison.json)
and [the report](../../results/sl3_F_2/subspace3_generic_replay/REPORT.md) explain the semantic link.

`ram_capture.py` can additionally tee a checked LRAT stream into a transient
anonymous memory file. `hold_subspace3_ram.py` and `hold_points_ram.py` keep
these handles alive for Lean until an explicit release marker is written.
`verify_subspace3_lean_ram.py` and the corresponding point verifier read those
handles, verify their hashes, elaborate certificate-bearing modules entirely
in `/dev/shm`, audit axioms, and discard all temporary proof-bearing files.
Only recipes and small audits persist.

`tensor_rank_search.py` runs the full generic trace-tensor encoding with a
persistent solver and independent authenticated checker. Reviewed packets are
added through an append-only manifest without restarting the solver. The full
rank implication requires the exact
[Lean encoding theorem](../../lean/sl3_F_2/tensor_cnf_tau/README.md).
Both a solver completion and the checker completion must pass before any
UNSAT conclusion is considered. SAT models are converted back to the bracket
and checked on all 512 coefficients.

`plane65_capacity18.py` prepares a small exceptional-plane capacity packet.
The [analytic proof](../../proofs/sl3_F_2/plane65_capacity18/README.md) applies to
length at most 18 and permits zero/repeated factors. Its complete
[Lean tensor-to-CNF theorem](../../lean/sl3_F_2/plane65_capacity18/README.md)
has been checked, and the packet is admitted in all three persistent rank-18 runs.
Its positive circuit controls use the previously valid pencil floor 9 on the
known 19- and 20-term decompositions; the new floor 10 is specific to length at
most 18.

`pencil_capacity18.py` prepares all certified pencil weight inequalities using
shared threshold tables. It uses elementary matrix-rank floors 4/6 and the
existing Lean counter builder. The [data and preparation audit](../../proofs/sl3_F_2/pencil_capacity18/README.md)
record exact emission order and successful 19-/20-term controls. The standalone
packet is admitted after its unconditional Lean model and full-byte audit.

`pencil_cross_mode18.py` preserves that frozen packet and adds 618 cross-mode
weight clauses using its existing threshold literals. The
[combined preparation audit](../../proofs/sl3_F_2/pencil_cross_mode18/README.md)
includes an independent literal-ID comparison and a synthetic circuit control.
This combined packet also remains unadmitted pending Lean semantics.

`upper_neighborhood.py`, `upper_fixed_family.py`, and `upper_factor_repairs.py`
search constructive ansatze for rank 18. Every retained positive witness is
checked on the complete bracket tensor. Negative answers carry no unrestricted
lower-bound implication. Large run artifacts remain under `.work`; checked
witnesses and compact reports are stored under `results/sl3_F_2`.

`upper_trace_family.py` leaves two factor modes entirely free for any supplied
trace-covector family. It checks every SAT clause and all 512 bracket
coefficients, and verifies conditional UNSAT proofs through RAM. A conditional
refutation eliminates only its supplied family. Its known 19-term control
returned a fully checked decomposition in 4.767 seconds.
The `--full-tau` option uses the verified generic tensor encoding and, for
18 slots, the admitted plane packet. Its known 19-term control passed in
1.065 seconds, and all 28 tested 18-slot families were refuted with checked
LRAT proofs in under 1.5 seconds each.

`factor_family_sampler.py` removes the tensor coefficient equations and keeps
the approved geometric constraints to seek constructive factor families.
Its output is explicitly a relaxation witness until the complete bracket
tensor is checked. A known 19-term control passed all clauses and all 512
coefficients. This sampler cannot by itself establish a lower bound.

`strict_tensor_search.py` adds reverse implications to the inherited
threshold counters and searches the complete tensor. Its known 19-term
control passed every clause and all 512 coefficients in 1.267 seconds.
The [search report](../../results/sl3_F_2/strict_tensor_search/REPORT.md) records
the current 18-slot run. The added encoding awaits Lean semantics, so negative
outcomes carry no rank lower-bound claim.

`centralizer_glue18.py` and `run_centralizer_glue18.py` search a fixed
13-term centralizer extension with five new terms. The deterministic circuit
control passed 512 coefficients, and the actual target ansatz was refuted
with RAM-LRAT verification in 0.103 seconds. Its
[report](../../results/sl3_F_2/centralizer_glue18/REPORT.md) records the fixed
restrictions; this negative answer eliminates only that ansatz.

`centralizer_variants18.py` and `run_centralizer_variants18.py` build and check
256 exact variations of that centralizer extension. All were refuted with
verified RAM LRAT; their fixed inputs and compact batch report are retained.

`nonzero18.py` prepares 54 raw nonzero-factor clauses with no new variables.
Its [complete formalization](../../lean/sl3_F_2/minimal_factors18/README.md)
uses the unconditional lower18 theorem and exact minimality semantics. The
[packet is admitted](../../results/sl3_F_2/minimal_factors18/REPORT.md) in the
persistent searches after exact Lean clause comparison and parent audit.

`centralizer13_compatible.py` and `run_centralizer13_compatible.py` search
arbitrary13-term flag-centralizer algorithms with112 necessary diagonal
equations. Their [control and query report](../../results/sl3_F_2/centralizer13_diagonal_search/REPORT.md)
records the exact counts and coefficient checks. A compatible local algorithm
still needs a full18-term extension; a negative query needs formal semantics
before it can provide an unrestricted necessary condition.

`centralizer13_completion.py` and `run_centralizer13_completion.py` test the
full arbitraryC13+5 completion, using348 raw bits. Their
[report](../../results/sl3_F_2/centralizer_residual18/REPORT.md) records a
512-coefficient synthetic control and the actual query. A negative remains
conditional until the universal exactly13-live reduction is proved in Lean.

`shared_capacity18.py`, `shared_capacity18_stronger.py`, and
`shared_capacity18_floor13.py` prepare separate frozen combined packets sharing
pencil evaluation and threshold variables. The latest
[live13/weight8 packet](../../proofs/sl3_F_2/shared_capacity18_floor13/README.md)
retains the pencil, centralizer-cluster and mixed constraints and asserts
24 live13 and72 weight8 units. Its D19 control and independent emission audit
passed. All combined packets remain outside the admitted manifest pending
their complete Lean semantics. The standalone
[all-pencil packet](../../results/sl3_F_2/pencil_capacity18/REPORT.md) is admitted
after its unconditional Lean model proof and exact full-formula comparison.

`plane65_live13_query.py` and `run_plane65_live13_query.py` test the six necessary
multiplicity profiles for a13-live plane65 first family. They impose the128
actual restricted coefficients and the opposite support bounds. The
[report](../../results/sl3_F_2/plane65_live13_query/REPORT.md) records the genuine
D19 control and small RAM-checked queries. Positive models are local
relaxations; negatives require complete universal Lean coverage before use.

`point_plane11_capacity18.py` emits the
[proved fresh point/plane packet](../../results/sl3_F_2/fresh_capacity18/REPORT.md).
It is admitted after the complete unconditional Lean model and parent byte and
axiom audits. Its fresh tables preserve the admitted pencil prefix.

`centralizer13_fixed_p.py`, `run_centralizer13_fixed_p.py` and
`run_fixed_p_batch.py` test the complete30-frame flag partition with compressed
added columns. All30 controls and an independent symbolic512-coefficient audit
pass; all actual120-second queries timed out. See
[the case report](../../results/sl3_F_2/centralizer13_fixed_p/REPORT.md).

`regular_plane_extension13_query.py` and `hold_regular_extension13_ram.py`
test the four actual three-dimensional extension orbits and six first-mode
profiles. The [completed report](../../results/sl3_F_2/regular_plane_extension13_query/REPORT.md)
records18 local SAT models and6 timeouts. `audit_regular_extension13_models.py`
checks their opposite families against actual global point and pencil floors;
its fixed-family obstructions carry no unrestricted rank claim.

`plane13_capacity18.py` prepares the small24-plane live13/weight8 packet.
The mathematics and whole-prefix Lean model are proved; exact full bytes and
the independent parent audit passed. The packet is admitted at epoch5.

`regular_extension14_fixed_query.py` compresses the all-rank-six extension
into tight-radical coordinates. `hold_regular_extension14_ram.py` runs selected
frozen cases and retains checked negative histories in anonymous RAM files.
All six symmetry representatives were refuted in under one second each;
[their report](../../results/sl3_F_2/regular_extension14_fixed_query/REPORT.md)
records the conditional scope and pending universal Lean coverage.

`regular_extension14_bare_query.py` and `hold_regular_extension14_bare_ram.py`
remove the opposite-floor, orientation, near-selector and sorting constraints.
Their [report](../../results/sl3_F_2/regular_extension14_bare_query/REPORT.md)
records four checked negatives and two timeouts; those outcomes remain
separate from the complete stronger conditional batch.

`two_eights_capacity18.py` prepares144 positive live14 guards and432 point9
guards on fresh counters. Its genuine D19 circuit control passes every clause.
The [packet preparation](../../proofs/sl3_F_2/two_eights_capacity18/README.md)
remains outside the production manifest pending its full Lean model and byte
audit.
