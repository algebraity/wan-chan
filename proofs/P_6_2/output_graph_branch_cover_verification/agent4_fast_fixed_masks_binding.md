The [independent binding](agent4_fast_fixed_masks_binding.json), reproduced by
`python3 -B proofs/P_6_2/output_graph_branch_cover_verification/bind_fast_fixed_masks.py`,
matches all thirty-two literal arrays to the original 2,048 fixed masks and
checks the complete natural-index dispatcher, including its empty fallback.

All sixty-four bounded equality scopes, the exact bounded getter theorem and
the actual fixed-map membership theorem match eleven successful isolated
compilation records. The original 175-row first case passes again with only
the fixed getter substituted. Its compilation took 14.52 seconds, compared with
29.51 seconds previously; these are measurements of one case.

The reported axioms are standard Lean axioms. Imported dependency authentication
and complete finite case coverage remain separate. This component adds no rank
premise and does not release the final rank theorem.
