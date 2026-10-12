The coordinate refinement works for any old sorted actual-column selection,
including dependent columns and the zero quotient matrix. Combining coordinate
rows with the same selected index preserves the factor product; prescribing
unit coordinates for selected actual columns then preserves it again because
each retained factor column equals that actual quotient column. Only the
coordinates and dependent factor gates change. Factor columns, selectors,
all pre-Hankel assignments and the first quotient XORs remain fixed.

The independent [literal verifier](independent_verify.py) matches all 65 old
selector bits and 65 old coordinate bits to their authentic allocations,
checking every one of the 1,625 old factor-product gate scopes.
[Its record](agent4_review.json) compares all 1,001 ordered new clauses at two
offsets, confirms no new variables and 2,938 signed literals, and checks all
6,188 nondecreasing five-index patterns. It additionally tests the displayed
field construction on 12,376 synthetic zero or dependent factor cases and
the eight local guard patterns.

These synthetic matrix examples corroborate the algebra; they are not tensor
decompositions. Generic Lean closure and the quantified joint coordinate
reselection theorem remain separate requirements for certified use. The
refinement makes no coordinate-uniqueness, full-rank or lower-sixteen claim.
