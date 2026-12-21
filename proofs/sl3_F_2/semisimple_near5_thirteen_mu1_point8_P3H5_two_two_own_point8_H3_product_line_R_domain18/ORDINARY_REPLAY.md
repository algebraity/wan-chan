# Ordinary frozen replay

On 2026-10-16, the verifier was run without `--freeze` and reconstructed a payload exactly equal to the frozen `data.json`. All mathematical assertions and complete dependency authentication passed.

Frozen verifier SHA-256: `5c318cb56eca87500ee30d7524799cc3c14b51825a97ac0109d30afbb4a53fee`. Frozen data SHA-256: `05c84078192d51975311292430686b054a5136cf0d5bba42f69b0eb1671c4230`.

Elapsed replay: 20.932426607003435 seconds. Complete original R3 domain only: 1,764 local profiles, 28,512 positive no-first-lift cases, and 287,280 complete first controls.

No frozen source, data, certificate, or original receipt was changed. Global ordinary tensor-rank bounds remain 18–19; Lean composition and production admission remain separate.
