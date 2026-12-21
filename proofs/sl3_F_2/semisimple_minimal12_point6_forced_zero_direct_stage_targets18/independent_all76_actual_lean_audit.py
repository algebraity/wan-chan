"""Read-only full-family original-coordinate and accepted-artifact review.

No subject exporter, verifier, compiler, solver, or failed object is executed.
The elementary square-free polynomial arithmetic is reused from our earlier
two-leaf independent audit; every one of the 76 literal chains is replayed.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib, importlib.util, json, re, time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
NAME='semisimple_minimal12_point6_forced_zero_direct_stage_targets18'
LEAN=Path('lean/sl3_F_2')/NAME
STD={'Classical.choice','Quot.sound','propext'}
ACTUAL=STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1',
            'Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
PRIMARY='f4a93409987fb252784a38309a8f44a2bc93d36b575016390f2e318e33439795'

def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load_module(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    result=importlib.util.module_from_spec(spec);spec.loader.exec_module(result)
    return result
def definitions(text,leaf):
    return {n:b.strip() for n,b in re.findall(
        r'^def ('+leaf+r'(?:_stage\d+|_stages)?)\b(.*?)(?=^(?:def|theorem|end) |\Z)',
        text,re.M|re.S)}
def parse_gates(text):
    pairs=re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)
    assert len(pairs)==len({n for n,_ in pairs})
    return {n:sorted(x.strip() for x in values.split(',') if x.strip()) for n,values in pairs}

def main():
    started=time.monotonic();pins={}
    def pin(path,digest):
        assert re.fullmatch('[a-f0-9]{64}',digest)
        if path in pins: assert pins[path]==digest,path
        else:
            assert sha(ROOT/path)==digest,path
            pins[path]=digest
    def tables(data):
        for key,value in data.items():
            if isinstance(value,dict) and (key.endswith('hashes') or key.endswith('_pins')):
                for path,digest in value.items():
                    if isinstance(digest,str) and re.fullmatch('[a-f0-9]{64}',digest):pin(path,digest)
    rp=str(LEAN/'verification.json');pin(rp,PRIMARY)
    receipt=json.loads((ROOT/rp).read_text());tables(receipt)
    assert receipt['fresh_sources_compiled']==63 and receipt['literal_case_count']==76
    assert receipt['new_native_premises']==0 and receipt['exact_new_public_axiom_gate_count']==251
    assert not receipt['actual_whole_SEM12_point6_exclusion_proved']
    assert not receipt['production_changed'] and receipt['solver_calls']==0
    helper='proofs/sl3_F_2/'+NAME+'/independent_direct_and_multiround_lean_audit.py'
    pin(helper,'6dee0657f35dd8848dbb833b5401c04269ab5ad99f0b9233c81429278c602751')
    A=load_module('reviewer_original_polynomial_arithmetic',ROOT/helper)
    actual='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py'
    pin(actual,'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b')
    M=load_module('reviewer_sparse_actual_trace_tensor',ROOT/actual);T,_=M.actual()
    qp='proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json'
    pin(qp,'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44')
    query=json.loads((ROOT/qp).read_text())
    layout=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/CanonicalLayout.lean').read_text()
    AB=A.literal(layout,'canonicalActiveBasis');RB=A.literal(layout,'canonicalRemainderBasis')
    main_path=LEAN/'Main.lean';main=(ROOT/main_path).read_text()
    imports=re.findall(r'^import (.*ForcedZero\d+_\d+_\d+)$',main,re.M)
    sources=[str(Path('lean')/Path(*p.split('.')).with_suffix('.lean')) for p in imports]
    keys=[tuple(map(int,re.search(r'ForcedZero(\d+_\d+_\d+)\.lean$',p).group(1).split('_'))) for p in sources]
    entries=[tuple(map(int,m)) for m in re.findall(r'⟨\((\d+),(\d+),(\d+)\),forcedZero_',main)]
    assert len(sources)==len(set(sources))==76 and keys==entries==sorted(keys)
    assert [list(k) for k in keys]==receipt['exact_ordered_literal_cases']
    assert hashlib.sha256(json.dumps(keys,separators=(',',':')).encode()).hexdigest()==receipt['ordered_literal_cases_sha256']
    certificate_keys=[]
    for p in sorted((ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18').glob('certificates_shard*.json')):
        assert str(p.relative_to(ROOT)) in pins,p
        for item in json.loads(p.read_text())['cases']:
            if item['leaf']=='ACTIVE_LINE_ZERO':
                assert not item['diagonal_all_six'];certificate_keys.append(tuple(item['case']))
    assert sorted(certificate_keys)==keys
    records=dict(receipt['rebuilt_objects_and_logs'])
    fresh=set(records);assert len(fresh)==63 and str(main_path) in fresh
    snapshot='.work/agent3/sem12_all_forced_zero_fresh/memory_recovery_completed_snapshot.json'
    pin(snapshot,'8825b60ceb03ab23b173ccc8b6f5e4da74679d15d2540418d2b844cf5b2a3091')
    snap=json.loads((ROOT/snapshot).read_text())
    assert snap['status']=='OWN_FORCED_ZERO_BATCH_MEMORY_RECOVERY_STOP_READINESS_PASS'
    assert len(snap['completed_objects_and_logs'])==11
    for source,item in snap['completed_objects_and_logs'].items():
        assert source not in records;records[source]=item
    for directory,digest in [
        ('semisimple_minimal12_point6_forced_zero_targets18','5bad2b7a89d025b75d54ba68f80514149759ae52806e3e76f4aa72c31ae5e097'),
        ('semisimple_minimal12_point6_forced_zero_split_literal_rows_targets18','4297e700c58c936cb2ff88d33570c3a6ae7abd841ea1bb01ba135856e3309def'),
        (NAME,'9d74e238af0567071f7f5d49f9216bfd2b970f33a53f33911ec8621d553119ac')]:
        path=str(Path('lean/sl3_F_2')/directory/'first_verification.json');pin(path,digest)
        old=json.loads((ROOT/path).read_text());assert old['new_native_premises']==0 and old['status'].endswith('LEAN_PASS')
        tables(old)
        for source,item in old['rebuilt_objects_and_logs'].items():
            assert source not in records;records[source]=item
    assert set(records)==set(sources)|{str(main_path)} and len(records)==77
    all_gates={};fresh_gates={};counts=Counter()
    for source,item in records.items():
        if 'returncode' in item:assert item['returncode']==0,source
        pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256'])
        source_text=(ROOT/source).read_text();log=(ROOT/item['log_path']).read_text()
        assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',source_text),source
        assert 'error:' not in log and 'sorryAx' not in log,source
        gates=parse_gates(log)
        if 'exact_public_axiom_gates' in item:assert gates==item['exact_public_axiom_gates']
        if source==str(main_path):
            expected={
                'Sl3Rank.Sl3.Sem12ProfileCounts.all_forced_zero_good':sorted(STD),
                'Sl3Rank.Sl3.Sem12ProfileCounts.all_forced_zero_literal_matches':sorted(STD),
                'Sl3Rank.Sl3.Sem12ProfileCounts.all76_forced_zero_actual_original_raw_impossible':sorted(ACTUAL)}
            assert gates==expected
        else:
            leaf='forcedZero_'+Path(source).stem.removeprefix('ForcedZero')
            assert set(gates)=={'Sl3Rank.Sl3.Sem12SlotMinors.'+leaf+'_'+suffix for suffix in (
                ['good','ordinary_impossible','literalSourceRows_eq','literalSourceRhs_eq']
                if 'literalSourceRows_eq' in source_text else ['good','ordinary_impossible'])}
            for name,axioms in gates.items():assert set(axioms)==({'propext'} if name.endswith('literalSourceRhs_eq') else STD)
        assert not set(gates)&set(all_gates)
        all_gates.update(gates)
        if source in fresh:fresh_gates.update(gates)
    assert len(fresh_gates)==251 and len(all_gates)==283
    reports=[];chain_digest=hashlib.sha256();legacy_source_hashes={}
    canonical=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/CanonicalTarget.lean').read_text()
    target_code=int(re.search(r'^def canonicalTargetCode\s*:.*?:=\s*(\d+)',canonical,re.M).group(1))
    for source,key in zip(sources,keys):
        text=(ROOT/source).read_text();leaf='forcedZero_'+'_'.join(map(str,key))
        leafblock=text.split('def '+leaf+' :',1)[1].split('\ndef ',1)[0]
        profiles=json.loads(re.search(r'profiles := (.*?),left :=',leafblock).group(1).replace('!',''))
        left=json.loads(re.search(r'left := (.*?),right :=',leafblock).group(1).replace('!',''))
        right=json.loads(re.search(r'right := (.*?),target :=',leafblock).group(1).replace('!',''))
        i,a,c=key
        assert profiles==query['representatives40'][i]['first_W12']
        assert left==[AB[a] if p&4 else RB[c] for p in profiles]
        assert right==[AB[c] if p&4 else RB[a] for p in profiles]
        assert 'target := canonicalTargetCode' in leafblock and 'transpose := false' in leafblock
        rows=[];rhs=[];code=0
        for h,u,v in product(range(4),range(8),range(8)):
            rows.append(A.xor(1<<(25*t+5*j+k) for t in range(12) if profiles[t]>>h&1
                for j,k in product(range(5),repeat=2) if left[t][j]>>u&1 and right[t][k]>>v&1))
            bit=T[1<<u][query['W_basis'][h]]>>v&1;rhs.append(bit);code|=bit<<(64*h+8*u+v)
        assert code==target_code
        if 'def '+leaf+'_literalSourceRows' in text:
            assert rows==A.literal(text,leaf+'_literalSourceRows') and rhs==A.literal(text,leaf+'_literalSourceRhs')
        rows=[r|(b<<300) for r,b in zip(rows,rhs)]
        stages=re.findall(r'^def '+leaf+r'_stage(\d+) : OriginalLabeledStep :=\n(.*?)(?=^def )',text,re.M|re.S)
        nstages=int(re.search(r'count := (\d+),stages :=',leafblock).group(1))
        assert [int(n) for n,_ in stages]==list(range(nstages))
        stage_list=re.search(r'^def '+leaf+r'_stages\b[^\n]*?:=\s*(.+)$',text,re.M).group(1)
        assert [int(n) for n in re.findall(leaf+r'_stage(\d+)',stage_list)]==list(range(nstages))
        appended=[];minors=cells=0
        for n,block in stages:
            free=int(re.search(r'free := (\d+)',block).group(1))
            raw=re.search(r'freeAt := (.*)',block).group(1).strip()
            at=[] if raw=='Fin.elim0' else json.loads(raw.replace('!',''))
            assert len(at)==len(set(at))==free and all(0<=x<300 for x in at)
            labels=[tuple(map(int,v)) for v in re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩',block)]
            readouts=[(int(p),int(f),json.loads(refs)) for p,f,refs in re.findall(r'⟨(\d+),(\d+),(\[[0-9,]*\])⟩',block)]
            assert len(readouts)==4*len(labels)==4*int(re.search(r'count := (\d+)',block).group(1))
            poly=set()
            for j,(t,b,e,f,g) in enumerate(labels):
                assert 0<=t<12 and 0<=b<e<5 and 0<=f<g<5
                forms=[]
                for k,(aa,cc) in enumerate(((b,f),(b,g),(e,f),(e,g))):
                    coordinate=25*t+5*aa+cc;mask,form,refs=readouts[4*j+k]
                    assert mask==1<<coordinate and form>>(free+1)==0
                    assert all(0<=index<len(rows) for index in refs)
                    assert A.xor(rows[index] for index in refs)==(1<<coordinate)^A.xor(1<<at[v-1] for v in A.bits(form) if v)^((form&1)<<300)
                    forms.append(form);cells+=1
                poly^=A.multiply(forms[0],forms[3])^A.multiply(forms[1],forms[2]);minors+=1
            tr=int(re.search(r'targetRow := (\d+)',block).group(1))
            bit=int(re.search(r'targetRhs := (\d+)',block).group(1))
            form=int(re.search(r'targetForm := (\d+)',block).group(1))
            assert form>>(free+1)==0 and bit==form&1
            assert tr==A.xor(1<<at[v-1] for v in A.bits(form) if v) and poly==A.affine(form)
            rows.append(tr|(bit<<300));appended.append((tr,bit))
        reads=json.loads(leafblock.split('readouts :=',1)[1].rsplit('}',1)[0].strip().replace('!',''))
        assert len(reads)==12;units=0
        for t,p in enumerate(profiles):
            if p&4:
                assert len(reads[t])==5
                for j,refs in enumerate(reads[t]):
                    assert all(0<=index<len(rows) for index in refs)
                    assert A.xor(rows[index] for index in refs)==1<<(25*t+20+j);units+=1
        assert units==30
        legacy=Path('lean/sl3_F_2/semisimple_minimal12_point6_forced_zero_targets18')/('ForcedZero'+'_'.join(map(str,key))+'.lean')
        legacy_source_hashes[str(legacy)]=sha(ROOT/legacy)
        pin(str(legacy),legacy_source_hashes[str(legacy)])
        assert definitions(text,leaf)==definitions((ROOT/legacy).read_text(),leaf)
        assert len(definitions(text,leaf))==nstages+2
        ordinary=text.split('theorem '+leaf+'_ordinary_impossible',1)[1]
        assert all(x in ordinary for x in ('(hNonzero :','(hNA :','(hNC :','(hPositive :'))
        record=dict(case=list(key),stages=nstages,original_slot_minors=minors,cell_readouts=cells,final_unit_readouts=units)
        reports.append(record);chain_digest.update(json.dumps(record,sort_keys=True,separators=(',',':')).encode())
        counts.update(stages=nstages,minors=minors,cells=cells,units=units)
    assert 'exact original_forced_zero_target_actual_raw_impossible' in main
    theorem=main.split('theorem all76_forced_zero_actual_original_raw_impossible',1)[1].split(': False :=',1)[0]
    assert all(p in theorem for p in ('(m : Fin 76)','(hr : r≤18)','(hD : D.eval=tau)','(e : Fin 12 ↪ Fin r)','(hc : CanonicalOriginalRawCase'))
    assert not any(p in theorem for p in ('hNonzero','hPositive','hNA','hNC','hdiag','hmatch'))
    bridge=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/ForcedZeroActual.lean').read_text()
    assert 'canonical_actual_raw_case_supplies_complete_witness hr D hD e i a c hc' in bridge
    assert 'canonical_positive_original_active_reindex' in bridge and 'hc.firstPositive' in bridge and 'hc.thirdPositive' in bridge
    radical=[v for v in range(256) if T[64][v]==0]
    assert len(radical)==16
    active_radical_checks=0
    for basis in AB:
        assert len(basis)==5
        for value in basis[:4]:
            for z in radical:assert M.dot(value,z)==0;active_radical_checks+=1
        assert any(M.dot(basis[4],z) for z in radical)
    for path,digest in pins.items():assert sha(ROOT/path)==digest,path
    out=dict(status='INDEPENDENT_ALL76_FORCED_ZERO_ORDINARY_AND_ACTUAL_ORIGINAL_FAMILY_LEAN_REVIEW_PASS',
        audit_source_sha256=sha(Path(__file__)),primary_receipt_sha256=PRIMARY,
        authenticated_unique_file_pins=len(pins),accepted_leaf_objects=76,accepted_collection_objects=1,
        fresh_objects=63,reused_successful_objects=14,exact_fresh_public_axiom_gates=len(fresh_gates),
        all_accepted_public_axiom_gates=len(all_gates),axiom_set_census=dict(Counter(','.join(v) for v in all_gates.values())),
        exact_ordered_cases_sha256=receipt['ordered_literal_cases_sha256'],literal_case_count=76,
        reconstructed_actual_initial_rows=76*256,full_original_domain_basis_vectors_matched=76*120,
        necessary_minor_stages_replayed=counts['stages'],original_slot_minors_replayed=counts['minors'],
        original_product_cell_XORs_replayed=counts['cells'],final_original_active_unit_readouts=counts['units'],
        literal_replay_digest=chain_digest.hexdigest(),literal_replay_cases=reports,
        observed_legacy_comparator_source_hashes=legacy_source_hashes,
        active_domain_nonlast_radical_annihilation_checks=active_radical_checks,
        reviewer_preparation_schema_failure_preserved='.work/agent4/forced76_initial_optional_returncode_20261016.json',
        reviewer_preparation_legacy_pin_assumption_failure_preserved='.work/agent4/forced76_initial_legacy_pin_assumption_20261016.json',
        all_legacy_ordinary_target_and_stage_definitions_unchanged=True,
        exact_same_original300_vector_through_all_rounds=True,
        actual_interface_has_no_external_support_nonzero_positive_or_layout_match_premise=True,
        actual_raw_case_membership_premise_explicit=True,failed_objects_accepted=0,
        no_subject_exporter_verifier_compiler_or_solver_run=True,new_native_premises=0,
        all_frozen_bytes_preserved=True,exact_family_catalogue_adapter_proved=False,
        whole_SEM12_point6_exclusion_proved=False,production_admitted=False,
        global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-started)
    (HERE/'independent_all76_actual_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))

if __name__=='__main__':main()
