"""Read-only thin Boolean64 and universal original-field soundness artifact review.
No Lean, exporter, generator, solver or worker is invoked.
"""
from pathlib import Path
from itertools import product,permutations
import ast,hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];LEAN=ROOT/'lean/sl3_F_2'/H.name
SUBJECT={
 'boolean_frame_pilot_verification.json':'3cd3928567b071a5b6d6b3069ae51930e0cf8534eaaf5e42472371350cebfb62',
 'boolean_frame_soundness_verification.json':'8b622e61aafa7e819318b8e7946c70521ca27772e30283875d5f1585a934925a'}
DOCS={'BOOLEAN_FRAME_CONTROL_PILOT_LEAN_SEMANTICS.md':'bab68db242e61b4f8b72e0b71539d86678577de2ee2ff8044df554dc1f111ed5',
 'BOOLEAN_FRAME_FIELD_SOUNDNESS_LEAN_SEMANTICS.md':'324d7c0a3b3df41744db1f87f5e2354c6de3c3dd109947ad51ee72603ef03eda'}
OWN='070e9577a197725b8eaa8a0bc7e6d316f66dab858fb3df0f3dbe018b48eb406d'
STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def array(text,name):
    raw=re.search(r'^def '+name+r'[^\n]* := (.+)$',text,re.M).group(1)
    return ast.literal_eval(raw.replace('!',''))
def main():
    start=time.monotonic();dest=H/'independent_boolean_frame_lean_audit.json';assert not dest.exists()
    pins={};texts={};gates={};triples={};closures=[];records={}
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h,p
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    def text(p):
        if p not in texts:texts[p]=(ROOT/p).read_text()
        return texts[p]
    for name,h in DOCS.items():pin((H/name).relative_to(ROOT),h)
    pin((H/'independent_mixed_rows_residual_pencil_lean_audit.py').relative_to(ROOT),OWN)
    spec=importlib.util.spec_from_file_location('own_literal_only',H/'independent_mixed_rows_residual_pencil_lean_audit.py')
    G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G)
    for name,h in SUBJECT.items():
        rp=LEAN/name;pin(rp.relative_to(ROOT),h);r=json.loads(rp.read_text());records[name]=r
        assert r['status'].endswith('LEAN_PASS') and r['new_native_premises']==0
        assert not r['complete_65536_boolean_cover_proved'] and not r['actual_59_frame_cover_unconditionally_proved']
        assert not r['whole_tight4_proved'] and not r['whole_sem12_proved'] and not r['production_changed']
        assert r['solver_calls']==0 and r['global_rank_claim'] is None and not r['extension_field_catalogue_claim']
        for key,table in r.items():
            if key.endswith('hashes') and isinstance(table,dict):
                for p,h in table.items():
                    if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
        actual={}
        for source,item in r['rebuilt_objects_and_logs'].items():
            for p,h in [(source,item['source_sha256']),(item['olean_path'],item['olean_sha256']),(item['log_path'],item['log_sha256'])]:pin(p,h)
            assert source not in triples;triples[source]=item
            s=text(source);log=(ROOT/item['log_path']).read_text()
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s) and 'error:' not in log and 'sorryAx' not in log
            pairs=[(n,sorted(x.strip() for x in raw.split(',') if x.strip())) for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)]
            pairs += [(n,[]) for n in re.findall(r"'([^']+)' does not depend on any axioms",log)]
            one=dict(pairs);assert len(one)==len(pairs) and all(set(a)<=STD for a in one.values())
            names=re.findall(r'#print axioms ([\w.]+)',s);assert set(one)==set(names)
            assert not set(actual)&set(one);actual.update(one)
        assert actual==r['exact_public_axiom_gates'] and not set(gates)&set(actual);gates.update(actual)
        todo=list(r['rebuilt_objects_and_logs']);closure=set()
        while todo:
            p=todo.pop()
            if p in closure:continue
            closure.add(p)
            for imports in re.findall(r'^import ([^\n]+)$',text(p),re.M):
                for name in imports.split():
                    q='lean/'+name.replace('.','/')+'.lean'
                    if (ROOT/q).is_file():todo.append(q)
        assert closure==set(r['formal_source_hashes']);closures.append(len(closure))
        objects=r['inherited_dependency_olean_hashes'];byname={}
        for p in objects:byname.setdefault(Path(p).name,[]).append(p)
        for source in closure-set(r['rebuilt_objects_and_logs']):
            module=str(Path(source).relative_to('lean').with_suffix('.olean'))
            assert any(p.endswith('/'+module) for p in byname.get(Path(module).name,[])),source
        assert len(objects)==len(closure)-len(r['rebuilt_objects_and_logs'])
    pilot=records['boolean_frame_pilot_verification.json'];sound=records['boolean_frame_soundness_verification.json']
    assert closures==[2,9433] and len(triples)==3 and len(gates)==7
    assert pilot['fresh_sources_compiled']==pilot['reused_successful_source_objects']==1 and pilot['literal_boolean_pilot_cases']==64
    assert pilot['no_new_local_field_or_physical_proof_imports'] and pilot['copied_tables_field_calibration_required']
    assert not pilot['field_control_soundness_proved'] and pilot['zero_and_repeated_original_column_controls_retained']
    assert sound['fresh_sources_compiled']==1 and sound['reused_successful_source_objects']==0
    for key in ['generic_all_natural_code_soundness','exact_copied_physical_tables_field_calibration_proved',
                'boolean_witness_implies_original_FrameCodeControl','full_original_first_and_third_paired_columns_retained',
                'singular_original_nonzero_kernel_branch_retained','same_shared_original_slot_permutation_retained']:assert sound[key]
    table_gate='Sl3Rank.BooleanFrameControls.literal_boolean_tables_bounded'
    assert set(gates[table_gate])=={'propext'} and all(set(a)==STD for n,a in gates.items() if n!=table_gate)
    cs=(LEAN/'BooleanFrameControlCore.lean').read_text();ps=(LEAN/'BooleanFrameControlPilot.lean').read_text();ss=(LEAN/'BooleanFrameControlSound.lean').read_text()
    ds=(LEAN/'PositiveFrameCodeData.lean').read_text();old=(LEAN/'PositiveFrameCodePilot.lean').read_text()
    first,third=array(cs,'representativeFirst'),array(cs,'representativeThird')
    assert first==array(ds,'representativeFirst') and third==array(ds,'representativeThird') and len(first)==len(third)==59
    permutations4=[list(p) for p in permutations(range(4))]
    assert array(cs,'slotCodes')==array(ds,'sharedSlotCodes')==permutations4
    sym=array(cs,'stabilizerRows');physical=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/PhysicalProfileNormalization.lean'
    assert sym==array(physical.read_text(),'stabilizerImages') and len(sym)==12 and all(len(row)==8 for row in sym)
    assert array(cs,'zPositions')==[1,3,4,5] and array(cs,'sliceRows')==[4,8,1,2]
    def dot(a,b):return (a&b).bit_count()%2
    def combo(rows,mask):
        z=0
        for i,v in enumerate(rows):
            if mask>>i&1:z^=v
        return z
    def lift(v):return sum((v>>i&1)<<j for i,j in enumerate([1,3,4,5]))
    def full(code):return [lift(code>>(4*t)&15) for t in range(4)]
    def matrix(A,C):return [combo(C,sum((a>>i&1)<<t for t,a in enumerate(A))) for i in range(8)]
    units=[1<<i for i in range(8)];mx=[sum(G.tau(64,a,b)<<j for j,b in enumerate(units)) for a in units]
    assert [sum((mx[i]>>j&1)<<k for k,j in enumerate([1,3,4,5])) for i in [1,3,4,5]]==[4,8,1,2]
    for A,C in zip(first,third):assert G.rank(A)==G.rank(C)==4 and matrix(A,C)==mx
    for images in sym:
        assert G.rank(images)==8 and images[6]==64
        for a,b,c in product(range(8),repeat=3):assert G.tau(images[a],images[b],images[c])==G.tau(units[a],units[b],units[c])
    # Exhaust every4-bit dot input, matching Boolean XOR/AND to field parity.
    for a,b in product(range(16),repeat=2):
        bit=((bool(a&1) and bool(b&1))^(bool(a&2) and bool(b&2)))^((bool(a&4) and bool(b&4))^(bool(a&8) and bool(b&8)))
        assert bit==bool(dot(a,b))
    codes,witnesses=array(ps,'pilotCodes'),array(ps,'pilotWitnesses')
    assert codes==array(old,'pilotFrameCodes') and witnesses==array(old,'pilotFrameWitnesses') and len(set(codes))==len(codes)==64
    clauses=re.findall(r'private theorem booleanFrameCase_(\d{3}) : WitnessCheck (\d+) (\d+) (\d+) (\d+) := by\n  decide \+kernel',ps)
    assert len(clauses)==64 and re.findall(r'  · exact booleanFrameCase_(\d{3})',ps)==[f'{i:03d}' for i in range(64)]
    positive=singular=0;reps=set()
    for i,(code,(kernel,partner,w)) in enumerate(zip(codes,witnesses)):
        assert list(map(int,clauses[i]))==[i,code,kernel,partner,w] and 0<=code<65536
        A=full(code)
        if kernel:
            assert 0<kernel<16 and combo([code>>(4*t)&15 for t in range(4)],kernel)==0;singular+=1
        else:
            assert 0<w<=33984 and 0<=partner<65536 and G.rank(A)==4
            C=full(partner);assert matrix(A,C)==mx
            v=w-1;rep=v//576%59;s=v//48%12;swap=v//24%2;p=v%24
            aa,cc=(C,A) if swap else (A,C)
            moved=lambda F:[sum(dot(F[t],row)<<j for j,row in enumerate(sym[s])) for t in permutations4[p]]
            assert moved(aa)==first[rep] and moved(cc)==third[rep];positive+=1;reps.add(rep)
            # Check exactly the two32-bit Boolean normalizer equation families as well.
            for t,k in product(range(4),range(8)):
                row=sum((sym[s][k]>>j&1)<<i for i,j in enumerate([1,3,4,5]))
                ai=sum((aa[permutations4[p][t]]>>j&1)<<i for i,j in enumerate([1,3,4,5]))
                ci=sum((cc[permutations4[p][t]]>>j&1)<<i for i,j in enumerate([1,3,4,5]))
                assert dot(row,ai)==(first[rep][t]>>k&1) and dot(row,ci)==(third[rep][t]>>k&1)
    assert (positive,singular)==(62,2) and reps==set(range(59))
    assert '(code kernel partner w : ℕ)' in ss and '(h : WitnessCheck code kernel partner w)' in ss
    assert '(hcover : ∀ code : Fin 65536, ∃ kernel partner w,' in ss
    assert '(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)' in ss and '(hw : D.wt2 (vec 8 64)=4)' in ss
    assert '(fun t => D.a (e t)) (fun t => D.c (e t)) w' in ss
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    result=dict(status='SEPARATE_BOOLEAN64_TABLES_AND_UNIVERSAL_FIELD_SOUNDNESS_LEAN_ARTIFACT_REVIEW_PASS',audit_source_sha256=sha(__file__),
       subject_receipt_hashes=SUBJECT,subject_document_hashes=DOCS,own_literal_helper_sha256=OWN,authenticated_unique_pins=len(pins),
       repository_source_closures=closures,inherited_object_counts=[0,9432],accepted_source_object_log_triples=3,
       exact_STD3_gates=6,exact_propext_only_gates=1,new_native_premises=0,full_qualified_module_object_paths_checked=True,
       all64_Boolean_literal_clauses_and_full_field_controls_reconstructed=True,positive_controls=62,singular_controls=2,
       all256_four_bit_dot_truths=True,physical_stabilizer_coefficients_checked=6144,all59_exact_paired_source_products_checked=True,
       generic_soundness_for_all_Nat_parameters=True,exact_physical_table_calibration_retained=True,
       full_original_outer_factors_one_shared_permutation_and_swap_retained=True,
       actual_wrapper_arbitrary_r_tensor_eval_and_own4_only=True,full65536_Boolean_cover_premise_explicit=True,
       no_unconditional59_full65536_or_whole_SEM12_claim=True,no_full_decomposition_transport_or_residual_cover_inferred=True,
       compiler_exporter_generator_solver_worker_calls=0,all_frozen_bytes_preserved=True,production_global_extension_claim=False,
       seconds=time.monotonic()-start)
    dest.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
if __name__=='__main__':main()
