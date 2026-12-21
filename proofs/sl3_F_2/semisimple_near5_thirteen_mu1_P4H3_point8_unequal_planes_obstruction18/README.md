# Unequal active planes are impossible at own-eight in the precise P4/H3 form

The precise mu-one point-seven P4/H3 form with selected `B(x)=8` cannot have unequal active opposite radical planes. The complete proof retains the original full opposite factors and all selected full lifts. It uses 318 linear separators and two exact slot-minor chains on the ten original G terms. The separately reviewed equal-plane obstruction supplies the other subcase; this package alone claims the unequal-plane negative.

The starting point is the [full P4/H3 form](../semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/README.md), with original supports I5, H3 and G10. On `W=rad(Mx)`, the selected I factors vanish and all selected H factors have common nonzero restriction beta, with `beta(x)=0`. On the central three-space `E=ker(beta|W)`, G10 alone represents the actual restriction. All original G opposite factors annihilate x. Write K8 for the selected-x-active G slots and R2 for the others. Their opposite W quotient spans are planes P,Q by the reviewed own-eight active-rank theorem. The [exact middle-domain theorem](../semisimple_near5_thirteen_mu1_P4H3_point8_exact_middle_domain18/README.md) preserves all original full middle coefficients; individual K factors are unrestricted by that coefficient-span conclusion.

## One complete first profile remains

The complete [center-conditioned ten-term census](../semisimple_central_hyperplane_ten_center_profiles_F2/README.md) has center caps eight, four and six on the three actual central-space orbits. Consequently own-eight requires the low orbit, normalized by an actual tensor automorphism to

`x=64, W=<1,4,64,128>, E=<4,64,128>, beta_D=1`.

No arbitrary GL8 action is used. The verifier checks all 84 actual low-orbit transports, all their inverses, all 43,008 physical tensor coefficients, and full functional pullbacks. Every actual SEM center has exactly three such low central spaces. The canonical basis of E is transported literally, so its first-factor count coordinates remain unchanged.

Exactly three of the 281 complete low-orbit ten-term first profiles have center weight eight. In q=1 through 7 order their counts are

`[0,2,2,0,2,2,2]`, `[1,2,2,0,1,2,2]`, `[2,2,2,0,0,2,2]`.

For unequal P,Q, the alternating three-space has zero intersection with `P tensor Q`; its image in the quotient has dimension three. On the W-cube, the I terms vanish and H is one ordinary product with selected coefficient beta. After quotienting the K block, only that H product and the two original R products remain. Therefore their three selected W coefficients `beta,B_R1|W,B_R2|W` must be independent. In the first and third count profiles the two R restrictions on E coincide, making their difference a multiple of beta on W. Those profiles are impossible. This is a restriction on full W coefficients; all their full N lifts remain free.

Only the middle profile remains. A whole-term permutation, also recorded explicitly, orders its ten original factors as

`K: [2,2,3,3,6,6,7,7], R: [1,5]`

on the E basis. Equal first factors are retained. Every first factor on E is nonzero: otherwise G10 would give at most nine terms on E, contradicting the standalone local rank-ten theorem.

## Five possible active planes per mode

The [REG/REG kernel exclusion](../semisimple_near5_thirteen_mu1_P4H3_point8_no_regular_pair_kernel18/README.md) removes one of the seven possible active planes in each opposite mode.

The remaining first profile has selected weight six at the actual regular input `68=x+4`, whose radical is exactly `<x,4>`. Its tight six-term matrix expression forces every active original full opposite factor into `Ann(<x,4>)`. Both R slots are active there. If either active K plane also annihilated 4, every G factor of that opposite family would annihilate 4. This contradicts the actual opposite flattening rank seven on E: the common radical of its three slices is exactly `<x>`. This removes the mixed kernel plane `<x,4>` independently of the REG/REG exclusion.

Using quotient input basis `[1,4,128]`, the five retained nonzero plane point sets are

`[1,2,3], [1,6,7], [2,4,6], [2,5,7], [3,4,7]`.

All ordered unequal pairs are retained, giving twenty choices. The proof never assumes that any individual projected factor is nonzero, that selected full G has small rank, or that any original K full factor lies in the compressed middle domain.

## Sixteen complete near orientations

The selected first profile has weight five at each actual SEM input `128,132,192,196`; their actual contraction ranks are four. In a five-product rank-four matrix expression, at least one opposite full active column span has dimension four and hence equals the actual image. Thus one of the two full opposite active families annihilates that input's entire radical.

Choose either such zero-radical side independently at all four inputs. This gives all sixteen orientations; if both sides qualify, either branch covers the factors. The selected regular tight-six restriction is imposed on both sides. Every slot domain is the full intersection of these actual annihilators with `Ann(x)` and, for K slots only, the full preimage of its active W plane. The verifier constructs bases from all 256 possible full covectors. Zero factors, repeated factors and every full N lift are retained.

## Full affine preimages and bounded minor certificates

For each of the twenty ordered plane pairs and sixteen orientations, introduce an arbitrary matrix in each slot's full A-domain tensor C-domain. Its coefficients in the chosen domain bases are independent variables. All 192 physical tensor coefficients on `E_B tensor V_A tensor V_C` give a linear system. This is a relaxation of the original ordinary factor products.

In 318 of the 320 cases, an explicit XOR of original coefficient rows gives the constant equation one. These are directly checked dual separators. For the other two cases, the system initially has 61 free coordinates. Each full affine preimage is parameterized with its free coordinates retained as literal unit coordinates, every original equation is checked identically, and witnessed triangular pivot equations prove the converse. No projected solution is mistaken for a full preimage.

Ordinary slot products have rank at most one in their full rectangular domain coordinates. Every two-by-two minor therefore vanishes. After substituting the complete affine parameterization, the verifier XORs explicit lists of these minor polynomials to obtain ten new linear necessities in each of two rounds, followed by a constant-one XOR. Across the two cases this is six minor rounds, six full affine preimages, and 42 checked polynomial-XOR hints. Polynomial multiplication reduces parameter squares using binary idempotence; this is valid because the ordinary factors and affine coordinates are over F2. No formal-polynomial identity over an extension field is inferred.

The contradiction already holds on the original G10 local E restriction with these necessary full domains. The other eight original factors, their unused full equations, all full selected G lifts, and all original outside frame choices need not be fixed. No solver result, global optimality, minimum-six assertion, or new live-floor premise is used after the stated ancestors.

## Reproduction and scope

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py`. `--freeze` is used only once to export the immutable geometry, certificate data and exact hashes; ordinary replay checks the frozen files. Freeze replay passed in 15.935 seconds and ordinary replay in 8.981 seconds. Independent full review passed in 2.561 seconds, rebuilding the count census, actual transports, all 320 cases and 6,400 full slot domains, 318 duals, all six affine converses with another pivot convention, and 42 minor XORs with monomial sets. Audit `68e545d25abbe997b8678ea90089d58e1cbc49a7a4037d9216a62d409dd1e8d8`; receipt `9de27f1d47c3ff14dd02e05eadb067bd268cee7f8172cc7a94f234c78d5ea7fd`. Primary bytes were preserved. Lean composition is pending. Combining the reviewed equal-plane negative and this complete unequal-plane negative excludes precise P4/H3 own-eight. Remaining point-seven orientations and global exact rank are not claimed here.
