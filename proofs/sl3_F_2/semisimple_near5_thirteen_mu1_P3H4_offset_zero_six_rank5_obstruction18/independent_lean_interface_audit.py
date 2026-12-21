"""Read-only source, witness and fresh-artifact audit; does not rebuild Lean."""
from pathlib import Path
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];N=H.name
L=ROOT/'lean/sl3_F_2'/N
F=ROOT/'.work/agent3/p3h4_offset_zero_six_rank5_fresh2'
RECEIPT='a13ff0c3d85936207e723913407ef27b41e0bf15996fe75fe644981b0e1a5610'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def dot(a,b):return(a&b).bit_count()%2
def main():
    st=time.monotonic();assert sha(L/'verification.json')==RECEIPT
    d=json.loads((L/'verification.json').read_text());assert sha(F/'verification.json')==RECEIPT
    assert d['new_native_premises']==0 and d['literal_contexts']==588
    tables=['formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes','inherited_cached_dependency_olean_hashes']
    checked=0
    for field in tables:
        for rel,pin in d[field].items():assert sha(ROOT/rel)==pin;checked+=1
    std={'Classical.choice','Quot.sound','propext'};gates={}
    for rec in d['records']:
        source=ROOT/rec['source'];stem=source.stem
        assert sha(source)==rec['source_sha256']
        assert sha(F/'lib/sl3_F_2'/N/(stem+'.olean'))==rec['rebuilt_olean_sha256']
        log=F/(stem+'.log');assert sha(log)==rec['compile_log_sha256']
        text=log.read_text();assert 'error:' not in text and 'sorryAx' not in text
        parsed={name:{a.strip() for a in raw.split(',')} for name,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
        assert len(parsed)==rec['exact_standard_three_gates'] and all(v==std for v in parsed.values())
        for name,value in parsed.items():assert name not in gates;gates[name]=sorted(value)
    assert len(d['records'])==9 and len(gates)==10 and gates==d['exact_public_axiom_gates']
    for file in L.glob('*.lean'):
        s=file.read_text();assert not re.search(r'\b(sorry|axiom|native_decide)\b',s)
    hp=H.parent/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('offset6rank5_lean_independent_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    expected=json.loads((H/'data.json').read_text())['all588_positive_actual_paired_slice_nonmembership_witnesses']
    parsed=[]
    pattern=r'⟨(\d+),(\d+),(\d+),(\d+),(\d+),!\[([\d,]+)\]⟩'
    for k in range(7):
        s=(L/f'Witnesses{k}.lean').read_text()
        tuples=re.findall(pattern,s);assert len(tuples)==84
        assert 'by decide +kernel' in s or 'decide +kernel' in s
        for x,t,y,w,f,bb in tuples:
            row=tuple(map(int,(x,t,y,w,f)))+(tuple(map(int,bb.split(','))),)
            x,t,y,w,f,b=row;assert all(0<=v<256 for v in (x,t,y,w,f,*b))
            assert y==x^t and not A.image(x,y)
            assert len(b)==5 and all(not dot(a,f) for a in b)
            assert A.tau(y,w,f)==1
            parsed.append(row)
    want=[(r['old_SEM_x'],r['original_IH_kernel_t'],r['paired_point_y'],r['positive_literal_My_input_w'],r['positive_physical_test_f_annihilating_L'],tuple(r['full_H_plus_Z_first_span_L_basis5'])) for r in expected]
    assert parsed==want and len(parsed)==588 and len(set(parsed))==588
    assert len({r[0] for r in parsed})==28
    core=(L/'Core.lean').read_text();main=(L/'Main.lean').read_text()
    assert 'D.eval=tau' in core and '∀ u,' in core
    assert 'Submodule.span_induction' in core and 'D.form_eval' in core
    assert 'tau_isSymm.form_swap12,tau_isSymm.form_swap23' in core
    assert 'physical_witness_original_cover_impossible' in main and 'contexts_ready i j' in main
    assert d['original_cross_normal_form_to_context_and_structural_cover_bridge_formalized'] is False
    assert d['entire_weight6_rank5_stratum_exclusion_formalized'] is False
    assert d['complete_actual_P3H4_obstruction_formalized'] is False
    assert sha(L/'verification.json')==RECEIPT
    out=dict(status='INDEPENDENT_LEAN_ALL588_ORIGINAL_FACTOR_COVER_INTERFACE_SCOPE_REVIEW_PASS',
        frozen_lean_receipt_sha256=RECEIPT,audit_source_sha256=sha(H/'independent_lean_interface_audit.py'),
        authenticated_source_input_tool_cached_object_pins=checked,
        authenticated_fresh_modules=9,authenticated_fresh_objects_and_logs=18,
        exact_standard_three_public_gates=10,new_native_premises=0,
        exact_original_literal_physical_witnesses=588,actual_old_SEM_centers=28,
        generic_all_original_slots_cover_coefficient_and_symmetry_proof_reviewed=True,
        automatic_normal_form_context_cover_bridge_still_pending=True,
        no_duplicate_Lean_build=True,frozen_receipts_preserved=True,
        whole_stratum_global_rank_and_production_claim=None,seconds=time.monotonic()-st)
    (H/'independent_lean_interface_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
