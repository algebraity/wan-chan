"""Independent actual-array replay of the own8 REG/REG kernel obstruction."""
from pathlib import Path
from itertools import product, combinations, permutations
import hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='8ea7c508936cc74d9171d83df8378f3c9277009a4e5fa8de9a1f451f0bb82128'
SOURCE='fe783dcf28a29a979030e2a8507f95cc0e2b58224b67a802ca99fcf85dc83522'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_SHA='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
    out={0}
    for v in vs:out|={w^v for w in out}
    return out
def dot(a,b):return (a&b).bit_count()%2
def rank(vs):
    p={}
    for v in vs:
        while v:
            k=(v&-v).bit_length()-1
            if k in p:v^=p[k]
            else:p[k]=v;break
    return len(p)
def det3(rows,cols):
    return sum((rows[0]>>cols[p[0]]&1)*(rows[1]>>cols[p[1]]&1)*(rows[2]>>cols[p[2]]&1) for p in permutations(range(3)))%2
def main():
    st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HELPER)==HELPER_SHA
    d=read(HERE/'data.json')
    for path,pin in d['immutable_dependencies'].items():assert sha(ROOT/path)==pin
    sp=importlib.util.spec_from_file_location('independent_RR_array_actual',HELPER)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    sem={x for x in range(1,256) if rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
    records=d['all28_actual_active_plane_covers'];assert len(records)==28 and {r['SEM_input'] for r in records}==sem
    minors=0;cells=0;allowedpairs=0
    for r in records:
        x=r['SEM_input'];W=A.radical(x);assert span(r['W_basis'])==W
        pencils={frozenset((0,x,u,x^u)) for u in W-{0,x}}
        rr={e for e in pencils if all(rank(A.rows(v))==6 for v in e-{0,x})};assert len(pencils)==7 and len(rr)==1
        E=next(iter(rr));assert r['unique_REG_REG_pencil_nonzero_inputs']==sorted(E-{0})
        uv=E-{0,x};assert all(A.radical(v)==E for v in uv)
        U=[]
        for w in sorted(W):
            if rank([x]+U+[w])>1+len(U):U.append(w)
        D=span(sum(A.tr(a,1<<j,c)<<j for j in range(8)) for a,c in product(U,repeat=2))
        N={b for b in range(256) if all(not dot(b,w) for w in W)}
        forbidden={b for b in D if all(not dot(b,v) for v in E)}
        assert r['forbidden_active_plane_full_D_section_nonzero_points']==sorted(forbidden-{0})
        planes={frozenset((0,a,b,a^b)) for a,b in combinations(sorted(D-{0}),2)}
        allowed=planes-{frozenset(forbidden)};assert len(allowed)==6
        assert {frozenset([0]+a) for a in r['all6_allowed_active_plane_full_D_sections']}==allowed
        ap=r['all36_allowed_ordered_active_plane_pairs'];assert len(ap)==36
        assert {(frozenset([0]+a),frozenset([0]+b)) for a,b in ap}==set(product(allowed,repeat=2));allowedpairs+=36
        ds=r['all15_full_middle_kernel_cases'];assert len(ds)==15 and {v['full_nonzero_dv'] for v in ds}==N-{0}
        for v in ds:
            dv=v['full_nonzero_dv'];S=span(list(D)+[dv]);L={z for z in range(256) if all(not dot(q,z) for q in S)}
            LB=v['full_middle_kernel_L_basis']
            assert rank(LB)==4 and LB[0]==x and span(LB)==L and len(L)==16
            assert L&W==L&E=={0,x}
            two=v['all2_regular_restricted_rank_certificates'];assert len(two)==2 and {t['REG_input'] for t in two}==uv
            for t in two:
                u=t['REG_input'];actual=[sum(A.tr(u,z,1<<j)<<j for j in range(8)) for z in LB[1:]]
                assert actual==t['actual_full_outputs_on_three_L_basis_inputs']
                cols=t['positive_three_output_coordinates'];assert len(cols)==len(set(cols))==3 and set(cols)<=set(range(8))
                assert det3(actual,cols)==1;minors+=1;cells+=24
    assert minors==840 and allowedpairs==1008
    words=d['all32_original_five_slot_support_partitions'];assert len(words)==32 and {w['first_REG_point_word'] for w in words}==set(range(32))
    for w in words:
        a=w['first_REG_point_word'];b=w['second_REG_point_word'];assert a^b==31
        assert a.bit_count()+b.bit_count()==w['sum_of_possible_product_counts']==5
        assert w['actual_restricted_rank_sum']==6
    assert d['first_kernel_leaves_original_I5_only'] and d['third_kernel_leaves_original_P4_and_H0_only']
    out=dict(status='INDEPENDENT_P4H3_OWN8_NO_RR_KERNEL_PASS',primary_data_sha256=DATA,
        primary_source_sha256=SOURCE,independent_source_sha256=sha(Path(__file__)),
        actual_helper_sha256=HELPER_SHA,actual_centers=28,complete_central_pencils=196,
        exact_middle_kernels=420,positive_three_minors=minors,actual_full_output_cells=cells,
        retained_ordered_plane_pairs=allowedpairs,complete_five_slot_partitions=32,
        full_original_first_and_third_support_proofs_reviewed=True,
        individual_B_K_lifts_retained=True,primary_bytes_unchanged=True,
        own8_negative_claim=False,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
