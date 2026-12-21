"""Exact completed two-leaf J3 composition with original physical roles.
No negative implementation is imported or executed. Only positive literal
arithmetic was copied from the separately accepted regular-pair primary.
"""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import argparse,hashlib,json,time
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
WB=[1,4,64,128]
UNITS=[1<<i for i in range(8)]
ANNX=[1,2,4,8,16,32,128]
X=64
SPEC='67d38ddbd59ccba87473ae74670f695738f76f5fda53667c02993eb1aa01eba0'
LEAVES=['semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18', 'semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18']
DEPENDENCIES={'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18/README.md': 'f96e58f5bfb42bc323c12131d7afd7b8d362f8e8b64e994c1ffd87b05a4fb5d7', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18/verify.py': 'c49d9eb86b7ccf871a97f9dba87966766e278d828ca25410986e16063d3f3a6b', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18/data.json': '639b44e380ab3b3b08ed2eddbaf8833eed8a847f4a1102299a0314f2caa25317', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18/verification.json': 'edff4f42168935e5ad0dfa3ffab38d94e86ec5bda1fd5c735a2826eb2127f666', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md': '5d40aa09713eebe5a2bf03a84111def44bcc279ccfc225eb8a817ed0f87d496f', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18/independent_audit.py': '8d247eccac48518229932cc3ec77ec45e7bec68f2e111c306e1f5a7e66b52729', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18/independent_geometry.py': '58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18/independent_verification.json': '70e271d7c44d1a0721d9ca10e0c3e9fce54399fd3336e4673f5177f6c10cc014', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18/INDEPENDENT_REVIEW.md': '9a4ecb264c379057edc65c90c565b9df209cee726f6310dd1d47011bd6b7852e', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18/ordinary_replay.json': 'd9d8149e61e30801e396f334bff3e4ede5420872afdf4405fff97a92e54e9055', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18/parent_audit.json': 'd40884a8b91fdb974ab71fa500026fba9417edd19c281ba863816358a3d3e7c4', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18/ROOT_REPLAY.md': '93a6c02e7ee88ba15a5da01018cdab79f59c58a59c3635251acd7e4eac3900b6', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18/README.md': '1ae20923a2ecd6ec1385ea504693265e107860a92fbbb3e32baa9edb76da97e5', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18/verify.py': '5f44ca5cae067ff1a0a73089c7f4c2db0bc8966121ae816ff56c9cefeb4fe842', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18/data.json': '7ca54dac88617b64ea28d7ecaf37fbd934d7587b7306af7ba7ad051c13c5a2a3', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18/verification.json': '0725d7538327893e339a4c8ea291b4a7f315465a52fe7cc23cc3823436c305c6', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md': '6ccc13302e54fd3d3e9c3408554c99453ff163fbd908082bf4cc907bdd28eaa2', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18/independent_audit.py': 'd3656850519e416d26e61c21a975bf418bbe2e6e5e5353cbf8834fbc6fcabf3b', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18/independent_geometry.py': '58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18/independent_verification.json': '983397636f6aedd02fa4873ddd38364613a165b90b6393aa47e700975b93ec31', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18/INDEPENDENT_REVIEW.md': '282321dc61cd004ed45b52066d0cc6e27c1477350c1936e59485ca0620efc295', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18/ordinary_replay.json': 'a0f629fe6bb4e7ac34ab9e7790cb94a4797c9f0ffda9d5c1f0896a97b5f041db', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18/parent_audit.json': '6771d572e9b6bec278abf812ecb994b7bab4e17fcd9f9d413be2f7cfbff03c87', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18/ROOT_REPLAY.md': '9d1d5b6a56eea63762db5765c391c05e16f0e366f90d5fb019925c6a88773a0e'}

def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, word):
    r = 0
    for i, b in enumerate(bs):
        if word >> i & 1:
            r ^= b
    return r


def span(bs):
    r = {0}
    for b in bs:
        r |= {x ^ b for x in tuple(r)}
    return r


def reduced(vs):
    p = {}
    for v in vs:
        for j in sorted(p, reverse=True):
            if v >> j & 1:
                v ^= p[j]
        if v:
            j = v.bit_length()-1
            for k in p:
                if p[k] >> j & 1:
                    p[k] ^= v
            p[j] = v
    return tuple(p[j] for j in sorted(p, reverse=True))


def rank(vs):
    return len(reduced(vs))


def ann(bs):
    bs = tuple(bs)
    return {v for v in range(256) if all(not dot(v, b) for b in bs)}


def subspaces(axes, k):
    for piv in combinations(range(len(axes)), k):
        free = [(i, j) for i, p in enumerate(piv)
                for j in range(p+1, len(axes)) if j not in piv]
        for word in range(1 << len(free)):
            rows = [1 << p for p in piv]
            for bit, (i, j) in enumerate(free):
                if word >> bit & 1:
                    rows[i] |= 1 << j
            yield [lin(axes, v) for v in rows]


def mul(a, b):
    r = 0
    for i, j, k in product(range(3), repeat=3):
        r ^= ((a >> (3*i+k) & 1) & (b >> (3*k+j) & 1)) << (3*i+j)
    return r


def trace(a):
    return (a ^ (a >> 4) ^ (a >> 8)) & 1


def actual():
    bm = [2, 4, 8, 32, 64, 128, 17, 272]
    primitive = [[sum(trace(mul(mul(a, b) ^ mul(b, a), c)) << i
                      for i, c in enumerate(bm)) for b in bm] for a in bm]
    table = [[lin([lin(row, b) for row in primitive], a) for b in range(256)]
             for a in range(256)]
    assert all(table[a][b] == table[b][a] for a in range(256) for b in range(256))
    return table


def full_transports(T):
    bm = [2, 4, 8, 32, 64, 128, 17, 272]
    mats = [lin(bm, word) for word in range(256)]
    coord = {m: i for i, m in enumerate(mats)}
    assert len(coord) == 256
    gl = []
    for cols in product(range(1, 8), repeat=3):
        if rank(cols) != 3:
            continue
        g = sum(((cols[j] >> i) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))
        invcols = [next(v for v in range(1, 8) if lin(cols, v) == 1 << i) for i in range(3)]
        gi = sum(((invcols[j] >> i) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))
        assert mul(g, gi) == mul(gi, g) == 273
        gl.append((g, gi))
    assert len(gl) == 168
    out, trace_cells, dual_cells = [], 0, 0
    for x in range(1, 256):
        if mul(mats[x], mats[x]) != mats[x] or rank(T[x][a] for a in UNITS) != 4:
            continue
        g, gi = next((g, gi) for g, gi in gl if mul(mul(g, mats[x]), gi) == mats[X])
        images = [coord[mul(mul(g, mats[a]), gi)] for a in UNITS]
        back = [coord[mul(mul(gi, mats[a]), g)] for a in UNITS]
        dualinv = {sum(dot(c, v) << i for i, v in enumerate(images)): c for c in range(256)}
        dual = [dualinv[a] for a in UNITS]
        assert lin(images, x) == X and all(lin(back, lin(images, v)) == v for v in range(256))
        assert {lin(images, v) for v in ann(T[x][a] for a in UNITS)} == span(WB)
        for i, j, k in product(range(8), repeat=3):
            assert dot(T[images[i]][images[j]], images[k]) == dot(T[UNITS[i]][UNITS[j]], UNITS[k])
            trace_cells += 1
        for c, i in product(range(256), range(8)):
            assert dot(lin(dual, c), images[i]) == dot(c, UNITS[i])
            dual_cells += 1
        out.append(dict(actual_semisimple_center=x, full_input_images=images,
                        full_inverse_input_images=back, full_original_covector_images=dual))
    assert len(out) == 28 and (trace_cells, dual_cells) == (14336, 57344)
    return out, trace_cells, dual_cells


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):return json.loads(p.read_text())


def leaf(n):
    h=ROOT/'proofs/sl3_F_2'/n;o=ROOT/'results/sl3_F_2'/n
    root=read(o/'parent_audit.json');ordinary=read(o/'ordinary_replay.json');data=read(h/'data.json')
    assert root['status']=='MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
    assert root['historical_frozen_bytes_and_receipts_preserved'] and root['full_primary_specification_source_helpers_and_peer_read'] and root['full_mathematical_original_factor_scope_review_pass']
    assert root['certified_interval']==[18,19] and root['formal_pending'] and not root['production_admitted'] and root['global_rank_claim'] is None
    assert len(root['runs'])==2 and all(r['complete_semantic_receipt_match']for r in root['runs'])
    for f,hsh in root['frozen_pins'].items():assert DEPENDENCIES[str((h/f).relative_to(ROOT))]==hsh
    assert ordinary['complete_semantic_receipt_match_except_timing'] and ordinary['all_frozen_bytes_unchanged'] and ordinary['primary_ordinary_complete']
    primary=read(h/'verification.json');peer=read(h/'independent_verification.json')
    assert {k:v for k,v in primary.items()if k!='seconds'}=={k:v for k,v in ordinary['ordinary_complete_result'].items()if k!='seconds'}
    assert peer['subject_bytes_unchanged'] and peer['subject_hashes']==ordinary['frozen_pins']
    assert peer['global_rank_claim'] is None and peer['formal_pending'] and not peer['production_admitted']
    assert not data['immutable_dependencies'] and not data['negative_mathematical_predecessors']
    assert data['global_certified_interval']==[18,19] and data['global_rank_claim'] is None
    assert data['formal_pending'] and not data['production_admitted'] and not data['J2_excluded'] and not data['whole_H10_excluded']
    return data,root


def compute():
    assert sha(HERE/'README.md')==SPEC
    for p,h in DEPENDENCIES.items():assert sha(ROOT/p)==h,p
    mixed,mroot=leaf(LEAVES[0]);regular,rroot=leaf(LEAVES[1])
    assert mroot['precise_H10_mixed_J3_excluded'] and mixed['precise_H10_mixed_J3_excluded']
    assert rroot['all9_regular_regular_J3_excluded'] and regular['all9_regular_regular_J3_excluded']
    T=actual();rows={v:[T[v][u]for u in UNITS]for v in range(256)}
    ranks={v:rank(rs)for v,rs in rows.items()}
    assert Counter(ranks[v]for v in range(1,256))=={4:49,6:206}
    assert ann(rows[X])==span(WB)
    domains=[];j3={};census=Counter()
    for si,S in enumerate(subspaces(ANNX,6)):
        E=ann(S);v=min(E-{0,X});z=v^X;J=[T[v][w]for w in WB];j=rank(J);rr=sorted([ranks[v],ranks[z]])
        rec=dict(S6_index=si,full_original_S6_basis=S,full_E2_basis=[X,v],all4_actual_Wx_full_third_outputs=J,actual_J_rank=j,actual_non_source_point_ranks=rr)
        domains.append(rec);census['J'+str(j)]+=1
        if j==3:
            assert rr in [[4,6],[6,6]]
            kind='mixed'if rr==[4,6]else'regular_regular';census[kind]+=1
            rec=dict(rec,completed_leaf_kind=kind,completed_leaf_name=LEAVES[0 if kind=='mixed'else 1])
            assert tuple(sorted(E))not in j3;j3[tuple(sorted(E))]=rec
    assert len(domains)==127 and len(j3)==36 and census=={'J2':13,'J3':36,'J4':78,'mixed':27,'regular_regular':9}
    ms={tuple(sorted(span([X,d['y']]))):d for d in mixed['all27_actual_mixed_cross_space_contexts']}
    rs={tuple(sorted(span(d['full_E2_basis']))):d for d in regular['all9_canonical_regular_regular_J3_contexts']}
    assert len(ms)==27 and len(rs)==9 and not(set(ms)&set(rs))and set(ms)|set(rs)==set(j3)
    bindings=[]
    for E,d in j3.items():
        v=d['full_E2_basis'][1];S=span(d['full_original_S6_basis']);J=span(d['all4_actual_Wx_full_third_outputs'])
        if E in ms:
            m=ms[E];assert m['x']==X and m['S6_index']==d['S6_index']and ranks[m['y']]==4 and ranks[m['z']]==6
            assert ann(S)==set(E) and span(m['actual_full_Q3_basis'])==J and len(m['actual_L6_basis'])==6
            assert all(not dot(c,w)for c in J for w in span(m['physical_Wy_basis']))
        else:
            r=rs[E];assert span(r['full_original_S6_basis'])==S and r['S6_index']==d['S6_index']and r['v']==v
            assert span(r['all4_actual_Wx_third_outputs'])==J and r['actual_non_source_contraction_ranks']==[6,6]
        bindings.append(dict(d,arbitrary_original_circuit_words=list(range(1,32))))
    normal,nt,nd=full_transports(T)
    assert normal==regular['all28_full_input_inverse_covector_normalizations']==mixed['actual_complete_input_inverse_covector_transport_cover']['all28_actual_source_normalizations']
    physical={}
    for ni,n in enumerate(normal):
        x=n['actual_semisimple_center'];back=n['full_inverse_input_images'];im=n['full_input_images'];du=n['full_original_covector_images']
        wx=[lin(back,w)for w in WB]
        for E,d in j3.items():
            origE={lin(back,e)for e in E};v=min(origE-{0,x});z=v^x
            key=(x,tuple(sorted(origE)));assert key not in physical
            S=list(reduced(ann(origE)));assert rank(S)==6 and ann(S)==origE
            assert {lin(du,a)for a in span(S)}==span(d['full_original_S6_basis'])
            J=span(T[v][w]for w in wx);assert len(J)==8 and {lin(du,a)for a in J}==span(d['all4_actual_Wx_full_third_outputs'])
            assert sorted([ranks[v],ranks[z]])==d['actual_non_source_point_ranks']
            physical[key]=dict(original_SEM_x=x,full_original_E2_basis=[x,v],full_original_S6_basis=S,normalization_index=ni,canonical_S6_index=d['S6_index'],completed_leaf_kind=d['completed_leaf_kind'],completed_leaf_name=d['completed_leaf_name'],actual_full_Q3_basis=list(reduced(J)))
    mkeys=set()
    for m in mixed['actual_complete_input_inverse_covector_transport_cover']['all756_original_mixed_physical_pair_bindings']:
        x,y=m['original_SEM_x'],m['original_low_rank4_y'];key=(x,tuple(sorted(span([x,y]))))
        assert key not in mkeys and key in physical and physical[key]['completed_leaf_kind']=='mixed';mkeys.add(key)
        assert ranks[y]==4 and ranks[x^y]==6
    rkeys=set()
    for r in regular['all252_original_physical_regular_pair_bindings']:
        x,v,z=r['original_SEM_x'],r['original_v'],r['original_z'];key=(x,tuple(sorted([0,x,v,z])))
        assert key not in rkeys and key in physical and physical[key]['completed_leaf_kind']=='regular_regular';rkeys.add(key)
        assert ann(r['full_original_S6_basis'])==set(key[1])
    assert len(mkeys)==756 and len(rkeys)==252 and not(mkeys&rkeys)and mkeys|rkeys==set(physical)and len(physical)==1008
    expected=set()
    for n in normal:
        x=n['actual_semisimple_center'];wx=ann(rows[x])
        for v in range(1,256):
            z=v^x
            if not z or v>=z:continue
            if rank(T[v][w]for w in wx)==3:expected.add((x,tuple(sorted([0,x,v,z]))))
    assert expected==set(physical)
    symmetry=0
    for p in permutations(range(3)):
        for a in product(UNITS,repeat=3):
            assert dot(T[a[0]][a[1]],a[2])==dot(T[a[p[0]]][a[p[1]]],a[p[2]])
            symmetry+=1
    assert symmetry==3072
    for p,h in DEPENDENCIES.items():assert sha(ROOT/p)==h,p
    out=dict(schema_version=1,scope='Complete binary precise same-original H10/G3 J3 plane exclusion, AH6/BH_W4; J2 and wholeH10 remain separate',mathematical_specification_sha256=SPEC,immutable_dependencies=DEPENDENCIES,negative_mathematical_predecessors=LEAVES,
        no_negative_leaf_imported_or_executed=True,all_leaf_primary_ordinary_peer_restored_root_provenance_authenticated=True,
        all127_actual_S6_planes=domains,exact_plane_census=dict(census),all36_canonical_same_original_leaf_bindings=bindings,
        all28_full_input_inverse_covector_normalizations=normal,full_trace_transport_coefficients=nt,full_original_covector_pairings=nd,
        all1008_original_physical_J3_plane_bindings=[physical[k]for k in sorted(physical)],mixed_physical_pairs=756,regular_physical_pairs=252,
        identical_original_interface=dict(I_count=5,H_count=10,G_count=3,source='original_A',selected='original_B',other='original_C',full_AH_rank=6,restricted_BH_Wx_rank=4,all_BH_Wx_nonzero=True,C_H_x=1,C_G_x=0,A_I_x=1,A_H_G_x=0,B_I_Wx_zero=True,original_H_zero_AB_product=True),
        all31_original_circuit_words_retained=list(range(1,32)),all6_original_family_role_permutations=[list(p)for p in permutations(range(3))],whole_family_symmetry_coefficients=symmetry,
        no_source_weight4or5_split=True,no_selected_own_point_floor_inferred=True,all_zero_equal_allowed_restrictions_and_invisible_lifts_preserved=True,
        complete_precise_H10_J3_excluded=True,J2_excluded=False,J4_prefix_reproved=False,whole_H10_excluded=False,whole_mu1_excluded=False,
        formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
    assert out==json.loads(json.dumps(out))
    return out


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--preflight',action='store_true');ap.add_argument('--freeze',action='store_true');a=ap.parse_args();assert not(a.preflight and a.freeze)
    start=time.monotonic();data=compute()
    if a.freeze:
        assert not(HERE/'data.json').exists()and not(HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    elif not a.preflight:assert data==read(HERE/'data.json')
    out=dict(status='COMPLETE_SAME_ORIGINAL_H10_J3_TWO_LEAF_PHYSICAL_COMPOSITION_PASS',source_sha256=sha(HERE/'verify.py'),mathematical_specification_sha256=SPEC,data_sha256=sha(HERE/'data.json')if(HERE/'data.json').exists()else None,immutable_dependency_files=len(DEPENDENCIES),canonical_planes=127,canonical_J3=36,canonical_mixed=27,canonical_regular_regular=9,source_normalizations=28,physical_J3_planes=1008,physical_mixed=756,physical_regular_regular=252,original_circuit_words=31,whole_family_role_permutations=6,negative_leaf_verifier_calls=0,complete_precise_H10_J3_excluded=True,J2_or_whole_H10_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-start)
    if a.freeze:(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))


if __name__=='__main__':main()
