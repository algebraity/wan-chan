# Cached-counter update failure and replacement driver

Stage eighteen's actual-tensor theorem, full-CNF Lean model, independent
encoder review and exact root byte audit passed. The old search driver
nevertheless rejected it: its variable guard allowed only raw factor
inputs and newly allocated variables. Stage eighteen deliberately reuses
126 verified stage-seventeen point-counter variables.

Root missed this driver compatibility requirement before admission.
Both seed11/12 controllers raised an assertion before appending the
packet. Their cleanup terminated the solver/checker children and closed
the partial proof captures; their learned clauses were lost. Their last
accepted formula was stage seventeen. Neither search supplied a full
tensor witness or a completed negative certificate. All six original
processes were verified absent. The exact stop timestamps were not
recorded by the old driver; [terminal observations](cached_counter_driver_failure.json)
bound the failure between admission at 14:53:34.964042 UTC and the
first absence observation at 14:54:22 UTC. Original stale status bytes
are archived beside each run.

The original driver and capture wrapper remain byte-for-byte unchanged.
The replacement [driver](../../../code/sl3_F_2/tensor_rank_search_cached.py)
and [capture wrapper](../../../code/sl3_F_2/tensor_rank_search_cached_ram.py)
use an explicit [cached-reference policy](../../../code/sl3_F_2/verified_packet_dependencies.py).
The ordinary raw-plus-fresh policy remains the default. The one cached
packet is accepted only with its pinned packet bytes, full-model Lean
verification, all formal source hashes, root full-byte audit, formula
hash, variable prefix and positive-counter range. Unknown cached
references are rejected before solver mutation, while the prior valid
formula continues to run. Unexpected driver exceptions now record a
terminal status before cleanup.

The [regression checks](cached_update_policy_verification.json) passed:
all eighteen actual packet policies, four tampering controls, continued
search after an unregistered update, and terminal exception reporting.
The runtime rejection checks use a mock leaf and claim no real solver
result. Fresh actual seeds thirteen and fourteen are launched separately;
their authenticated stage-eighteen capture audit supplies the integration
check. No earlier negative outcome or global rank bound changes.
