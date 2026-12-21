"""Positive calibration of the proof-first Cartan tight-four cross obstruction.

Every negative predecessor is exact immutable metadata only. No negative
verifier or exploratory output is imported or executed. The local code
calibrates the actual restricted spaces and the proof's finite original
factor/readout interfaces, not unrelated ten-column model enumeration.
"""
from pathlib import Path
from itertools import combinations, permutations, product
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import math
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
X=64
WB=[1,4,64,128]
NB=[2,8,16,32]
UNITS=[1<<i for i in range(8)]
BM=[2,4,8,32,64,128,17,272]
GRAPH_SHA='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
PINS={'proofs/sl3_F_2/semisimple_minimal12_exclusion18/data.json': '025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/verify.py': '77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/README.md': '2e285635ccc5e4de2d310fd78a18fa11b9f19dccbcc2e724199b2db5bec18e3b', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/verification.json': '4f2cf0ff392280a1bdff6f36bcaeec5341a0d494fed612b497ad1a38d93d8ef9', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/independent_audit.py': 'd161ebc630fd2f755f462196b2e235646d814f28aebf43bcdca97826493ceeba', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/independent_audit.json': '096b7cb85523ab6b2582f96e466febb826c1ae46fa8162a13940d3fce21606f4', 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/INDEPENDENT_REVIEW.md': 'ca35eefcf90adcdcf9e57afae3882f70f4b672d1ea827756ae5af238f1d050f9', 'results/sl3_F_2/semisimple_minimal12_exclusion18/parent_audit.json': '977794f066cd3dec6f16e397b799e95a227312ebfc9548696e66160e1c8743fe', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/data.json': 'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/verify.py': 'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/README.md': '29edc1acae06ae1cbe4dc4fc66bc31b4238c3f1dc38dad595ac2db8f5cefc238', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/verification.json': 'a93a1a033d399a12f0b6f12f69c2ecd141c8169f90789518aca87078d58a1361', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/independent_audit.py': '6cf67ee2e2c6cf72d9e55497fad58f7788888ab36c9523aa8aa66a44d46fdbf8', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/independent_audit.json': '3d3635b551414f9ac3803e305034f18ea84a206dec24c503ed8347b54bdced3d', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/INDEPENDENT_REVIEW.md': '7a2c5de82136be2c8c626fdca0a1b404c07b7a1b5f05bac5e5d0b5f67b0c4213', 'results/sl3_F_2/semisimple_near5_thirteen_zero_mu_small_support18/parent_audit.json': '47c3d872c2dfaa6213e220a9e55fbddd14c7fd0dd3825bf5b0a9d8df6e4b6393', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/data.json': 'e74411038a17c97e7832798fdc27764cd987375956313393de9da4909f3d3d51', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/verify.py': 'eb3c73124782d2c005bcb812691b6bd956cef43d6933ca32378aa5dba9dabad9', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/README.md': 'e8e9ec09615c2f5896198aeb69cf99d1e294b13f37ac88e56c281fef0119e2bc', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/verification.json': '5e428c3a883114c62ff42d69b2f42c25c5ae6cd5fbac742646c8d231600bee88', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/independent_audit.py': '4a3b19b753c59c515ce1acc103ae4564fdacecce7618501eddf853e916f2b011', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/independent_audit.json': 'c7cb09c123c3a0307b84f6147fb06eed0daab02e1f30bfceba3001d589688a25', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/INDEPENDENT_REVIEW.md': 'cae07de0e9d330d3434651f1b3b1d2eda2ff24ed0fcc5cbb584edc129a75b0be', 'results/sl3_F_2/semisimple_near5_thirteen_zero_mu_point8_obstruction18/parent_audit.json': '0a8d9b22b9663dda6ed5b09c8fd970526ad7a94bc8fe64e0c28773cb4b48dee7', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/data.json': 'c6e0b36963b2690f3770d1800c8e6ae46469f85fe28c6aab8a8bea9e8d4905bb', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/verify.py': '26ef0eef2ced5f0ccdae91235c0c3198e7caa7d42c1093f4f89a90a5d3d2ea75', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/README.md': '60978df834747b40bd123385cbc54e0de2cba2283197eac1bf261017fe567e37', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/verification.json': '0ee1a2803bd5bbba1a2f402b25eebddabb1dd97e57a21792328f1f5f8a97bcc1', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/independent_audit.py': 'b740198a3d29f8bacd0e9688cfe6795b8ac4a90a751f8eefd0c19258f17b5ce3', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/independent_audit.json': '4a035a687a9fc57cce7839c8ff78c09db4877d552509b76ffddc74df27e05ce8', 'proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/INDEPENDENT_REVIEW.md': 'b4bb96a17390ffc738e23bd28a04c79b52e8e51b86468dd96a21a4e946857611', 'results/sl3_F_2/semisimple_near5_thirteen_zero_mu_point9_obstruction18/parent_audit.json': '5bcfb49ac990bbe7a35e05bb945ad25e2e064a0b6f50766f24a70d0d12d98b49', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/data.json': '1e8a2bde5ee8d4ab9687174d33587fd4b0905b6567e22dbed4079262c892256e', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/verify.py': '5333cef795f77bea23ae3955adebf66b7f24ba7c83b673b30772049eb7d3d24f', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/README.md': '3ed0151911642c53e0b3d70d14e02cb995f56781af7ab9f3d75615c4794130ee', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/verification.json': '744464cc8a6e1681e1c18405b83e062c7905b205268a5441023eae75279d3f6d', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/independent_audit.py': '01c8ec8eff2944117296f9fdae019deae7a768adb8b886acd985d1f1a9df50e9', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/independent_audit.json': '49e23dc423aa1086e968bac83eb41c061dcc886d9a4f423bc76ee8f069c4e173', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/INDEPENDENT_REVIEW.md': 'ffe7eaadb9695f05037e7414a8a8e05add1b9313a538e799ee24cce596c6ced5', 'results/sl3_F_2/semisimple_near5_thirteen_mu1_H9_complete_obstruction18/parent_audit.json': 'ef1abe510fe9e45ad13eb0bd6efc05fb91d72e99fc521fea865382f3e364ebc4', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/README.md': 'a732def4051bca600ce75c87e49d546566add91b1a8fa4ff2d185da98566b30e', 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md': '74631a96f6560e44799fedda83d56945260dfcba7b4a7752b282850132e2963d'}

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, word):
    out = 0
    for i, b in enumerate(bs):
        if word >> i & 1:
            out ^= b
    return out


def basis(vs):
    pivots = {}
    for v in sorted(vs):
        while v:
            j = v.bit_length()-1
            if j in pivots:
                v ^= pivots[j]
            else:
                pivots[j] = v
                break
    return [pivots[j] for j in sorted(pivots, reverse=True)]


def rank(vs):
    return len(basis(vs))


def span(bs):
    return [lin(bs, word) for word in range(1 << len(bs))]


def ann(bs):
    return [v for v in range(256) if all(not dot(v, b) for b in bs)]


def mul(a, b):
    out = 0
    for i, j, k in product(range(3), repeat=3):
        out ^= ((a >> (3*i+k) & 1) & (b >> (3*k+j) & 1)) << (3*i+j)
    return out


def trace(a):
    return (a ^ (a >> 4) ^ (a >> 8)) & 1


def encode(a):
    assert trace(a) == 0
    return (sum(((a >> j) & 1) << i for i, j in enumerate([1, 2, 3, 5, 6, 7]))
            + ((a & 1) << 6) + (((a >> 8) & 1) << 7))


def actual():
    matrices = [lin(BM, a) for a in range(256)]
    assert all(encode(matrices[a]) == a for a in range(256))
    primitive = [[sum(trace(mul(mul(a, b) ^ mul(b, a), c)) << i
                      for i, c in enumerate(BM)) for b in BM] for a in BM]
    table = [[lin([lin(row, b) for row in primitive], a) for b in range(256)]
             for a in range(256)]
    assert all(table[a][a] == 0 and table[a][b] == table[b][a]
               for a in range(256) for b in range(256))
    gram = [sum(trace(mul(a, b)) << j for j, b in enumerate(BM)) for a in BM]
    assert rank(gram) == 8
    return matrices, primitive, table, gram


def outer8(b, c):
    return sum(c << (8*i) for i in range(8) if b >> i & 1)


def positive_minor(rows, d, width=8):
    inds, chosen = [], []
    for i, row in enumerate(rows):
        if rank(chosen+[row]) > len(chosen):
            inds.append(i)
            chosen.append(row)
        if len(chosen) == d:
            break
    assert len(chosen) == d
    for cs in combinations(range(width), d):
        square = [sum(((r >> c) & 1) << j for j, c in enumerate(cs)) for r in chosen]
        if rank(square) == d:
            return dict(row_indices=inds, column_indices=list(cs),
                        literal_square_rows=square, determinant_F2=1)
    raise AssertionError('missing positive minor')


def inverse_form(T, x):
    N = basis(T[x][u] for u in UNITS)
    W = basis(ann(N))
    assert len(N) == len(W) == 4
    lifts = {}
    for d in range(256):
        lifts.setdefault(T[x][d], d)
    assert set(lifts) == set(span(N))
    assert all(T[x][lifts[c]] == c for c in span(N))
    form = [[dot(b, lifts[c]) for c in span(N)] for b in span(N)]
    assert all(form[i][i] == 0 and form[i][j] == form[j][i]
               for i in range(16) for j in range(16))
    assert rank([sum(dot(b, lifts[c]) << j for j, c in enumerate(N)) for b in N]) == 4
    return N, W, lifts, form



def authenticate_inputs():
    pins = dict(PINS)
    pins[str((HERE/'dependency_graph.py').relative_to(ROOT))] = GRAPH_SHA
    for path, expected in pins.items():
        assert sha(ROOT/path) == expected, path
    names = ['semisimple_minimal12_exclusion18',
             'semisimple_near5_thirteen_zero_mu_small_support18',
             'semisimple_near5_thirteen_zero_mu_point8_obstruction18',
             'semisimple_near5_thirteen_zero_mu_point9_obstruction18',
             'semisimple_near5_thirteen_mu1_H9_complete_obstruction18']
    inputs = {}
    for name in names:
        rel = 'proofs/sl3_F_2/'+name+'/'
        d, p, q = [read(ROOT/(rel+f)) for f in
                   ['data.json', 'verification.json', 'independent_audit.json']]
        parent = read(ROOT/('results/sl3_F_2/'+name+'/parent_audit.json'))
        assert p['data_sha256'] == pins[rel+'data.json']
        assert p.get('source_sha256', p.get('verifier_sha256')) == pins[rel+'verify.py']
        assert q.get('subject_data_sha256', q.get('data_sha256')) == pins[rel+'data.json']
        assert q.get('subject_source_sha256', q.get('primary_source_sha256')) == pins[rel+'verify.py']
        assert q.get('audit_source_sha256', q.get('independent_source_sha256')) == pins[rel+'independent_audit.py']
        assert p['status'].endswith('_PASS') and q['status'].endswith('_PASS')
        assert parent['status'] == 'MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
        inputs[name] = d
    sem = inputs[names[0]]
    assert len(sem['all84_ownSEM_live13_instances']) == 84
    assert sem['inherited_ordinary_SEM_restriction_lower'] == 12
    assert not sem['ordinary_SEM_restriction_rank13_claim']
    assert not sem['solver_result_used_as_premise']
    small, h8, h9, mu1 = [inputs[n] for n in names[1:]]
    assert small['field'] == h9['field'] == 'F2'
    assert 'weights5,6,7 excluded' in small['scope']
    assert h8['complete_precise_zero_mu_otherC8_exclusion']
    assert h8['precise_zero_mu_other_C_point_lower_bound'] == 9
    assert 'exclude precise zero-mu Cx9' in h9['scope']
    assert mu1['complete_precise_mu1_H9_original_factor_exclusion']
    assert mu1['precise_mu1_inside_H_lower_bound'] == 10
    assert mu1['precise_mu1_fixed_other_C_point_lower_bound'] == 11
    assert mu1['selected_own_B_point_lower_bound'] is None
    spec = importlib.util.spec_from_file_location('owned_declared_dependency_graph', HERE/'dependency_graph.py')
    graph = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(graph)
    closure = graph.compute(pins)
    assert not closure['errors'] and closure['all_transitive_shortcuts_redundant']
    return pins, closure, dict(
        original_source_selected_other_roles=['A','B','C'],
        SEM_full_decomposition_radical_live_lower=13,
        SEM_intrinsic_restriction_rank13_claim=False,
        precise_mu1_inside_H_lower_bound=10,
        precise_zero_mu_other_C_point_lower_bound=10,
        zero_mu_lower10_exact_completed_components=names[1:4],
        selected_own_B_point_lower_bound=None,
        constituent_negative_verifiers_executed=False,
        large_support_bridge_is_in_completed_point9_input=True)




def kernel(cols):
    pivots,out={},[]
    for i,c in enumerate(cols):
        w=1<<i
        while c:
            j=c.bit_length()-1
            if j in pivots:
                c^=pivots[j][0];w^=pivots[j][1]
            else:
                pivots[j]=(c,w);break
        if not c:
            out.append(w)
    assert all(not lin(cols,w) for w in out)
    return out


def annihilator_rows(rows,width):
    cols=[sum(dot(r,1<<j)<<i for i,r in enumerate(rows)) for j in range(width)]
    bs=kernel(cols)
    assert len(bs)==width-rank(rows)
    assert all(not dot(mu,row) for mu in bs for row in rows)
    return bs


def outer(b,c,width=4):
    return sum(c<<(width*i) for i in range(4) if b>>i&1)


def canonical_spaces(T,matrices):
    sems=[a for a in range(1,256) if mul(matrices[a],matrices[a])==matrices[a]]
    assert len(sems)==28
    Nx,Wx,J,omega=inverse_form(T,X)
    assert set(span(Nx))==set(span(NB)) and set(span(Wx))==set(span(WB))
    seen,planes,roles,census=set(),[],[],Counter()
    for v in range(1,256):
        if v==X:continue
        E=tuple(sorted([X,v,X^v]))
        if E in seen:continue
        seen.add(E);y=min(set(E)-{X});z=X^y
        outputs=[T[y][w] for w in WB];j=rank(outputs);census[j]+=1
        row=dict(actual_E_nonzero_points=list(E),actual_original_S6_basis=basis(ann([X,y])),
                 full_actual_small_outputs=outputs,actual_small_image_rank=j)
        if y in sems and z in sems and not T[X][y]:
            assert j==2
            row['Cartan_target']=True
            for yy in [y,z]:
                zz=X^yy
                Ny,Nz=[basis(T[t][u] for u in UNITS) for t in [yy,zz]]
                Ky=basis(set(span(Nx))&set(span(Ny)))
                Kz=basis(set(span(Nx))&set(span(Nz)))
                Q=basis(set(span(Ny))&set(span(Nz)))
                assert [len(Ky),len(Kz),len(Q)]==[2,2,2]
                assert set(span(Ky+Kz))==set(span(Nx))
                assert set(span(Ky+Q))==set(span(Ny))
                assert set(span(Kz+Q))==set(span(Nz))
                assert rank(Ky+Kz+Q)==6
                assert set(span(Q))==set(span(basis(T[yy][w] for w in WB)))
                assert all(not dot(c,t) for c in span(Nx+Q) for t in [X,yy,zz])
                roles.append(dict(actual_tight_y=yy,actual_source_seven_z=zz,full_Ny_basis=Ny,
                                  full_Nz_basis=Nz,full_Ky_basis=Ky,full_Kz_basis=Kz,full_Q_basis=Q,
                                  actual_y_rank4_minor=positive_minor([T[yy][u] for u in UNITS],4),
                                  actual_z_rank4_minor=positive_minor([T[zz][u] for u in UNITS],4)))
        planes.append(row)
    roles.sort(key=lambda r:r['actual_tight_y'])
    assert len(planes)==127 and census==Counter({2:13,3:36,4:78})
    assert len(roles)==6 and [r['actual_tight_y'] for r in roles]==[128,129,132,192,193,196]
    return sems,Nx,J,planes,roles


def original_source_and_tight_frames(T,Nx,J,roles):
    mx=sum(T[X][u]<<(8*i) for i,u in enumerate(UNITS))
    odd=[c for c in range(256) if dot(c,X)];assert len(odd)==128
    c0=odd[0]
    source_bases,source_controls,Gframes=[],[],[]
    source_stream=hashlib.sha256();source_count=0
    for ri,r in enumerate(roles):
        y,z=r['actual_tight_y'],r['actual_source_seven_z']
        Ky,Q=r['full_Ky_basis'],r['full_Q_basis']
        for b in sorted(set(span(Ky))-{0}):
            ds=[d for d in sorted(set(span(Ky))-{0}) if dot(b,J[d])]
            assert len(ds)==2
            for ci in ds:
                H=basis(v for v in span(Nx) if not dot(v,J[ci]))
                assert len(H)==3 and b not in span(H)
                fullbases=[list(v) for v in permutations(sorted(set(span(H))-{0}),3) if rank(v)==3]
                assert len(fullbases)==168
                for hb in fullbases:
                    base=[b]+hb
                    evals={sum(dot(bb,dd)<<i for i,bb in enumerate(base)):dd for dd in J.values()}
                    assert set(evals)==set(range(16))
                    duals=[evals[1<<i] for i in range(4)]
                    Cbase=[T[X][dd] for dd in duals]
                    assert Cbase[0]==ci
                    source_bases.append(dict(actual_role_index=ri,same_original_tight_B=b,
                        same_original_tight_C=ci,full_ordered_independent_BI_basis=base,
                        all4_physical_dual_inputs=duals,all4_actual_source_readout_columns=Cbase))
                    for P4 in range(1,16):
                        P=P4<<1;pivot=(P&-P).bit_length()-1
                        other=[i for i in range(5) if i!=pivot]
                        B,C=[0]*5,[0]*5;C[pivot]=c0
                        for i,bb,cc in zip(other,base,Cbase):
                            B[i]=bb;C[i]=cc^(c0 if P>>i&1 else 0)
                        B[pivot]=lin(B,P^(1<<pivot))
                        assert B[0]==b and C[0]==ci and not(P&1)
                        assert rank(B)==4 and not lin(B,P)
                        assert rank(B[1:])==3 and set(span(B[1:]))==set(span(H))
                        total=0
                        for bb,cc in zip(B,C):total^=outer8(bb,cc)
                        assert total==mx and rank(C)==5
                        assert sum(dot(cc,X)<<i for i,cc in enumerate(C))==P
                        assert dot(b,J[ci])==1
                        source_stream.update(bytes(B+C));source_count+=1
                residual=[T[y][u]^(ci if dot(b,u) else 0) for u in UNITS]
                U=basis(Q+[b]);Vb=basis(Q+[ci])
                assert rank(residual)==3 and set(span(basis(residual)))==set(span(U))
                assert rank(U)==rank(Vb)==3
                for Cg in permutations(sorted(set(span(U))-{0}),3):
                    if rank(Cg)!=3:continue
                    dd=[next(t for t in range(256) if [dot(c,t) for c in Cg]==[int(i==j) for i in range(3)]) for j in range(3)]
                    Bg=[sum(dot(row,t)<<i for i,row in enumerate(residual)) for t in dd]
                    assert set(span(Bg))==set(span(Vb))
                    assert all(lin(Cg,sum(dot(bb,u)<<i for i,bb in enumerate(Bg)))==residual[j] for j,u in enumerate(UNITS))
                    assert rank([b]+Bg)==rank([ci]+list(Cg))==4
                    assert all(not dot(v,t) for v in list(Bg)+list(Cg) for t in [X,y,z])
                    Gframes.append(dict(actual_role_index=ri,same_original_I_tight_B=b,
                        same_original_I_tight_C=ci,full_original_BG_columns=Bg,
                        full_original_CG_columns=list(Cg),full_actual_G_residual_rows=residual))
    for P4 in range(1,16):
        source_controls.append(dict(original_tight_slot=0,original_P=P4<<1,
            exact_common_C_lift_coefficients=[0]+[(P4>>i)&1 for i in range(4)],
            all128_full_common_C_parameters=128,full_matrix_lift_coefficient_B_P_is_zero=True,
            full_C_rank5_uniform_reason='actual Nx4 image plus the nonzero odd x point word P'))
    assert len(source_bases)==6048 and source_count==90720 and len(Gframes)==6048
    rolemaps=[]
    for tight in range(5):
        perm=list(range(18));perm[0],perm[tight]=perm[tight],perm[0]
        assert sorted(perm)==list(range(18))
        rolemaps.append(dict(original_tight_I_slot=tight,same_original_simultaneous_slot_permutation=perm,
                            unchanged_original_H=list(range(5,15)),unchanged_original_G=[15,16,17]))
    return dict(all6048_physical_source_I_basis_and_dual_records=source_bases,
        all15_original_zero_tight_coordinate_affine_circuit_controls=source_controls,
        all128_original_full_common_C_parameters=odd,
        full_original_C_affine_formula='C_p(c)=c; C_j(c)=Mx(d_j)+P_j*c on the same independent slots',
        all90720_exact_source_B_C_particular_stream_sha256=source_stream.hexdigest(),
        all6048_same_original_tight_three_G_factor_frames=Gframes,
        all5_tight_original_I_slot_maps=rolemaps,
        all_full_C_lifts_kept_symbolically_by_exact_B_P_zero_coefficient=True,
        counts=dict(physical_source_basis_records=6048,original_source_BI_frames=90720,
                    full_C_parameters=128,symbolic_full_CI_families=90720*128,
                    coupled_full_G_frames=6048,tight_original_I_slot_maps=5))


def cross_spaces(T,roles):
    charts=[]
    for ri,r in enumerate(roles):
        y=r['actual_tight_y'];Q,Ky=r['full_Q_basis'],r['full_Ky_basis']
        choices=[basis(Q)]+[basis(Q+[b]) for b in sorted(set(span(Ky))-{0})]
        for ui,U in enumerate(choices):
            Rb=basis(ann(U));start=[X,y]
            for a in Rb:
                if rank(start+[a])>len(start):start.append(a)
            assert len(start)==len(Rb) and set(span(start))==set(span(Rb))
            tc=start[1:];width=len(tc)
            first=[sum(dot(T[a][w],t)<<(width*i+j) for i,w in enumerate(WB) for j,t in enumerate(tc)) for a in UNITS]
            L=basis(first);K=[a for a in range(256) if not lin(first,a)]
            assert len(L)==6 and set(K)==set(span([X,y]))
            fibers=[]
            space=set(span(L))
            yword=next(w for w in range(16) if lin(WB,w)==y)
            for bb in range(1,16):
                cs=[c for c in range(1,1<<width) if outer(bb,c,width) in space]
                assert rank(cs)<=2
                if dot(bb,yword):assert not cs
                fibers.append(dict(middle_b=bb,all_nonzero_third_c=cs,rank_one_fiber_dimension=rank(cs)))
            charts.append(dict(actual_role_index=ri,full_actual_CG_span=U,
                actual_CG_dimension=len(U),actual_full_R_basis=Rb,physical_third_complement_to_x=tc,
                all8_actual_first_slice_matrices=first,full_actual_first_image_basis=L,
                exact_full_actual_first_kernel=K,all15_rank_one_fibers=fibers,
                auxiliary_Q2_chart_not_used_as_tight_G_span=(len(U)==2)))
    assert len(charts)==24
    canonical={}
    for b,key,expected_rows in [
        (2,'root',[[0,1,0,0],[0,2,4,4],[1,0,0,0],[4,0,2,0],[8,0,0,0],[0,0,8,0]]),
        (18,'sum',[[0,1,0,0],[0,2,4,4],[1,0,0,0],[4,0,2,0],[8,0,4,4],[0,4,8,0]])]:
        U=set(span([1,4,b]))
        row=next(c for c in charts if roles[c['actual_role_index']]['actual_tight_y']==128 and set(span(c['full_actual_CG_span']))==U)
        assert row['physical_third_complement_to_x']==([128,32,16,8] if b==2 else [128,32,18,8])
        expected=[sum(v<<(4*i) for i,v in enumerate(rr)) for rr in expected_rows]
        assert [row['all8_actual_first_slice_matrices'][i] for i in range(6)]==expected
        assert row['all8_actual_first_slice_matrices'][6:]==[0,0]
        L=basis(expected);space=set(span(L));f=4
        assert rank(expected)==6 and set((v>>12)&15 for v in space)=={0,f}
        assert space & {outer(bb,f) for bb in range(16)}=={0}
        fibers={r['middle_b']:r['all_nonzero_third_c'] for r in row['all15_rank_one_fibers']}
        assert fibers==({bb:([1,8,9] if bb==1 else [1] if bb in [2,3] else [8] if bb in [4,5] else []) for bb in range(1,16)} if b==2 else
                        {bb:([1] if bb in [1,2,3] else []) for bb in range(1,16)})
        mu=annihilator_rows(L,16)
        canonical[key]=dict(six_actual_parameter_matrices=expected,actual_L_basis=L,
            all10_actual_L_annihilator_rows=mu,full_actual_rank6_minor=positive_minor(L,6,16),
            actual_f_line=4,all_nonzero_rank_one_fibers={str(k):v for k,v in fibers.items()})
    return dict(all24_actual_full_R_cross_charts=charts,canonical_root_and_sum_spaces=canonical,
                counts=dict(actual_cross_charts=24,used_CG3_charts=18,auxiliary_Q2_charts=6))


def middle_floors_and_character_counts(roles):
    supports=[]
    for n in [4,5]:
        for F in combinations(range(5,15),n):
            inside=[i for i in range(18) if i not in F]
            assert sorted(list(F)+inside)==list(range(18))
            supports.append(dict(old_H_only_middle_active_F=list(F),source_family='oldB',
                selected_family=('oldA' if n==5 else 'TIGHT4_OPPOSITE_C_IN_Nt_CONTRADICTS_ODD_X'),
                other_family='oldC',new_same_original_outside=list(F),new_same_original_inside=inside,
                exact_new_selected_kernel_word=(31 if n==5 else None)))
    assert len(supports)==462
    controls=[]
    for P,i in product(range(1,32),range(5)):
        if P>>i&1:continue
        assert P.bit_count()<=4
        for ct,Hrem,mu in product(range(2),range(32),range(2)):
            inside=P.bit_count()*ct+Hrem.bit_count()
            assert inside<=9
            total=5*mu+inside
            code='MU1_INSIDE_BELOW10' if mu else 'MU0_TOTAL_BELOW10'
            if not mu:assert total<10
            controls.append([P,i,ct,Hrem,mu,inside,total,code])
    assert len(controls)==9600
    characters=[];live=0
    for n0,n1,n2 in product(range(11),repeat=3):
        n3=10-n0-n1-n2
        if n3<0:continue
        weights=[n1+n3,n2+n3,n1+n2]
        compatible=min(weights)>=6
        if compatible:
            assert (n0==1 and sorted([n1,n2,n3])==[3,3,3]) or (n0==0 and sorted([n1,n2,n3]) in [[2,4,4],[3,3,4]])
            live+=math.factorial(10)//math.prod(math.factorial(n) for n in [n0,n1,n2,n3])
        characters.append([n0,n1,n2,n3,*weights,compatible])
    assert len(characters)==286 and sum(r[-1] for r in characters)==7 and live==38850
    scalar=[]
    for k,r,n10 in product(range(6,9),range(1,4),range(5)):
        if n10>10-k or k+2*n10<12:continue
        assert n10>=(12-k+1)//2
        scalar.append([k,r,n10])
    return dict(all462_original_H_only_point4_or5_support_maps=supports,
        all9600_exact_original_mu_inside_total_point_controls=controls,
        point_control_schema=['old_P','old_tight_I_slot','old_c_at_t','five_remaining_H_word','new_mu','new_inside_other','new_total_other','contradiction'],
        all286_complete_ten_slot_E_character_count_controls=characters,
        all_scalar_k_rank_F0_activity_necessities=scalar,
        same_original_B_floor_on_all_three_E_points=6,
        exact_new_oldB_oldA_oldC_roles_retained=True,
        counts=dict(point_support_maps=462,exact_original_point_controls=9600,
                    E_character_count_controls=286,compatible_character_profiles=7,
                    labeled_compatible_E_restriction_words=38850))


def binary_kernel_interfaces(cross):
    root=cross['canonical_root_and_sum_spaces']['root'];L=root['actual_L_basis'];LS=set(span(L));f=4
    pi=lambda M:sum(sum(((M>>(4*i+j))&1)<<k for k,j in enumerate([0,1,3]))<<(3*i) for i in range(4))
    pL=basis(pi(M) for M in L);assert len(pL)==6
    Bplanes=sorted({tuple(basis(span([a,b]))) for a,b in combinations(range(1,8),2) if rank([a,b])==2})
    assert len(Bplanes)==7
    cube=range(8,16)
    assert not lin(list(cube),255)
    for i,j in product(range(4),repeat=2):assert not sum(((b>>i)&1)*((b>>j)&1) for b in cube)%2
    fullF_checks=0
    for Fcode in range(1<<12):
        F=[(Fcode>>(3*i))&7 for i in range(4)]
        total=0
        for b in cube:total^=outer(b,lin(F,b),3)
        assert total==0;fullF_checks+=1
    projection=[]
    allowed=[]
    for P in Bplanes:
        for v in range(1,8):
            mats=[outer(b,v,3) for b in P]
            ok=all(M in set(span(pL)) for M in mats)
            if ok:allowed.append((set(span(P)),v))
            witnesses=[]
            if not ok:
                mu=annihilator_rows(pL,12)
                M=next(M for M in mats if M not in set(span(pL)))
                ff=next(a for a in mu if dot(a,M))
                assert all(not dot(ff,a) for a in pL)
                witnesses=[M,ff]
            projection.append(dict(full_B0_basis=list(P),third_v_mod_f=v,contained=ok,positive_noncontainment_witness=witnesses))
    assert {(tuple(sorted(P)),v) for P,v in allowed}=={((0,1,2,3),1),((0,2,4,6),2),((0,1,4,5),4)}
    relation_records=[]
    for P in Bplanes:
        Bs=set(span(P))
        ell=next(a for a in range(1,8) if all(not dot(a,b) for b in P))
        for missing in combinations(range(8,16),2):
            pts=[b for b in range(8,16) if b not in missing]
            groups=[[b for b in pts if dot(ell,b)==s] for s in range(2)]
            if list(map(len,groups))!=[3,3]:continue
            words=[]
            for u in sorted(Bs-{0}):
                inds=[]
                for g in groups:
                    pair=next(v for v in combinations(g,2) if v[0]^v[1]==u)
                    inds.extend(pts.index(b) for b in pair)
                q=sum(1<<i for i in inds)
                assert not lin(pts,q)
                assert lin([b if dot(ell,b) else 0 for b in pts],q)==u
                words.append([u,q])
            assert rank([q for u,q in words])==2 and words[0][1]^words[1][1]==words[2][1]
            relation_records.append(dict(full_B0_basis=list(P),ell=ell,actual_six_y_one_middle_points=pts,
                                         all3_exact_original_D1_relation_words=words))
    assert len(relation_records)==112
    generic=[]
    for k in [6,7,8]:
        for pts in combinations(range(8,16),k):
            assert rank(pts)==4 and len(kernel(pts))==k-4
            generic.append(dict(distinct_y_one_points=list(pts),all_relation_basis=kernel(pts),rank=4))
    assert len(generic)==37
    complete_planes=[]
    for P in Bplanes:
        ell=next(a for a in range(1,8) if all(not dot(a,b) for b in P))
        for k in [6,7,8]:
            for pts in combinations(range(8,16),k):
                for s in range(2):
                    layer=[b for b in pts if dot(ell,b)==s]
                    if len(layer)==4:
                        word=sum(1<<pts.index(b) for b in layer)
                        assert not lin(pts,word)
                        complete_planes.append([list(P),ell,list(pts),s,word])
    multiplicities=[]
    for bb,m in product(range(1,16),range(1,11)):
        repeated=[bb]*m;D=kernel(repeated)
        assert len(D)==m-1
        dd=root['all_nonzero_rank_one_fibers'][str(bb)]
        multiplicities.append([bb,m,len(D),rank(dd),m<=rank(dd)+1])
    return dict(all16_affine_cube_quadratic_coefficient_sums_zero=True,
        all4096_linear_F_affine_cube_point_sums_checked=fullF_checks,
        all49_projected_two_plane_v_containment_controls=projection,
        all112_exact_D1_B0_relation_isomorphisms=relation_records,
        all37_distinct_y_one_subset_rank_and_kernel_controls=generic,
        all_complete_four_point_layer_relations=complete_planes,
        all150_repetition_subspace_and_actual_fiber_dimension_controls=multiplicities,
        counts=dict(cube_linear_maps=4096,projected_plane_v_controls=49,
                    D1_B0_isomorphisms=112,distinct_y_one_subsets=37,repetition_dimension_controls=150))


def final_coupled_scalar_witnesses(cross):
    root=cross['canonical_root_and_sum_spaces']['root'];L=root['actual_L_basis'];LS=set(span(L));mu=root['all10_actual_L_annihilator_rows']
    B=[2,4,4,6];admitted=[]
    for code in range(1<<16):
        C=[(code>>(4*i))&15 for i in range(4)]
        one=outer(4,C[1]^C[2])
        two=outer(2,C[0]^C[3])^outer(4,C[1]^C[3])
        if one not in LS or two not in LS or rank([one,two])!=2:continue
        assert C[1]^C[2]==8 and C[0]^C[3]==1
        z=C[1]^C[3];assert z in [0,8]
        zero_slot=1 if not z else 2
        norm=[c^C[3] for c in C]
        assert norm[0]==1 and norm[3]==0 and norm[zero_slot]==0 and norm[3-zero_slot]==8
        admitted.append(dict(all4_original_c_words=C,original_two_D0_images=[one,two],
                             common_gauge_C6=C[3],original_duplicate4_zero_slot=zero_slot,
                             exact_normalized_same_original_c_words=norm))
    assert len(admitted)==32
    # All finite words of the proof's final shared-v0, same-layer necessity.
    # These are exact original scalar relations, not free ten-column models.
    records=[];counts=Counter()
    for m0,m1 in product([8,10,12,14],[9,11,13,15]):
        pts=[b for b in range(8,16) if b not in [m0,m1]]
        groups=[[i for i,b in enumerate(pts) if b&1==s] for s in range(2)]
        assert list(map(len,groups))==[3,3]
        for vword,tword in product(range(8),range(64)):
            v0=lin([1,2,8],vword)
            C1=[v0^(2 if bb&1 else 0)^(4 if tword>>i&1 else 0) for i,bb in enumerate(pts)]
            found=None
            for pair in [p for group in groups for p in combinations(group,2)]:
                i,j=pair;d=pts[i]^pts[j]
                assert d in [2,4,6]
                M=outer(pts[i],C1[i])^outer(pts[j],C1[j])^(outer(2,1) if d&2 else 0)
                if M in LS:continue
                ff=next(a for a in mu if dot(a,M))
                assert all(not dot(ff,a) for a in L) and dot(ff,M)==1
                words=[]
                for zero4 in [1,2]:
                    Bs=B+pts;Cs=[1,0,8,0] if zero4==1 else [1,8,0,0]
                    Cs=Cs+C1
                    q=(1<<(4+i))^(1<<(4+j))^((1<<0) if d&2 else 0)^((1<<zero4) if d&4 else 0)
                    assert not lin(Bs,q)
                    image=0
                    for h,(bb,cc) in enumerate(zip(Bs,Cs)):
                        if q>>h&1:image^=outer(bb,cc)
                    assert image==M and dot(ff,image)==1
                    words.append(q)
                found=[m0,m1,vword,tword,i,j,M,ff,*words]
                counts[(i,j)]+=1
                break
            assert found is not None
            records.append(found)
    assert len(records)==8192
    # The first exceptional plane has a common actual full image, not a
    # mere coincidence of projections; its repeated F0 relation meets it.
    image=[outer(1,8),outer(4,8)]
    assert all(a in LS for a in span(image))
    repeat_words=[]
    for n1,n4,n5 in product(range(5),repeat=3):
        if n1+n4+n5!=4 or n1>1 or n4+n5<3 or n4>2 or n5>2:continue
        bs=[1]*n1+[4]*n4+[5]*n5
        repeated=4 if n4>=2 else 5
        assert bs.count(repeated)>=2 and root['all_nonzero_rank_one_fibers'][str(repeated)]==[8]
        repeat_words.append(dict(original_F0_multiset=bs,original_repeated_middle=repeated,
                                 repeated_relation_full_image_in_F1_image=True))
    assert len(repeat_words)==3
    return dict(all65536_full_F0_C_words_checked=True,
        all32_exact_original_F0_injective_full_readouts=admitted,
        all3_first_exceptional_F0_repetition_controls=repeat_words,
        first_exceptional_actual_full_F1_image_basis=image,
        all8192_shared_v0_same_original_layer_positive_witnesses=records,
        positive_witness_schema=['missing_ell0_point','missing_ell1_point','shared_v0_code',
            'all6_original_t_bits','first_F1_pair_index','second_F1_pair_index','actual_relation_image',
            'actual_L_annihilator','original_relation_if_first_duplicate4_zero','original_relation_if_second_duplicate4_zero'],
        positive_original_relation_images_checked=16384,
        full_shared_v0_after_original_F0_gauge_retained=True,
        unconstrained_ten_column_C_model_enumeration_used=False,
        counts=dict(F0_full_C_words=65536,F0_injective_readouts=32,
                    first_exceptional_F0_multisets=3,final_shared_scalar_controls=8192,
                    exact_original_same_layer_relation_images=16384))


def physical_transports(T,matrices,primitive,sems,roles):
    gl3=[g for g in range(512) if rank((g>>(3*i))&7 for i in range(3))==3]
    assert len(gl3)==168
    inv3={g:next(h for h in gl3 if mul(g,h)==mul(h,g)==273) for g in gl3}
    pairs,records=set(),[];tc,dc=0,0
    for g in gl3:
        gi=inv3[g]
        units=[encode(mul(mul(g,a),gi)) for a in BM]
        invunits=[encode(mul(mul(gi,a),g)) for a in BM]
        inputs=[lin(units,a) for a in range(256)]
        inverse=[lin(invunits,a) for a in range(256)]
        covectors=[sum(dot(c,inverse[u])<<i for i,u in enumerate(UNITS)) for c in range(256)]
        assert all(inverse[inputs[a]]==a for a in range(256))
        x,y=inputs[64],inputs[128]
        assert x in sems and y in sems and x!=y and not T[x][y] and x^y in sems
        pairs.add((x,y))
        for a,b,c in product(range(8),repeat=3):
            assert dot(T[units[a]][units[b]],units[c])==(primitive[a][b]>>c&1);tc+=1
        for c,u in product(range(256),UNITS):
            assert dot(covectors[c],inputs[u])==dot(c,u);dc+=1
        Nx,Ny,Nz=[basis(T[t][u] for u in UNITS) for t in [x,y,x^y]]
        Ky=set(span(Nx))&set(span(Ny))
        Q=set(span(Ny))&set(span(Nz))
        assert {0,covectors[2],covectors[16],covectors[18]}==Ky
        bindings=[]
        for b in [2,16,18]:
            U=basis([covectors[1],covectors[4],covectors[b]])
            assert set(span([covectors[1],covectors[4]]))==Q
            assert rank(U)==3 and all(not dot(c,t) for c in U for t in [x,y,x^y])
            Rtarget=ann(U)
            assert {inputs[a] for a in ann([1,4,b])}==set(Rtarget)
            bindings.append(dict(canonical_Ky_line=b,actual_full_Ky_line=covectors[b],
                actual_full_CG_U_basis=U,actual_full_R_basis=basis(Rtarget),
                source_selected_other_roles=['oldA','oldB','oldC'],
                original_I_H_G_slot_sets=[list(range(5)),list(range(5,15)),[15,16,17]]))
        records.append(dict(actual_GL3_matrix=g,actual_inverse_GL3_matrix=gi,
            full_input_map=inputs,full_inverse_input_map=inverse,
            full_same_original_covector_map=covectors,actual_source=x,actual_tight_y=y,
            all3_original_Ky_line_images=[covectors[b] for b in [2,16,18]],
            all3_same_original_physical_U_R_bindings=bindings))
    complete={(x,y) for x in sems for y in sems if x!=y and not T[x][y] and x^y in sems}
    assert pairs==complete and len(pairs)==168
    transpose=lambda a:sum(((a>>(3*i+j))&1)<<(3*j+i) for i,j in product(range(3),repeat=2))
    units=[encode(transpose(a)) for a in BM]
    inputs=[lin(units,a) for a in range(256)]
    assert all(inputs[inputs[a]]==a for a in range(256))
    covectors=[sum(dot(c,inputs[u])<<i for i,u in enumerate(UNITS)) for c in range(256)]
    assert inputs[X]==X and inputs[128]==128 and covectors[2]==16 and covectors[18]==18
    for a,b,c in product(range(8),repeat=3):
        assert dot(T[units[a]][units[b]],units[c])==(primitive[a][b]>>c&1)
    for c,u in product(range(256),UNITS):assert dot(covectors[c],inputs[u])==dot(c,u)
    permrecords=[]
    for perm in permutations(range(3)):
        for a,b,c in product(range(8),repeat=3):
            args=[1<<a,1<<b,1<<c]
            assert dot(T[args[perm[0]]][args[perm[1]]],args[perm[2]])==(primitive[a][b]>>c&1)
        permrecords.append(list(perm))
    return dict(all168_actual_ordered_Cartan_pair_input_inverse_full_dual_maps=records,
        actual_full_matrix_transpose_map=dict(full_input_map=inputs,full_inverse_map=inputs,
            full_original_covector_map=covectors,root_line2_to16=True,sum_line18_kept_separate=True),
        all6_original_family_role_permutations=permrecords,
        counts=dict(physical_ordered_Cartan_pairs=168,physical_Cartan_Ky_line_bindings=504,
                    actual_GL3_tensor_coefficients=tc,actual_GL3_full_dual_pairings=dc,
                    actual_transpose_tensor_coefficients=512,actual_transpose_full_dual_pairings=2048))


def compute():
    pins,closure,interfaces=authenticate_inputs()
    matrices,primitive,T,gram=actual()
    sems,Nx,J,planes,roles=canonical_spaces(T,matrices)
    source=original_source_and_tight_frames(T,Nx,J,roles)
    cross=cross_spaces(T,roles)
    floors=middle_floors_and_character_counts(roles)
    binary=binary_kernel_interfaces(cross)
    final=final_coupled_scalar_witnesses(cross)
    transport=physical_transports(T,matrices,primitive,sems,roles)
    return dict(scope='Precise original mu1 I5/H10/G3 AH6/BH_W4 Cartan J2 with three active original G and source activities4/7 only',
        field='F2',source_sha256=sha(Path(__file__)),proof_sha256=sha(HERE/'README.md'),
        immutable_dependencies=pins,declared_dependency_graph=closure,completed_negative_interfaces=interfaces,
        literal_matrix_basis=BM,literal_trace_Gram_rows=gram,all512_actual_trace_coefficients=primitive,
        all127_actual_original_S6_E2_domains=planes,all6_actual_ordered_tight_Cartan_roles=roles,
        complete_original_source_and_reciprocal_G_calibration=source,
        positive_actual_cross_spaces_and_all_rank_one_fibers=cross,
        same_original_middle_floor_and_E_activity_calibration=floors,
        universal_binary_kernel_and_projection_interfaces=binary,
        exact_final_shared_original_column_scalar_witnesses=final,
        all_physical_same_original_transports=transport,
        exact_counts=dict(source=source['counts'],cross=cross['counts'],floors=floors['counts'],
                          binary=binary['counts'],final=final['counts'],transport=transport['counts']),
        complete_Cartan_J2_three_G_tight4_seven_original_factor_exclusion=True,
        no_ten_column_model_or_exploratory_negative_input_used=True,
        source5_or_two_G_negative_used_as_premise=False,
        all_original_zero_repeated_columns_full_lifts_and_common_gauge_retained=True,
        actual_GL4_tensor_symmetry_claim=False,
        noncommuting_J2_or_whole_H10_or_global_rank_claim=False,
        actual_Lean_or_production_admission_claim=False,extension_field_claim=False)


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--freeze',action='store_true');parser.add_argument('--preflight',action='store_true')
    args=parser.parse_args();assert not(args.freeze and args.preflight)
    start=time.monotonic();payload=compute();assert payload==json.loads(json.dumps(payload))
    dp,vp=HERE/'data.json',HERE/'verification.json'
    if args.preflight:
        assert not dp.exists() and not vp.exists()
        print(json.dumps(dict(status='PREFLIGHT_COMPLETE_PAYLOAD_AND_JSON_ROUNDTRIP_PASS',
            source_sha256=sha(Path(__file__)),exact_counts=payload['exact_counts'],seconds=time.monotonic()-start),indent=2));return
    if args.freeze:
        assert not dp.exists() and not vp.exists();dp.write_text(json.dumps(payload,indent=2)+'\n');assert read(dp)==payload
    else:assert read(dp)==payload
    receipt=dict(status='COMPLETE_CARTAN_J2_THREE_G_TIGHT4_SEVEN_ORIGINAL_CROSS_OBSTRUCTION_PASS',
        source_sha256=sha(Path(__file__)),data_sha256=sha(dp),proof_sha256=sha(HERE/'README.md'),
        exact_counts=payload['exact_counts'],complete_precise_Cartan_tight4_exclusion=True,
        whole_H10_or_global_rank_claim=False,seconds=time.monotonic()-start)
    if args.freeze:vp.write_text(json.dumps(receipt,indent=2)+'\n')
    print(json.dumps(receipt,indent=2))


if __name__=='__main__':main()
