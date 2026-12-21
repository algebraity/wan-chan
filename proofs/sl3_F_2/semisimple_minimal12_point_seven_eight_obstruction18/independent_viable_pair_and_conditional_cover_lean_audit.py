"""Read-only viable-pair139 and conditional actual composition artifact audit.
No exporter, verifier, compiler, worker or solver is imported or executed.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import ast, hashlib, json, re, time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
STD={'Classical.choice','Quot.sound','propext'}
SUBJECTS={
 'viable_pair_cover_verification.json':'853e27960980c0b97e10ac599400fa337a4c7fe570358298b792494cfff19440',
 'viable_pair_core_verification.json':'30cc08b237258ef5906b0b0b78b9c94e526c9771b00c17ccb3adb7b9b0c8df93',
 'actual_viable_modes_verification.json':'7176336f4540c41339d69b41dc7ab8924a90cbbb79144bd70104b717fd9c0295',
 'actual_line_cover_conditional_verification.json':'3cc8712e4fe79b01b4360d710eb8701c7f9b40a3851f419df0171585f142559f'}
DOCS=['FULL_VIABLE_PAIR_AND_METADATA_LEAN_SEMANTICS.md','COMPATIBLE_VIABLE_PAIR_CORE_LEAN_SEMANTICS.md',
 'ACTUAL_VIABLE_MODE_PAIRS_CONDITIONAL_LEAN_SEMANTICS.md','CONDITIONAL_ACTUAL_LINE_COVER_LEAN_SEMANTICS.md']
def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()
def table(s,n):return ast.literal_eval(re.search(r'^def '+n+r'[^\n]*:= (.+)$',s,re.M)[1].replace('!',''))
def packed(s,n):return int(re.search(r'^def '+n+r'\s*:\s*ℕ\s*:=\s*(0x[0-9a-f]+)$',s,re.M)[1],16)
def entry(v,w,i):return v>>(w*i)&((1<<w)-1)
def field(s,n):return ast.literal_eval(re.search(r'^\s+'+n+r' := (.+)$',s,re.M)[1].replace('!','').removesuffix(' }'))

def main():
    tick=time.monotonic();pins={};texts={};receipts=[];gates={};triples=0
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h,p
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    def source(p):
        if p not in texts:texts[p]=(ROOT/p).read_text()
        return texts[p]
    for doc in DOCS:pin((H/doc).relative_to(ROOT),sha(H/doc))
    baseline=L/'base_live_capacity_verification.json';pin(baseline.relative_to(ROOT),'284529e60cb994f27eb460d7d8c9135b6a6b2aa8e3c0cede273b6b8fff615f7e')
    old=set(json.loads(baseline.read_text())['qualified_axioms']);assert len(old)==76
    for name,h in SUBJECTS.items():
        pin((L/name).relative_to(ROOT),h);d=json.loads((L/name).read_text());receipts.append(d)
        assert d['new_native_premises']==0 and not d['whole_point7_8_proved'] and not d['production_changed']
        assert d['solver_calls']==0 and d['global_rank_claim'] is None and not d['extension_field_tensor_rank_claim']
        for key,t in d.items():
            if key.endswith('hashes') and isinstance(t,dict):
                for p,h in t.items():
                    if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
        exact={}
        for p,r in d['rebuilt_objects_and_logs'].items():
            triples+=1
            for f,h in [(p,r['source_sha256']),(r['olean_path'],r['olean_sha256']),(r['log_path'],r['log_sha256'])]:pin(f,h)
            s=source(p);log=(ROOT/r['log_path']).read_text()
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s) and 'error:' not in log and 'sorryAx' not in log
            pairs=[(n,sorted(v.strip() for v in raw.split(',') if v.strip())) for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)]
            pairs += [(n,[]) for n in re.findall(r"'([^']+)' does not depend on any axioms",log)]
            found=dict(pairs);assert len(found)==len(pairs)
            assert set(found)==set(re.findall(r'#print axioms ([\w.]+)',s)) and not set(found)&set(exact)
            assert all(set(v)<=STD or set(v)==old for v in found.values());exact.update(found)
        assert exact==d['exact_public_axiom_gates'] and not set(gates)&set(exact);gates.update(exact)
        todo=list(d['rebuilt_objects_and_logs']);closure=set()
        while todo:
            p=todo.pop()
            if p in closure:continue
            closure.add(p)
            for line in re.findall(r'^import ([^\n]+)$',source(p),re.M):
                for module in line.split():
                    q='lean/'+module.replace('.','/')+'.lean'
                    if (ROOT/q).is_file():todo.append(q)
        assert closure==set(d['formal_source_hashes'])
    assert triples==143 and len(gates)==147 and sum(set(v)==old for v in gates.values())==4
    assert [len(d['formal_source_hashes']) for d in receipts]==[10534,10397,10016,10560]
    assert [len(d['inherited_dependency_olean_hashes']) for d in receipts]==[10395,10396,10015,10558]
    assert [d['fresh_sources_compiled'] for d in receipts]==[135,1,1,2]
    assert receipts[0]['reused_successful_source_objects']==4 and receipts[0]['full_finite_tables_proved']
    assert receipts[0]['all_ordinary395_certificate_proofs_reused_without_rebuild']
    assert receipts[3]['only_universal_mode_row_consequence_gate_explicit']

    mode=(L/'LineModeData.lean').read_text();defs=(L/'LineViablePairDefs.lean').read_text()
    casebits=packed(mode,'modeCaseSideData');kindbits=packed(mode,'modeKindData');codebits=packed(mode,'modeCodesData')
    viablebits=packed(mode,'modeViableIdData');domainbits=packed(mode,'viableDomainIdRowsPacked');basisbits=packed(mode,'lineBasisRowsPacked')
    positions=packed(defs,'viablePositionData');addresses=packed(defs,'viableSideAddressData');dispatch=packed(defs,'pairDispatchData')
    appcase=packed(defs,'applicationCaseData');appa=packed(defs,'applicationModeAData');appc=packed(defs,'applicationModeCData')
    weights=table(mode,'triggerWeight')
    def case(n):return entry(casebits,5,n)%16%15
    def side(n):return entry(casebits,5,n)//16==0
    def code(n,j):return entry(codebits,9,n)>>(3*j)&7
    def addr(k,s,p):return entry(addresses,13,(2*k+(0 if s else 1))*13+p)
    def compatible(k,a,c):
        return all((code(a,j)==code(c,j)==0) if w==0 else
            (code(a,j)!=0 and code(c,j)!=0) if w==6 else
            ((code(a,j)!=0) != (code(c,j)!=0)) for j,w in enumerate(weights[k]))
    expected_sides=[[[n for n in range(5670) if entry(kindbits,2,n)==2 and case(n)==k and side(n)==s]
                     for s in [True,False]] for k in range(15)]
    prep_path=ROOT/'.work/agent3/sem12_line_certificate_cover_preparation/preparation.json'
    prep=json.loads(prep_path.read_text());pin(prep_path.relative_to(ROOT),'e0d509fba2a790f20a4f32451349469bb6124ee12571fa6ac593f1895ceeba96')
    assert expected_sides==prep['case_side_viable_modes']
    viable=0
    for n in range(5670):
        if entry(kindbits,2,n)!=2:continue
        p=entry(positions,4,n);assert p<13 and addr(case(n),side(n),p)==n;viable+=1
    for k,s,p in product(range(15),[True,False],range(13)):
        actual=expected_sides[k][0 if s else 1]
        assert addr(k,s,p)==(actual[p] if p<len(actual) else 5670)
    apps=prep['applications'];assert len(apps)==266
    joins=[]
    for k,a,c in product(range(15),range(13),range(13)):
        na,nc=addr(k,True,a),addr(k,False,c)
        if na>=5670 or nc>=5670 or not compatible(k,na,nc):continue
        i=entry(dispatch,9,(13*k+a)*13+c);assert i<266
        assert (entry(appcase,4,i)%15,entry(appa,13,i)%5670,entry(appc,13,i)%5670)==(k,na,nc)
        app=apps[i];assert (app['index'],app['case'],app['modeA'],app['modeC'],app['positionA'],app['positionC'])==(i,k,na,nc,a,c)
        joins.append(i)
    assert len(joins)==266 and set(joins)==set(range(266))
    representatives=table((L/'Finite14Normalization.lean').read_text(),'representativeProfiles14')
    profiles=table((L/'ActualRemaining15.lean').read_text(),'remainingProfile')
    analytic=json.loads((H/'data.json').read_text());ordered=[]
    for ci,c in enumerate(analytic['cases']):
        for oi,o in enumerate(c['orientations']):
            if o['kind']=='LINEAR':ordered.append(('linear',(ci,oi,-1)))
            for li,leaf in enumerate(o.get('leaves',[])):ordered.append((leaf['leaf']['kind'].lower(),(ci,oi,li)))
    ordered.sort();assert len(ordered)==395
    for app in apps:
        i,k,na,nc=app['index'],app['case'],app['modeA'],app['modeC']
        assert (entry(appcase,4,i),entry(appa,13,i),entry(appc,13,i))==(k,na,nc)
        actual_profiles=[v+1 for v in representatives[profiles[k]]]
        expected=[]
        for n in [na,nc]:
            ids=[entry(domainbits,8,12*(entry(viablebits,8,n)%174)+t)%150 for t in range(12)]
            expected.append([[entry(basisbits,8,7*d+j) for j in range(7)] for d in ids])
        assert app['profiles']==actual_profiles and [app['left'],app['right']]==expected
        oldsource=ROOT/app['old_source'];pin(app['old_source'],app['old_source_sha256']);s=oldsource.read_text()
        assert field(s,'profiles')==actual_profiles and field(s,'left')==expected[0] and field(s,'right')==expected[1]
        kind,key=ordered[app['certificate_index']];assert kind==app['certificate_kind'] and list(key)==app['certificate_key']
        ci,oi,li=key;ns='FirstLinear' if (kind,ci,oi,li)==('linear',5,0,-1) else 'FirstMinor' if (kind,ci,oi,li)==('minor',2,1,0) else ('LinearCase' if kind=='linear' else 'PhysicalMinorCase')+'_'.join('B' if v<0 else str(v) for v in key)
        assert oldsource.name==ns+'.lean'

    # Authenticate every repeated finite proof body against the reviewed
    # bounded schema without executing the exporter.
    name=H.name;ns='Sl3Rank.Sl3.Sem12SevenEightLineModes'
    header=f'import sl3_F_2.{name}.LineViablePairDefs\n\nnamespace {ns}\nopen Matrix Finset Bits\nset_option maxHeartbeats 60000000\nset_option maxRecDepth 200000\n\n'
    for b in range(89):
        size=min(64,5670-64*b);label=f'viable_side_addresses_{b:03d}'
        expected=header+f'theorem {label} : ∀ i : Fin {size}, ViableSideAddressCheck ⟨{64*b}+i.val,by omega⟩ := by decide +kernel\n'
        expected+=f'\nend {ns}\n#print axioms {ns}.{label}\n'
        assert (L/f'LineViableAddresses{b:03d}.lean').read_text()==expected
    for k in range(15):
        label=f'viable_pair_dispatch_{k:02d}'
        expected=header+f'theorem {label} : ∀ a c : Fin 13, ViablePairDispatchCheck {k} a c := by decide +kernel\n'
        expected+=f'\nend {ns}\n#print axioms {ns}.{label}\n'
        assert (L/f'LineViablePairCase{k:02d}.lean').read_text()==expected
    for b in range(34):
        rr=apps[8*b:8*b+8];label=f'verified_line_applications_{b:02d}'
        expected=header+f'theorem {label} (i : Fin {len(rr)}) : VerifiedLineApplication ⟨{8*b}+i.val,by omega⟩ := by\n  fin_cases i\n'
        expected+=''.join(f'  · exact ⟨Sem12SevenEightSlots.LiteralFamily.Collection.certificate{a["certificate_index"]:03d},by decide +kernel⟩\n' for a in rr)
        expected+=f'\nend {ns}\n#print axioms {ns}.{label}\n'
        assert (L/f'LineVerifiedApplications{b:02d}.lean').read_text()==expected
    maintext=(L/'LineViablePairCoverMain.lean').read_text()
    assert re.findall(r'have hh:=viable_side_addresses_(\d+)',maintext)==[f'{b:03d}' for b in range(89)]
    assert re.findall(r'have hh:=verified_line_applications_(\d+)',maintext)==[f'{b:02d}' for b in range(34)]
    assert re.findall(r'exact viable_pair_dispatch_(\d+) a c',maintext)==[f'{k:02d}' for k in range(15)]
    for b in range(89):assert f'change {64*b}+n.val%64=n.val' in maintext
    for b in range(34):assert f'change {8*b}+i.val%8=i.val' in maintext
    actual=(L/'ActualLineCover.lean').read_text()
    assert actual.count('(hcontrols : ∀ n,ModeRowConsequences n) : False')==2
    assert 'actual_original_remaining15_viable_line_modes hr D hD e k hq hout hm hcontrols' in actual
    assert 'original_matching_line_certificate_impossible cert k na nc hmatch D hD e hq hout' in actual
    assert 'actual_all_SEM_point7_8_reaches_remaining15 hr D hD x hx hs hl hw' in actual
    assert '((stabilizerMap (semFrameMap D f) a).reindex rho)' in actual
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    result=dict(status='SEPARATE_ALL139_VIABLE_PAIR_TABLE_FULL266_METADATA_AND_CONDITIONAL_ACTUAL_COVER_LEAN_REVIEW_PASS',
        audit_source_sha256=sha(__file__),subject_receipt_hashes=SUBJECTS,authenticated_unique_file_pins=len(pins),
        exact_repository_source_closures=[10534,10397,10016,10560],inherited_object_counts=[10395,10396,10015,10558],
        accepted_source_object_log_triples=143,retained_pilot_objects=4,fresh_sources_in_primary_receipts=139,
        exact_printed_axiom_gates=147,standard_subset_gates=143,actual_inherited76_gates=4,new_native_premises=0,
        complete_mode_addresses=5670,kind2_modes_addressed=viable,case_side_position_cells=390,
        all15_pair_positions_checked=2535,compatible_original_pair_applications=266,
        all266_exact_original_profiles_and_both12_by7_full_bases_checked=True,
        old395_certificates_reused_without_rebuild=True,all138_repeated_finite_proof_sources_match_reviewed_schema=True,
        generic_same_label_recovery_and_actual_same_original_embedding_reviewed=True,
        only_universal_ModeRowConsequences_remains_explicit=True,whole_point7_8_or_SEM12_claim=False,
        compiler_exporter_producer_solver_or_worker_calls=0,all_frozen_bytes_preserved=True,
        production_global_or_extension_rank_claim=False,seconds=time.monotonic()-tick)
    dest=H/'independent_viable_pair_and_conditional_cover_lean_audit.json';assert not dest.exists()
    dest.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))

if __name__=='__main__':main()
