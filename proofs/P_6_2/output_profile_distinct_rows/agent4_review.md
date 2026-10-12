The [analytic proof](proof.md) preserves zero rows and arbitrary positive
multiplicities. Collapsing only distinct nonzero rows gives an injective
eight-dimensional evaluation code; a singleton coordinate's syndrome cannot
vanish because the original support lower bounds are at least two. Equal
singleton syndromes yield distinct weight-two labels. The unique line among
the six permitted labels limits a syndrome class to three members and permits
at most one such class of size three. These observations rule out eight and
nine distinct nonzero rows. In the ten-row case, the three nonzero syndrome
classes must have sizes 3,2,2, and their twelve triple labels lie in one of
the three specified four-dimensional cosets. The actual finite intersection
bound of five contradicts those twelve distinct labels.

The independent [verifier](independent_verify.py) imports no certificate
generator or other numerical checker. [Its record](agent4_review.json) binds
the unchanged source lower table and new certificate, checks every lower
value, all 48 saved cosets and 768 memberships, and separately evaluates all
256 representatives for each of the three spaces. It also checks the only
possible singleton-count patterns, the twelve actual triple coordinate
vectors and their four-generator difference space, and the specified
24-variable, 304-clause, 888-literal equality-extension counts.

For a sorted thirteen-row list, repeated values form contiguous blocks, so
the proved bound implies at most two adjacent equalities. The proposed low
bit XOR and conjunction with the old high-bit equality state encode that
condition without changing the old assignment. Formal verification of the
generic coding argument and literal binding of the concrete extension are
separate requirements. This native review supplies neither a profile
refutation nor an exact ordinary tensor-rank conclusion.
