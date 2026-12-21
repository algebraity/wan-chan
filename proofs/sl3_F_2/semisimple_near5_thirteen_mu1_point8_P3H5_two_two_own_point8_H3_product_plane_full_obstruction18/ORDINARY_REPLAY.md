# Ordinary canonical frozen replay

On 2026-10-16, the corrected verifier replayed without `--freeze` in 75.90788653981872 seconds. Every mathematical assertion, complete JSON-round-trip assertion and exact frozen-payload comparison passed. All immutable dependency pins were checked.

Frozen source: `39da25dc6d741935d46d6a70378e7a07be15c2d09a94c02e7123f5c4522ec684`. Frozen data: `8a7284c62705b05a0848bc9050f5278876ad1257eb2d1128fb16924ec7af5880`.

The replay reconstructed all 3,566,712 original first controls, directly checked all 3,551,544 positive Ann(Q) masks and their 21,309,264 pairings, and exhausted all 15,168 relaxed consistent controls by original full-middle rank and parity contradictions. No original invisible lift was removed. All historical failed source/data/receipts remain preserved and are not used as premises.

The scoped product-plane case is excluded. Whole B8 composition, actual Lean coverage and production admission are separate gates; global ordinary rank bounds remain 18–19.
