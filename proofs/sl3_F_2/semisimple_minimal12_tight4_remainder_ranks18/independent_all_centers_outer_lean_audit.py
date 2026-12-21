"""Read-only all28 original-slot tight4 transport and full-column audit."""
from pathlib import Path
from itertools import product
import ast,hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
SUBJECT='db904394ffd072bd9bc4c6f21f9573efaf0f6a1119948717f016e71e43355945'
def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()
def mat(v):
    b=[v>>i&1 for i in range(8)];return (b[6],b[0],b[1],b[2],b[6]^b[7],b[3],b[4],b[5],b[7])
def mm(a,b):return tuple(sum(a[3*i+k]*b[3*k+j] for k in range(3))%2 for i in range(3) for j in range(3))
def tau(a,b,c):
    ab,ba=mm(mat(a),mat(b)),mm(mat(b),mat(a));v=mm(tuple(x^y for x,y in zip(ab,ba)),mat(c));return v[0]^v[4]^v[8]
def dot(a,b):return (a&b).bit_count()%2
def lin(bs,w):
    v=0
    for i,b in enumerate(bs):
        if w>>i&1:v^=b
    return v
def array(s,n):return ast.literal_eval(re.search(r'^def '+n+r'[^\n]*:= (.+)$',s,re.M)[1].replace('!',''))
def main():
    start=time.monotonic();pins={}
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    receipt=L/'all_centers_outer_ranks_verification.json';pin(receipt.relative_to(ROOT),SUBJECT);d=json.loads(receipt.read_text())
    assert d['new_native_premises']==0 and d['fresh_sources_compiled']==1
    for k,t in d.items():
        if k.endswith('hashes') and isinstance(t,dict):
            for p,h in t.items():
                if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
    assert len(d['rebuilt_objects_and_logs'])==1 and len(d['compiler_and_mathlib_manifest_hashes'])==2
    for p,o in d['rebuilt_objects_and_logs'].items():
        pin(p,o['source_sha256']);pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256'])
        s=(ROOT/p).read_text();log=(ROOT/o['log_path']).read_text()
        assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s) and 'error:' not in log and 'sorryAx' not in log
        gates={n:sorted(v.strip() for v in a.split(',') if v.strip()) for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
        assert gates==d['exact_public_axiom_gates'] and len(gates)==6 and set(gates)==set(re.findall(r'#print axioms ([\w.]+)',s)) and all(a==['Classical.choice','Quot.sound','propext'] for a in gates.values())
    todo=[L/'AllCenters.lean'];seen=set()
    while todo:
        p=todo.pop();key=str(p.relative_to(ROOT))
        if key in seen:continue
        seen.add(key)
        for n in re.findall(r'^import ([\w.]+)$',p.read_text(),re.M):
            q=ROOT/'lean'/Path(*n.split('.')).with_suffix('.lean')
            if q.is_file():todo.append(q)
    assert seen==set(d['formal_source_hashes']) and len(seen)==9431 and len(d['inherited_dependency_olean_hashes'])==9430
    for phrase in ['full_factor_vanish_under_dual_map','Submodule.mem_map.1 hw','sem_frame_selected_original_slots','ext t','rw [full_factor_vanish_under_dual_map,←hr]','sem_frame_original_remainder','rw [tightRemainder,originalRemainderAt,sem_frame_selected_original_slots,hk]','full_original_column_rank_le_of_left_inverse','have hi : C=B*(A*C)','Matrix.rank_mul_le_right','rw [sem_frame_original_remainder] at hh','obtain ⟨e,ha,hc⟩:=hh','sem_frame_cover','∃ e : Fin 8 ≃ originalRemainderAt D x']:
        assert phrase in s,phrase
    assert '(hr :' not in s and 'rrank' not in s
    frame=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/SemFrameNormalization.lean';text=frame.read_text()
    points=array(text,'semFramePoint');ims=array(text,'semFrameImages');bks=array(text,'semFrameInverseImages');assert len(points)==len(ims)==len(bks)==28 and len(set(points))==28
    U=[1<<i for i in range(8)];wc={lin([1,4,64,128],w) for w in range(16)}
    sem={v for v in range(1,256) if mm(mat(v),mat(v))==mat(v)};assert set(points)==sem
    transport=selected=active=reconstruction=0
    for x,im,bk in zip(points,ims,bks):
        assert lin(im,64)==x and all(lin(bk,lin(im,v))==lin(im,lin(bk,v))==v for v in range(256))
        wx={w for w in range(256) if all(not tau(x,w,a) for a in U)};assert {lin(im,w) for w in wc}==wx
        for a,b,c in product(U,repeat=3):assert tau(lin(im,a),lin(im,b),lin(im,c))==tau(a,b,c);transport+=1
        for cov in range(256):
            new=sum(dot(cov,r)<<j for j,r in enumerate(im));back=sum(dot(new,r)<<j for j,r in enumerate(bk))
            assert back==cov;reconstruction+=1
            for w in wc:assert dot(new,w)==dot(cov,lin(im,w));selected+=1
            old_live=any(dot(cov,w) for w in wx);new_live=any(dot(new,w) for w in wc)
            old_point=dot(cov,x);new_point=dot(new,64);assert old_point==new_point;active+=1
            assert old_live==new_live and (old_live and not old_point)==(new_live and not new_point)
    assert transport==14336 and selected==114688 and active==reconstruction==7168
    for k in ['same_original_full_columns_and_zero_repeated_products_retained','one_equivalence_to_same_eight_original_slots','all_full_original_first_and_third_columns_retained','same_eight_slot_equivalence_for_both_bounds','all28_actual_sem_centers','arbitrary_original_length','selected_and_active_sets_transported_slot_by_slot','left_inverse_reconstructs_each_full_original_outer_column','full_tight4_residual_obstruction_pending']:assert d[k] is True
    assert not d['intrinsic_live_floor_used'] and not d['whole_tight4_proved'] and not d['production_changed'] and d['solver_calls']==0 and d['global_rank_claim'] is None and not d['extension_field_tensor_rank_claim']
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    out=dict(status='INDEPENDENT_ALL28_ACTUAL_SAME_ORIGINAL_TIGHT4_BOTH_OUTER_RANK_LEAN_PASS',audit_source_sha256=sha(__file__),subject_receipt_sha256=SUBJECT,authenticated_unique_file_pins=len(pins),accepted_source_object_log_triples=1,source_closure=9431,inherited_objects=9430,exact_STD3_public_gates=6,new_native_premises=0,actual_SEM_centers=28,actual_tensor_transport_coefficients=transport,full_covector_radical_evaluation_identities=selected,original_point_activity_and_remainder_membership_cases=active,full_original_covector_inverse_reconstructions=reconstruction,same_original_selected_active_and_remainder_sets_checked_slot_by_slot=True,one_original_R8_equivalence_both_full_A_C_rank_le6=True,arbitrary_r_actual_live12_own4_only=True,intrinsic12_18_FLAG_or_extra_local_premise=False,residual_classification_separators_and_whole_tight4_pending=True,production_admitted=False,whole_SEM12_or_global_rank_claim=False,extension_field_tensor_rank_claim=False,compiler_exporter_producer_solver_calls=0,all_frozen_subject_bytes_preserved=True,seconds=time.monotonic()-start)
    dest=H/'independent_all_centers_outer_lean_audit.json';assert not dest.exists();dest.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
