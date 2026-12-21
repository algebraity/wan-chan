# Genuine rank-ten controls for all168 remaining SEM hyperplanes

The168 SEM avoiding hyperplanes retained by the [rank-eleven packet](../semisimple_avoiding_hyperplane_lower11_F2/README.md) have ordinary binary one-mode restriction rank **exactly ten**. This package supplies four explicit canonical algorithms and a complete physical transport cover. They are local restriction algorithms, not selected thirteen-term SEM algorithms or full eighteen-term decompositions.

The canonical SEM input is `x=64`, with radical `W=[1,4,64,128]`. Its generic avoiding hyperplane is `H=span[1,4,128]`, the kernel of the radical normal with mask four. Each canonical algorithm consists of ten nonzero first covectors on this three-dimensional input space and ten pairs of full eight-dimensional opposite covectors. All opposite factors annihilate `x`. The verifier checks every one of the192 physical `H tensor V tensor V` coefficients for all four algorithms. It trusts no discovery solver, affine preimage or minor calculation.

The data then enumerates all168 invertible binary3-by3 matrices. Their actual inner conjugations carry this canonical pair `(x,H)` to168 distinct pairs. These are exactly all the retained cases, six hyperplanes per SEM input. Every record gives the conjugating matrix and inverse, all eight physical input images and inverse images, and the transported full opposite covectors. The original three-coordinate first covectors are evaluated on the transported hyperplane basis, preserving the exact tensor rather than only a point-rank profile.

For every transport, the verifier checks rank eight of the input map, its inverse identities, all512 actual full tensor identities, and all192 coefficients of the transported local algorithm. Thus the complete cover does not rely on an unstated automorphism quotient or a chosen representative without a full coordinate map. The inherited actual rank-ten pencil inside each hyperplane supplies the matching lower bound.

Together the two packets give an explicit local distinction among the224 SEM avoiding hyperplanes:56 have restriction rank at least eleven, while168 have restriction rank exactly ten. No upper bound for the56 special cases is claimed here. In the remaining beta-one `P3/H3` completion branch, these positive controls show why a local rank-eleven contradiction cannot exclude the six generic normal choices. Full completion coupling is still required.

The four canonical controls arose in a bounded necessary local-domain diagnostic. That discovery history is not a proof premise. The frozen `inputs.json` contains the actual coefficients, and replay reconstructs the physical target directly. No full SEM13, full eighteen-term, extension-field classification or new global rank claim follows from these controls.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_avoiding_hyperplane_rank10_controls_F2/verify.py`.

Data SHA256: `cdad49c8ee9ec7f0d6c9269a8215fb183c37e8fa26791a6f4680ebf85ddc402a`.
Verifier SHA256: `9b800a88f68058361ed2bedc7c6fa77dadb625ceec5d2e2f187538efd5abea2c`.
Input SHA256: `e2c10b1ae1eea65be0d3d058fd4e7b40883a83faa26b6e9f86af0b09a1cb57b7`.

Primary freezing, ordinary replay and the independent review pass. The peer checks all four canonical controls, all168 actual physical transports,86,016 full tensor identities and32,256 transported local identities. Final Lean composition is separate. The certified global interval remains18–19.
