# Corrected primary ordinary replay

The canonical-list replacement froze successfully in 65.039290 seconds and then passed ordinary `python -B verify.py` replay in 66.756176 seconds. Source SHA256 `9d76ed400385abf498eb3f5c8f44f8deba20144dc4af2744066257eec7801d99`; data SHA256 `94af6bda87612383b852d2d066fdeba9895f5435cb7937e0036d80cb028ce9e4`.

The complete mathematical payload agrees with the preserved historical package after restoring only its subject-source hash and own graph path, as recorded in `initial_replay_failure_diagnosis.json`. All 41,436 original R frames, 71,208 positive A-lift inconsistency certificates and 4,608 complete affine families are unchanged. The historical tuple/list comparison failure remains explicitly documented in the old directory; no old bytes were replaced.

This is primary replay evidence, not an independent audit or root replay. The count-independent original K4 line mapping is separately stated in `GENERIC_K4_LINE_DOMAIN_SEMANTICS.md` and must be included in peer review of the stronger scope.
