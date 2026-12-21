"""Separate literal-matrix and all-point map-system audit; no subject imports."""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import hashlib,json,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SUBJECT={'verify.py':'041fe029e50971505883e58d520671b53231a051fee09df053d866882d707a4d',
 'data.json':'badc15e00dc0213abbf3895e1201525bed560c730ab3889e51c1580926ed59d4',
 'verification.json':'b25085ee9989d679b58ed2735110f3ec8d67ac14c5835ef048bb38f2b7ef1dd8',
 'README.md':'5e303b044a614997766372a6c8eacad41d3d14cdeda1505439cbacc04c721673',
 'INDEPENDENT_MATHEMATICAL_REVIEW.md':'2ac2f945542210b41f41ebd0f95a1e971663decf32f9c34e8fc77fe6e168a0e5'}
U=[1<<i for i in range(8)];W=[128,64,4,1];N=[32,16,8,2];X=64
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def parity(a,b):return (a&b).bit_count()%2
def combo(b,w):
    ans=0
    for i,x in enumerate(b):
        if w>>i&1:ans^=x
    return ans
def space(b):
    a={0}
    for v in b:a|={w^v for w in tuple(a)}
    return a
def echelon(rows):
    p={}
    for x in rows:
        while x:
            k=(x&-x).bit_length()-1
            if k in p:x^=p[k]
            else:
                p[k]=x;break
    for k in sorted(p,reverse=True):
        for j in p:
            if j<k and p[j]>>k&1:p[j]^=p[k]
    return p
def rank(rows):return len(echelon(rows))
def nullspace(rows,n):
    p=echelon(rows);out=[]
    for j in range(n):
        if j in p:continue
        v=1<<j
        for k,row in p.items():
            if row>>j&1:v|=1<<k
        assert all(not parity(v,row) for row in p.values())
        out.append(v)
    return out
def greedy(vectors):
    out=[]
    for v in sorted(set(vectors),reverse=True):
        if rank(out+[v])>len(out):out.append(v)
    return out
def matrix(v):
    b=[v>>i&1 for i in range(8)]
    return (b[6],b[0],b[1],b[2],b[6]^b[7],b[3],b[4],b[5],b[7])
def mm(a,b):return tuple(sum(a[3*i+k]*b[3*k+j] for k in range(3))%2 for i in range(3) for j in range(3))
def tr(a):return a[0]^a[4]^a[8]
def add(a,b):return tuple(x^y for x,y in zip(a,b))
def coord(a):
    assert not tr(a)
    return sum(a[k]<<i for i,k in enumerate([1,2,3,5,6,7,0,8]))
def kernel_maps(bracket,source,target):
    # Evaluate every source point, rather than the subject's ten coefficient rows.
    sw={combo(source,w):w for w in range(16)};tw=len(target);rows=[]
    for w in range(16):
        u=combo(source,w)
        cols=[bracket[u][target[j]] if w>>i&1 else 0 for i in range(4) for j in range(tw)]
        rows.extend(sum(((c>>k)&1)<<j for j,c in enumerate(cols)) for k in range(8))
    ker=nullspace(rows,4*tw)
    def signature(word):
        images=[combo(target,(word>>(tw*i))&((1<<tw)-1)) for i in range(4)]
        assert all(not bracket[combo(source,w)][combo(images,w)] for w in range(16))
        return tuple(combo(images,sw[u]) for u in [1,4,64,128])
    signatures={signature(v) for v in space(ker)}
    return rank(rows),ker,signatures
def subject_system(bracket,record):
    sb=record['source_physical_basis'];tb=record['target_physical_basis'];tw=len(tb)
    checks=[(i,i) for i in range(4)]+[(i,j) for i in range(4) for j in range(i+1,4)]
    columns=[]
    for variable in range(4*tw):
        i,j=divmod(variable,tw);images=[0]*4;images[i]=tb[j];word=0
        for k,(a,b) in enumerate(checks):
            val=bracket[sb[a]][images[b]]
            if a!=b:val^=bracket[sb[b]][images[a]]
            word|=val<<(8*k)
        columns.append(word)
    rows=[sum(((col>>i)&1)<<j for j,col in enumerate(columns)) for i in range(80)]
    assert columns==record['exact_full80_equation_columns'] and rows==record['exact_full80_equation_rows']
    assert rank(rows)==record['exact_constraint_rank']
    ks=record['exact_kernel_basis_in_original_variables']
    assert rank(ks)==len(ks)==4*tw-rank(rows)==record['exact_kernel_dimension']
    assert all(all(not parity(k,r) for r in rows) for k in ks)
    def sig(v):return tuple(combo(tb,(v>>(tw*i))&((1<<tw)-1)) for i in range(4))
    return rows,{sig(v) for v in space(ks)}
def certificate(rows,r):
    assert combo(rows,r['original_constraint_row_combination'])==r['target_equation_row']
    assert r['literal_combination_equals_target']
def main():
    start=time.monotonic();own=sha(__file__)
    for n,h in SUBJECT.items():assert sha(H/n)==h,n
    d=json.loads((H/'data.json').read_text());v=json.loads((H/'verification.json').read_text())
    mats=[matrix(i) for i in range(256)];assert len(set(mats))==256
    assert [sum(b<<i for i,b in enumerate(matrix(u))) for u in U]==d['literal_matrix_basis']
    gram=[sum(tr(mm(matrix(a),matrix(b)))<<j for j,b in enumerate(U)) for a in U]
    assert rank(gram)==8 and gram==d['actual_trace_Gram_rows']
    bracket=[[coord(add(mm(a,b),mm(b,a))) for b in mats] for a in mats]
    tensor=[[sum(tr(mm(matrix(c),matrix(u)))<<j for j,u in enumerate(U)) for c in row] for row in bracket]
    assert all(tensor[a][b]==combo(gram,bracket[a][b]) for a in range(256) for b in range(256))
    ww,nn=space(W),space(N)
    assert ww&nn=={0} and {w^n for w in ww for n in nn}==set(range(256))
    assert {i for i in range(256) if bracket[X][i]==0}==ww
    assert {bracket[X][i] for i in range(256)}==nn and all(bracket[X][i]==i for i in nn)
    assert all(bracket[a][b] in ww for a in ww for b in ww)
    assert {w for w in ww if all(bracket[w][u]==0 for u in ww)}=={0,X}
    assert d['actual_Wx_center']==[0,X]
    block_points=[]
    for r in d['all16_Mat2_trace_zero_block_identifications']:
        a=r['Mat2_word'];m=((a>>0)&1,(a>>1)&1,0,(a>>2)&1,(a>>3)&1,0,0,0,((a>>0)^(a>>3))&1)
        assert coord(m)==r['actual_sl3_coordinate'] and sum(b<<i for i,b in enumerate(m))==r['full_trace_zero_3x3_matrix']
        block_points.append(coord(m))
    assert set(block_points)==ww
    ur,uk,us=kernel_maps(bracket,W,list(reversed(U)))
    proot=d['unrestricted32_variable_Wx_to_V_map_system'];rows,ps=subject_system(bracket,proot)
    assert (ur,len(uk))==(27,5) and us==ps and all(sig[2] in {0,X} for sig in us)
    certs=proot['positive_row_certificates_for_all7_coordinates_outside_span_x'];assert len(certs)==7
    assert {r['actual_f_x_coordinate_index'] for r in certs}==set(range(8))-{6}
    for r in certs:
        certificate(rows,r);bit=r['actual_f_x_coordinate_index'];assert bit!=6 and r['target_equation_row']==1<<(16+bit)
    sem={i for i in range(1,256) if mm(mats[i],mats[i])==mats[i] and rank(tensor[i])==4}
    assert len(sem)==28 and sem==set(d['actual_all28_semisimple_points'])
    commuting={y for y in sem if not bracket[X][y]};assert len(commuting)==7 and commuting==set(d['all7_commuting_semisimple_points'])
    records={r['actual_noncommuting_semisimple_y']:r for r in d['all21_noncommuting_semisimple_target_map_systems']}
    assert set(records)==sem-commuting
    histogram=Counter();target_certs=0
    for y,r in records.items():
        wy={i for i in range(256) if not bracket[y][i]};assert len(wy)==16 and X not in wy
        assert space(r['actual_Wy_basis'])==wy and r['positive_actual_commutator_x_y']==bracket[X][y]
        assert space(r['literal_same_source_target_map_system']['target_physical_basis'])==wy
        kr,kk,ss=kernel_maps(bracket,W,greedy(wy));rr,expected=subject_system(bracket,r['literal_same_source_target_map_system'])
        assert ss==expected and kr==16 and not kk and ss=={(0,0,0,0)}
        assert r['complete_kernel_map_count']==1 and r['complete_kernel_map_rank_histogram']=={'0':1}
        assert r['maximal_kernel_map_rank']==0 and r['every_kernel_map_kills_x'] and not r['injective_map_exists']
        assert {c['actual_f_x_target_basis_index'] for c in r['all4_positive_row_certificates_for_f_x_zero']}==set(range(4))
        for c in r['all4_positive_row_certificates_for_f_x_zero']:
            certificate(rr,c);assert c['target_equation_row']==1<<(8+c['actual_f_x_target_basis_index']);target_certs+=1
        histogram[str(len(kk))]+=1
    assert dict(histogram)==d['target_kernel_dimension_histogram']=={'0':21}
    # Different enumeration order of GL3; match physical center/target sets rather than a chosen stabilizer.
    gl=[];id3=(1,0,0,0,1,0,0,0,1)
    for cols in product(range(7,0,-1),repeat=3):
        if rank(cols)!=3:continue
        g=tuple(cols[j]>>i&1 for i in range(3) for j in range(3))
        inv=tuple(next(w for w in range(1,8) if combo(cols,w)==1<<j)>>i&1 for i in range(3) for j in range(3))
        assert mm(g,inv)==mm(inv,g)==id3;gl.append((g,inv))
    assert len(gl)==168
    primary={r['actual_semisimple_center']:r for r in d['all28_actual_input_inverse_covector_transports']}
    assert set(primary)==sem
    trace_cells=dual_cells=pairs=0
    for x in sem:
        g,gi=next((g,gi) for g,gi in gl if mm(mm(g,mats[x]),gi)==mats[X])
        ours=[coord(mm(mm(g,mats[u]),gi)) for u in U]
        back=[coord(mm(mm(gi,mats[u]),g)) for u in U]
        assert combo(ours,x)==X and all(combo(back,combo(ours,u))==u for u in range(256))
        t=primary[x];im=t['full_input_images'];bk=t['full_inverse_input_images'];du=t['full_original_covector_images']
        assert combo(im,x)==X and all(combo(bk,combo(im,u))==u for u in range(256))
        assert any([coord(mm(mm(h,mats[u]),hi)) for u in U]==im for h,hi in gl)
        for i,j,k in product(range(8),repeat=3):
            val=parity(tensor[U[i]][U[j]],U[k])
            assert parity(tensor[im[i]][im[j]],im[k])==val==parity(tensor[ours[i]][ours[j]],ours[k]);trace_cells+=1
        for c,i in product(range(256),range(8)):
            assert parity(combo(du,c),im[i])==parity(c,U[i]);dual_cells+=1
        assert t['full_inverse_transported_Wx_basis']==[combo(bk,w) for w in [1,4,64,128]]
        assert t['full_inverse_transported_Nx_basis']==[combo(bk,n) for n in [2,8,16,32]]
        target_set={y for y in sem if bracket[x][y]}
        tt=t['all21_original_noncommuting_semisimple_targets'];assert len(tt)==21
        assert {r['original_noncommuting_semisimple_y'] for r in tt}==target_set
        for r in tt:
            y=r['original_noncommuting_semisimple_y'];cy=r['canonical_noncommuting_semisimple_y'];wy=r['full_inverse_transported_Wy_basis']
            assert combo(im,y)==cy and cy in records and x not in space(wy)
            assert space(wy)=={i for i in range(256) if not bracket[y][i]};pairs+=1
    modes=0
    for p in permutations(range(3)):
        for a,b,c in product(U,repeat=3):
            q=[a,b,c];assert parity(tensor[a][b],c)==parity(tensor[q[p[0]]][q[p[1]]],q[p[2]]);modes+=1
    assert (trace_cells,dual_cells,pairs,modes)==(14336,57344,588,3072)
    assert v['source_sha256']==SUBJECT['verify.py'] and v['data_sha256']==SUBJECT['data.json']
    assert v['universal_constraint_rank']==27 and v['universal_kernel_dimension']==5 and v['positive_universal_row_certificates']==7
    assert d['negative_mathematical_predecessors']==[] and d['immutable_dependencies']=={}
    assert d['actual_Lean_pending'] and not d['H10_or_whole_mu1_exclusion_claimed'] and not d['production_admitted']
    assert d['global_certified_interval']==[18,19] and d['extension_field_rank_claim'] is None
    for n,h in SUBJECT.items():assert sha(H/n)==h,n
    assert sha(__file__)==own
    out=dict(status='INDEPENDENT_LOCAL_COMMUTING_DIAGONAL_NO_ISOMORPHISM_FINITE_REVIEW_PASS',
      audit_source_sha256=own,subject_hashes=SUBJECT,
      self_contained_literal_tuple_matrix_arithmetic=True,primary_or_subject_helper_imports=0,
      all_actual_commutators=65536,actual_trace_Gram_rank=8,
      independent_map_system_uses_all16_source_points=True,
      distinct_descending_source_and_target_bases=True,universal_variables=32,
      universal_constraint_rank=27,universal_kernel_dimension=5,universal_physical_kernel_maps=32,
      all7_primary_positive_universal_row_certificates_checked=True,
      exact21_noncommuting_targets_reconstructed=True,target_kernel_dimension_histogram=dict(histogram),
      all84_primary_target_row_certificates_checked=target_certs==84,
      all16_Mat2_blocks_checked=True,independent_actual_GL3_elements=168,
      actual_full_transports=28,actual_trace_transport_coefficients=trace_cells,
      full_covector_dual_pairings=dual_cells,all588_physical_noncommuting_pairs=pairs,
      whole_mode_symmetry_coefficients=modes,
      local_char2_mathematical_proof_separately_reviewed=True,
      historical_rejected_independent_draft_source_sha256='4034e2f8d275c22019edb4ff3f14f00be12f935d671613bff9f4c86a13a0cf32',
      historical_rejected_independent_draft_failure_sha256='9fdb0f3f15245bc02a8939fdd3800e27f313671fa8cccd455edd84dfd7f383a5',
      historical_rejection_provenance_is_reported_not_a_runtime_mathematical_premise=True,
      corrected_coordinate_preflight_receipt_sha256='b181c6fef8100010c62f52d02b8c9a994cd847a62d3422efab1e2fb571a89563',
      binary_conditional_same_H_application_requires_its_explicit_hypotheses=True,
      actual_Lean_pending=True,H10_or_global_rank_claim=False,production_admitted=False,
      extension_field_tensor_rank_claim=False,producer_compiler_solver_calls=0,
      all_frozen_subject_bytes_preserved=True,seconds=time.monotonic()-start)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
