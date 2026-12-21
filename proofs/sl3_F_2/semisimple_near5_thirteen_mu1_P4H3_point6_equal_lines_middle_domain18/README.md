# Exact full middle domain when the own-six active lines coincide

In the precise P4/H3 mu-one form with selected `B(x)=6`, suppose the two active opposite W lines are equal. Then the complete compressed full middle coefficient span is exactly `D+span(dv)`, of dimension four. This is a necessary normal form, not an own-six negative. It retains all original full lifts and makes no restriction on individual original B_K factors beyond their already derived weighted sum.

Use the [compressed middle setup](../semisimple_near5_thirteen_mu1_P4H3_active_compressed_middle_domains18/README.md). Writing the common nonzero active line as a, the exact restriction on `W_A tensor V_B tensor W_C` has seven supplied outer columns: two H products `alpha tensor lambda`, `alpha tensor mu`, the K product `a tensor a`, and the four original R products. The corresponding full middle coefficients are dv, b, the original weighted sum Q, and the four full original B_R factors.

The K square column is supplied even if Q vanishes. Initially only `Q(x)=0` is known. In particular this proof does **not** discard its D part or assume its W restriction zero.

The supplied outer span E is rank-one generated and contains actual Alt3. Thus it has dimension at least five. If its dimension were five, it would be one of the seven complete binary P5 spaces from the reviewed rank-one superspace classifier. Each such space has six nonzero rank-one points `(r,r+m)` with nonzero m. None is a nonzero square. The verifier checks all seven supplied squares against all seven five-spaces. Since E contains the supplied nonzero square `a tensor a`, dimension five is impossible and `dim(E)>=6`.

The full middle coefficient span S contains actual D of dimension three and the supplied nonzero `dv in N=Ann(W)`, where `D intersect N=0`. Hence `dim(S)>=4`. Through seven supplied columns the target middle flattening rank is three, so

`3 >= dim(E)+dim(S)-7`.

The two lower bounds force equality: E has dimension six and S dimension four. Since S contains D and dv, it equals their direct sum. This reasoning retains zero or repeated original projected factors and any zero supplied coefficient.

All four original full B_R factors and b therefore lie in the exact four-space. Their original W-live condition excludes precisely its two N elements, giving fourteen possible full values. Q retains all sixteen values, including zero and nonzero W restrictions. None of this places individual B_K factors into the four-space.

The full physical cover contains all twenty-eight SEM centers, all fifteen nonzero physical dv values per center and all seven possible common active lines. It reconstructs the full D/N direct sum and exact domain membership; all lower-rank, scalar and full N choices remain covered. The source reuses the pinned actual-geometry records of the earlier exact-middle necessity, without using its own-eight hypothesis or any later own-eight negative.

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. Freeze and ordinary round-trip replay pass. Independent review passed in 0.625 seconds: audit `d201a59f0269d8bd220cf24b7fcc0ef828de2052066913cc364d4acfc81357f5`, receipt `9c286c2fcb41e6dc8ed71acc8160300ef7c4023a0efab5533ee527cd16abe602`. It freshly rebuilt all 651 quotient planes, seven P5 spaces and 49 square exclusions, 3,584 actual image coefficients and all 420 exact full domains. Primary bytes were preserved. Lean composition is pending. No solver, global optimality, global minimum-six or new branch negative is assumed or asserted. The global certified interval remains18–19.
