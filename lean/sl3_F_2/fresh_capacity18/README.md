# Fresh point pairs and plane live11 packet

`Main.encode_sat` proves that every ordinary length18 decomposition of the
actual trace tensor gives one satisfying assignment of the entire admitted
prefix plus this packet, using the unconditional lower18 theorem to instantiate
the prefix's minimality premise. Whole terms are sorted together; zero and
repeated factors are permitted by the new point and plane bounds.

The suffix starts at variable373837 and adds145872 variables and361815 clauses:

- 765 fresh direction evaluation/counter tables, with the frozen limits8/10;
- 147 binary threshold5 clauses on the49 rank4 directions;
- 618 binary threshold7 clauses on the206 regular directions;
- 24 plane OR/counter11 circuits, reusing the fresh slot evaluations;
- 24 individual positive plane-live11 units.

`Counters.lean` proves simultaneous intended values for both every slot
evaluation and every final threshold row, preserving all old assignments.
`Points.lean` proves the exact positive point clauses. `Planes.lean` proves
the reused OR gates, complete counter rows, and delayed positive units.
Their composition introduces no custom axiom or `sorry`.

The mathematical inputs are the stronger binary rank4 theorem in
`cross_mode_rank4_pairs19/Main.lean`, the checked141 common radical planes in
`centralizer_tight_clusters18`, and the universal plane-live11 theorem in
`plane65_capacity11_19/Main.lean`. The eight plane tuples coincide with the
frozen Python geometry table; no live12 or live13 premise is used.

Compile the four modules in the order Counters, Points, Planes, Main with the
pinned `.work/agent3/run_lean.py`. Then run:

```sh
python code/sl3_F_2/verify_fresh_capacity18_lean_ram.py \
  --ram /dev/shm/sl3rank18-unconditional-iu39_n4t --cpu 12
```

The RAM audit imports all48 retained finite certificate modules through Final,
instantiates `Main.encode_sat`, prints its full axiom list, and compares the
complete DIMACS bytes with the original base encoder, the first three admitted
packets, and the frozen fresh packet. The exact evidence is `verification.json`.
Packet admission is owned by the parent after its independent source, theorem,
axiom, and byte audit.
