# Independent saved-color symmetry review

The [review record](agent4_review.json), reproduced by [independent_verify.py](independent_verify.py), checks all six explicit packed linear maps, all 396 basis composition identities, their inverses, preservation of the evaluation span and invertibility of their quotient actions. Every one of the 12,240 saved lower-color comparisons agrees with the unchanged complete actual-minor certificate. The canonical first-candidate list and its lower-color distribution also match.

The lexicographic argument supplies one simultaneous normalized embedding: choose the least eight-image tuple in its finite six-map orbit. Any map fixing the preceding images cannot decrease the next image. This justifies the pointwise-stabilizer omissions used by the failed-tree checker.

The action preserves the necessary predicate defined by saved lower values. It need not preserve a production formula or establish actual matrix-rank equality. Complete syndrome coverage, failed-tree closure and formal verification remain separate obligations; this symmetry review supplies no global rank conclusion.
