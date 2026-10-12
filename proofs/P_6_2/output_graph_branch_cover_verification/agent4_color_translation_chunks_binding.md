# Independent color-cache chunk binding

The [binding script](bind_color_translation_chunks.py) and [record](agent4_color_translation_chunks_binding.json) compare all 192 blocks of 64 entries to the previously independently reconstructed flat color table. All 12,288 entries and every literal dispatcher case agree. Valid lookups use an index modulo 64 in a full block; all other dispatcher pairs return zero and have no role in the bounded color family.

The same check reproduces all six base rows and 12,282 nonzero high-bit toggle recurrences using the actual eleven half-mask constants. This native binding does not replace kernel evaluation of the recurrence predicate or the explicit saturated-bound construction of the final `MaskSystem`.
