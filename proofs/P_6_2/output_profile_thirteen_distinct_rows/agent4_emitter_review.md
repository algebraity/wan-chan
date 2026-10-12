# Independent literal review

The [independent emitter verifier](independent_emitter_verify.py) binds all twelve high-bit equality flags to the last clauses of the existing sorted-profile comparators. Its [record](agent4_emitter_review.json) checks all 65,536 adjacent word pairs: under the old nonstrict comparison, the two new guards hold exactly for strict order. Thirteen positive eight-bit clauses exclude zero profile rows. The sorted standalone addition uses zero variables, 37 clauses and 152 signed literals.

The full-formula addition uses only thirteen positive eight-bit clauses, with zero variables and 104 signed literals. Their atoms are the actual output degrees one through eight of slots three through fifteen. It neither sorts full-formula output rows independently nor encodes their pairwise distinctness.

Every ordered clause matches at two starting variable counts. These are numeric literal checks. The complete generic distinct-row result, finite kernel verification and simultaneous Lean assignment theorem remain required before certified use.
