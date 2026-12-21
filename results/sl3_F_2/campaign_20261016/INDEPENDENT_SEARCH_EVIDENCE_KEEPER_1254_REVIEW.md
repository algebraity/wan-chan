# Independent metadata-only keeper observation

At 2026-10-16 12:56:11 UTC the independent check passed for keeper PID 3946349, start tick 194724950. The source is byte-identical to the previously independently reviewed keeper fork, SHA256 `fbaffab712f440729268f280a2c31d2d5269d9e87005c9d58845a0194bd6f0c1`. The launch and authenticated baseline pins match exactly.

Both original seed21 and seed22 controller/solver/checker process identities match their launch and baseline start ticks and remain live on epoch20 with the same formula metadata. All eight keeper descriptors point to the same eight original anonymous memfd inodes, have read-only flags, and retain position zero before and after observation. The authenticated-axiom body sizes remain 75,343,287 bytes; proof/log sizes have grown since launch as expected for live captures.

This audit reads only source/JSON/process and descriptor metadata. It does not open, read, hash, copy or persist any proof, axiom or log body. No process command, signal, restart, release or marker write occurred. The absent release marker was only checked with `exists()`. Older keepers and holders were untouched. This is a descriptor/identity observation, not terminal proof validation or a tensor-rank certificate.

Implementation: `code/sl3_F_2/verify_search_evidence_keeper_1254_20261016.py`, SHA256 `09d4609b9c6c0bdff3f66d7ee3ca9778eea7c61471b54d524cef716f0281aa32`. The complete observation is `independent_search_evidence_keeper_1254_audit.json`; runtime 0.001741 s. No global-rank claim is made.
