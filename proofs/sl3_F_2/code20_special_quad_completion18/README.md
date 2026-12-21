# The code20 branch with four semisimple low inputs is impossible

The distinguished code20 four-exception branch cannot occur when all four
exceptional physical inputs are semisimple. This closes the last exact-four
branch under the no-flag-weight-six premise. Combined with the reviewed code
reductions, every selected minimum-six family with no flag weight six requires
at least FIVE semisimple weight-six inputs. It does not exclude such families
with five or more, assume minimum six globally, or establish rank nineteen.

The proof uses exact rank-one slot products beyond the earlier homogeneous
six-space relaxation. It permits arbitrary free-slot factors; no independence
premise is invented for the two slots inactive at retained tight inputs.
The finite completion leaf has652 matrices and explicit minor certificates.

## Frozen canonical setup

Use the code20 selected columns q, its distinguished inputs E={1,3,29,225},
p=120,l=1, and U=ker(p) intersect ker(l). The earlier nineteen-certificate
proof gives the actual restriction H in hook basis

    [4,2,40,30,100,254], H012=H034=1.

All retained weight-six inputs outside E have full contraction rank six.
The sixteen regular slot domains D_t have dimension three and contain
L=span(p,l); the two slots2 and5 have full domains. The restriction of each
regular domain to U is one-dimensional. Choose its explicit nonzero generator
r_t|U as in data.json. Thus

    b_t|U=beta_t r_t|U, c_t|U=gamma_t r_t|U,
    beta_t,gamma_t in F2.

## Every regular slot has both nonzero restricted factors

The free selected columns q2=121 and q5=1 vanish on U. Therefore

    H=sum_regular_t mu_t (q_t|U) tensor (r_t|U) tensor (r_t|U),
    mu_t=beta_t gamma_t.

The sixteen displayed tensor columns are independent and their sum is H.
Sixteen direct XOR row certificates of their216 entry equations force
mu_t=1 individually. Since the field is F2, beta_t=gamma_t=1. Consequently
all regular opposite restrictions are fixed, equal to r_t|U. This conclusion
comes from exact products and is stronger than an arbitrary slot-matrix
relaxation. No opposite-family code-distance premise is needed.

## Four fixed rank-two blocks and one common free completion

For each e_i in E, let G_i be its four active regular slots. They partition
all sixteen regular slots; the two free slots2 and5 are active at EVERY e_i.
The fixed regular contribution to S(e_i,U,U) is

    R_i=sum_(t in G_i) (r_t|U) tensor (r_t|U).

Direct finite arithmetic gives all four R_i alternating of rank two, and

    dim(sum_i rowspace(R_i))=3.

The data has explicit two-vector bases for each R_i and a common three-vector
basis spanning every one of their24 rows. These statements are interpreted
in one common U coordinate basis. Changing U coordinates transforms all four
matrices by the same congruence, preserving both their ranks and the combined
row-space dimension. Permuting the four e_i also preserves these invariants.

The common remaining contribution is

    N=(b2|U) tensor (c2|U) + (b5|U) tensor (c5|U),

with rank at most two. For all four inputs the actual restricted matrix is
M_i=R_i+N. Since M_i and R_i are alternating, N is alternating. Every actual
branch therefore supplies ONE alternating rank-at-most-two matrix N for which
all four M_i+N have rank two and their combined row space has dimension three.
No full-factor or free-pair independence assumption is used.

## Complete physical host coverage

The reviewed code20_special_quad_hosts18 package enumerates all735 candidate
maximal-isotropic six-spaces at rank-four sum inputs. The forced hook census
and retained-low transversal leave21 actual hosts, all with a flag sum. Under
the no-flag-weight-six premise, the four e_i must be semisimple points in one
nonzero U coset summing to that flag. The complete finite cover gives exactly
42 unordered physical(host,quad) configurations.

The separately checked code20_special_quad_host_symmetry18 package transports
ALL42 configurations through actual tensor automorphisms to

    z=1, U=span(1,2,32,64,24,128),
    E={72,74,200,203}.

Those maps need not fix the ordering of the four points: the combined row-space
condition is permutation invariant. Nor do they enumerate a whole GL8 code
identification. The completion obstruction only uses four restricted actual
matrices and simultaneous-congruence invariants, so the unordered actual
host/quad cover suffices. The actual six-dimensional basis transport is
invertible, preserving all ranks and dimensions used here.

## Every rank-at-most-two alternating completion is checked

In the canonical host the four actual restricted matrices have rank four.
An alternating six-by-six binary matrix of rank at most two is either zero or

    N=u tensor v + v tensor u, u,v in F2^6.

Here is a direct completeness proof. For nonzero N choose i,j with N_ij=1.
Columns u=N_col_i and v=N_col_j are independent, since their i,j entries
are respectively(0,1) and(1,0). Every column is in their span by rank at most
two. Its coefficients are uniquely read from those same i,j entries; symmetry
then gives N=u tensor v+v tensor u. Thus every possible N is covered by all4096
binary pairs(u,v). Deduplicating them gives exactly652 matrices, including zero.
The finite table includes the complete4096-pair-to-matrix index map and explicit
outer-pair representatives, so no missing rank-two matrix is presumed away.

For648 of these652 N, at least one M_i+N has rank greater than two. A recorded
three-by-three submatrix has determinant one, directly contradicting rank at
most two. For the remaining FOUR N, all four completed matrices have rank two,
but their24-row union has rank FOUR. A recorded four-by-four minor of that
stacked matrix has determinant one. This contradicts the required common
three-dimensional row span. All minors are evaluated by their six- or twenty-
four-term determinant sums in F2, not by a trusted external rank computation.

Hence no possible N meets the actual product invariants. This excludes the
canonical configuration, and the complete42-host transport cover excludes the
entire distinguished branch with four semisimple inputs.

## Verification, controls and remaining scope

verify.py reconstructs the sixteen product columns and all sixteen scalar
certificates, checks the four source block invariants, computes the canonical
actual matrices directly from packed3x3 trace brackets, verifies the full652
completion list and4096 pair map, and replays all652 contradiction minors.
As a positive control, the source R_i themselves admit N=0 with ranks two and
combined dimension three; the obstruction is specific to the actual matrices.
Agent1 independently replayed all42 literal host/quad cases, finding four
rank-two completions per case and combined dimension four in all168 survivors.
No actual product algorithm is inferred from a relaxation or control.

The frozen host and symmetry data hashes are recorded as inherited dependencies.
This is a binary finite proof; its652-case matrix enumeration is not claimed
complete over an algebraic closure. Formal composition and all production
admission remain pending Agent3 and Agent1. The global ordinary interval remains
18–19. The code19 family already requires at least five rank-four low inputs;
under the no-flag/minimum-six branch the result here gives the same five-
semisimple-input lower count for code20. General flag/semisimple weights4/5/6
and the cases with five or more semisimple low inputs remain unresolved.
