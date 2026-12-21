# Historical ordinary replay failure

The first freeze passed every mathematical assertion and wrote source `8770bb1d646ff707ef77af3cdbced7bfeeb33b2083cf95daf41340661e967c01` and data `89c80026080c826bec491b5eff78deebef703fe8a42f0cf6fcdbbfa0aa3f2827`. Its ordinary replay again passed all mathematical assertions, then failed at `assert d==read(H/'data.json')` in `main`.

The cause was a serialization mismatch: `active_third_Gamma` was a Python tuple, and `original_R_factor_pairs` was a tuple of tuples, while JSON restores lists. All original frozen source, data and verification receipts remain unchanged. This historical packet is not an accepted premise.

The corrected [complete canonical domain](../semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H3_product_plane_R_full_domain18/README.md) uses explicit lists and asserts complete JSON round-trip equality before freezing. A separate diagnosis will authenticate complete corrected-payload equality after restoring the source hash and resolver self-path; no projection or digest-only comparison is sufficient.
