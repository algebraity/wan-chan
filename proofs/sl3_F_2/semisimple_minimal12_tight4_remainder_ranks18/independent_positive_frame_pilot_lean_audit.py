"""Read-only frame encoder/conditional-full-cover and exact64 pilot review."""
from pathlib import Path
from itertools import product,permutations
import ast,hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
RECEIPT='10cd4c32cb1517d44c073af82fd81caf1c191da4973dc0d5fff280af821ff0f1'
DOC='011c0a3e2aab5fe1c908ab69775f30c528e5289cb669506aa1e57ee063381d13'
OWN='070e9577a197725b8eaa8a0bc7e6d316f66dab858fb3df0f3dbe018b48eb406d'
PRE='Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.'
STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def array(text,name):
    raw=re.search(r'^def '+name+r'[^\n]* := (.+)$',text,re.M).group(1)
    return ast.literal_eval(raw.replace('!',''))
def main():
    start=time.monotonic();dest=H/'independent_positive_frame_pilot_lean_audit.json';assert not dest.exists();pins={};texts={};gates={}
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h,p
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    def source(p):
        if p not in texts:texts[p]=(ROOT/p).read_text()
        return texts[p]
    rp=L/'positive_frame_pilot_verification.json';pin(rp.relative_to(ROOT),RECEIPT);pin((H/'POSITIVE_FRAME_CODE_LEAN_SEMANTICS.md').relative_to(ROOT),DOC)
    own=H/'independent_mixed_rows_residual_pencil_lean_audit.py';pin(own.relative_to(ROOT),OWN)
    spec=importlib.util.spec_from_file_location('own_positive_literal_arithmetic',own);G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G)
    d=json.loads(rp.read_text());assert d['status'].endswith('LEAN_PASS') and d['new_native_premises']==0
    assert d['fresh_sources_compiled']==1 and d['reused_successful_source_objects']==2 and d['literal_positive_pilot_cases']==64
    assert d['complete_binary_matrix_encoder_proved'] and d['complete_65536_positive_control_premise_explicit'] and d['unchanged_original_paired_full_columns_retained']
    assert not d['actual_59_frame_cover_unconditionally_proved'] and not d['whole_tight4_proved'] and not d['whole_sem12_proved'] and not d['production_changed'] and d['solver_calls']==0 and d['global_rank_claim'] is None
    for key,table in d.items():
        if key.endswith('hashes') and isinstance(table,dict):
            for p,h in table.items():
                if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
    assert len(d['formal_source_hashes'])==9432 and len(d['inherited_dependency_olean_hashes'])==9429 and len(d['rebuilt_objects_and_logs'])==3
    for p,r in d['rebuilt_objects_and_logs'].items():
        for path,h in [(p,r['source_sha256']),(r['olean_path'],r['olean_sha256']),(r['log_path'],r['log_sha256'])]:pin(path,h)
        s=source(p);log=(ROOT/r['log_path']).read_text()
        assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s) and 'error:' not in log and 'sorryAx' not in log
        pairs=[(n,sorted(x.strip() for x in raw.split(',') if x.strip())) for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)]
        pairs +=[(n,[]) for n in re.findall(r"'([^']+)' does not depend on any axioms",log)]
        actual=dict(pairs);assert len(actual)==len(pairs) and all(set(v)==STD for v in actual.values())
        names=re.findall(r'#print axioms ([\w.]+)',s);names={n if n.startswith('Sl3Rank.') else PRE+n for n in names}
        assert set(actual)==names and not set(gates)&set(actual);gates.update(actual)
    assert gates==d['exact_public_axiom_gates'] and len(gates)==9
    todo=list(d['rebuilt_objects_and_logs']);closure=set()
    while todo:
        p=todo.pop()
        if p in closure:continue
        closure.add(p)
        for line in re.findall(r'^import ([^\n]+)$',source(p),re.M):
            for name in line.split():
                q='lean/'+name.replace('.','/')+'.lean'
                if (ROOT/q).is_file():todo.append(q)
    assert closure==set(d['formal_source_hashes'])
    suffixes={str(Path(p).relative_to('lean').with_suffix('.olean')) for p in closure-set(d['rebuilt_objects_and_logs'])}
    object_names={}
    for p in d['inherited_dependency_olean_hashes']:object_names.setdefault(Path(p).name,[]).append(p)
    for p in suffixes:
        assert any(q.endswith('/'+p) for q in object_names[Path(p).name]),p
    ds=(L/'PositiveFrameCodeData.lean').read_text();ss=(L/'PositiveFrameCodeSemantics.lean').read_text();ps=(L/'PositiveFrameCodePilot.lean').read_text()
    prep_path=next(p for p in d['authenticated_input_hashes'] if p.endswith('/preparation.json'));prep=json.loads((ROOT/prep_path).read_text())
    first=array(ds,'representativeFirst');third=array(ds,'representativeThird');perms=array(ds,'sharedSlotCodes')
    assert first==[r['B'] for r in prep['representative_full_pairs']] and third==[r['C'] for r in prep['representative_full_pairs']] and len(first)==len(third)==59
    assert perms==prep['shared_permutations']==[list(p) for p in permutations(range(4))]
    phys=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/PhysicalProfileNormalization.lean'
    sym=array(phys.read_text(),'stabilizerImages');assert sym==prep['symmetry_images'] and len(sym)==12
    def dot(a,b):return (a&b).bit_count()%2
    def combo(bs,w):
        out=0
        for i,v in enumerate(bs):
            if w>>i&1:out^=v
        return out
    def lift(v):return sum((v>>i&1)<<j for i,j in enumerate([1,3,4,5]))
    def full(code):return [lift(code>>(4*t)&15) for t in range(4)]
    def matrix(A,C):return [combo(C,sum((a>>i&1)<<t for t,a in enumerate(A))) for i in range(8)]
    units=[1<<i for i in range(8)];mx=[sum(G.tau(64,u,v)<<j for j,v in enumerate(units)) for u in units]
    assert prep['actual_slice_rows']==mx
    for A,C in zip(first,third):assert G.rank(A)==G.rank(C)==4 and matrix(A,C)==mx and all(v==lift(sum((v>>j&1)<<i for i,j in enumerate([1,3,4,5]))) for v in A+C)
    for images in sym:
        assert G.rank(images)==8 and images[6]==64
        for a,b,c in product(range(8),repeat=3):assert G.tau(images[a],images[b],images[c])==G.tau(units[a],units[b],units[c])
    codes=array(ps,'pilotFrameCodes');witnesses=array(ps,'pilotFrameWitnesses');assert len(codes)==len(set(codes))==len(witnesses)==64
    blocks=re.findall(r'private theorem pilotFrameCase_(\d{3}) : FrameCodeControl (\d+) (\d+) (\d+) (\d+) := by\n  unfold FrameCodeControl PositiveFrameControl NormalizesPair\n  decide \+kernel',ps)
    assert len(blocks)==64 and re.findall(r'  · exact pilotFrameCase_(\d{3})',ps)==[f'{i:03d}' for i in range(64)]
    positive=singular=0;reps=set();actions=[]
    for i,(code,record) in enumerate(zip(codes,witnesses)):
        k,c,w=record;assert 0<=code<65536 and record==prep['code_witness_records'][code] and list(map(int,blocks[i]))==[i,code,k,c,w]
        A=full(code)
        if k:
            assert 0<k<16 and combo([code>>(4*t)&15 for t in range(4)],k)==0;singular+=1
        else:
            assert 0<w<=33984 and 0<=c<65536 and G.rank(A)==4;C=full(c);assert matrix(A,C)==mx
            v=w-1;rep=v//576%59;s=v//48%12;swap=v//24%2;p=v%24;images=sym[s]
            def move(x):return sum(dot(x,a)<<j for j,a in enumerate(images))
            aa,cc=(C,A) if swap else (A,C)
            assert [move(aa[t]) for t in perms[p]]==first[rep] and [move(cc[t]) for t in perms[p]]==third[rep]
            reps.add(rep);actions.append((s,swap,p));positive+=1
    assert (positive,singular)==(62,2) and reps==set(range(59)) and any(s for s,_,_ in actions) and any(s for _,s,_ in actions) and any(p for _,_,p in actions)
    assert '∃ code : Fin 65536, frameMatrix code.val=A' in ss and '(hcover : ∀ code : Fin 65536, ∃ kernel partner w,' in ss
    assert 'rw [ha,hc]\n  exact hnormal' in ss and '(fun t => D.a (e t)) (fun t => D.c (e t))' in ss
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    out=dict(status='SEPARATE_POSITIVE_FRAME_ENCODER_CONDITIONAL_COVER_AND_EXACT64_PILOT_LEAN_REVIEW_PASS',audit_source_sha256=sha(__file__),retained_own_literal_helper_sha256=OWN,
        subject_receipt_sha256=RECEIPT,semantic_document_sha256=DOC,authenticated_unique_file_pins=len(pins),repository_source_closure=9432,inherited_objects=9429,
        accepted_source_object_log_triples=3,retained_previously_accepted_objects=2,new_pilot_only_compile=1,exact_STD3_gates=9,new_native_premises=0,full_qualified_Lean_module_object_paths_checked=True,
        all64_literal_checks_reconstructed=True,positive_normalizations=positive,singular_kernel_controls=singular,all59_representatives_have_positive_control=True,
        actual_stabilizer_tensor_coefficients_checked=12*512,all59_representative_full_source_identities_checked=True,one_common_original_slot_permutation_and_full_outer_pair_preserved=True,
        actual_wrapper_arbitrary_length_own4_only=True,full65536_cover_premise_explicit=True,full65536_records_not_independently_checked=True,
        unconditional59_all_center_transform_residual_or_wholeSEM12_not_inferred=True,compiler_producer_exporter_solver_or_worker_calls=0,all_frozen_bytes_preserved=True,
        production_global_or_extension_claim=False,seconds=time.monotonic()-start)
    dest.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
