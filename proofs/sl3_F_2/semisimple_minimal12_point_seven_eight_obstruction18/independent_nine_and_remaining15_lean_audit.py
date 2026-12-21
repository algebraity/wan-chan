"""Read-only same-original nine-linear and actual remaining15 integration.
No compiler, exporter, producer, solver or existing worker is invoked.
"""
from pathlib import Path
from itertools import product
import ast,hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
SUBJECTS={
    'embedding_restriction_verification.json':'1af569d459ddeaff61fcf202679d5bcdb34caaffc8bf2f7beb96e43b055d5925',
    'base_nine_linear_verification.json':'f1342556abe3b9bf35d8f8fb57a996b3bede4182ed4b2555706867faa82223c5',
    'actual_remaining15_verification.json':'0fd1e40d43cb9c6cb2097d476deb036bfe42d9f8405753eae6448a27f56d1e98',
}
STD={'Classical.choice','Quot.sound','propext'}
PRE='Sl3Rank.Sl3.Sem12SevenEightBaseDomains.'
def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()
def array(t,n):
    s=re.search(r'^def '+n+r'[^\n]*:= (.+)$',t,re.M)[1]
    return ast.literal_eval(re.sub(r'⟨(\d+),by decide⟩',r'\1',s).replace('!',''))
def span(bs):
    s={0}
    for b in bs:s|={v^b for v in tuple(s)}
    return s
def dot(a,b):return (a&b).bit_count()%2
def mat(v):
    b=[v>>i&1 for i in range(8)]
    return (b[6],b[0],b[1],b[2],b[6]^b[7],b[3],b[4],b[5],b[7])
def mm(a,b):return tuple(sum(a[3*i+k]*b[3*k+j] for k in range(3))%2 for i in range(3) for j in range(3))
def tau(a,b,c):
    ab,ba=mm(mat(a),mat(b)),mm(mat(b),mat(a));v=mm(tuple(x^y for x,y in zip(ab,ba)),mat(c))
    return v[0]^v[4]^v[8]

def main():
    start=time.monotonic();pins={};subjects={};gates={}
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    def parse(log):
        found={n:sorted(x.strip() for x in a.split(',') if x.strip()) for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
        for n in re.findall(r"'([^']+)' does not depend on any axioms",log):assert n not in found;found[n]=[]
        assert 'error:' not in log and 'sorryAx' not in log
        return found
    def triple(source,item):
        pin(source,item.get('source_sha256',sha(ROOT/source)))
        pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256'])
        text=(ROOT/source).read_text();log=(ROOT/item['log_path']).read_text()
        assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',text)
        found=parse(log);assert set(found)==set(re.findall(r'#print axioms ([\w.]+)',text))
        return found
    for name,digest in SUBJECTS.items():
        p=L/name;pin(p.relative_to(ROOT),digest);d=json.loads(p.read_text());subjects[name]=d
        assert d['new_native_premises']==0 and d['fresh_sources_compiled']==1
        for k,table in d.items():
            if k.endswith('hashes') and isinstance(table,dict):
                for p,h in table.items():
                    if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
        assert len(d['rebuilt_objects_and_logs'])==1
        for source,item in d['rebuilt_objects_and_logs'].items():
            found=triple(source,item);assert found==d['exact_public_axiom_gates']
            assert not set(found)&set(gates);gates.update(found)
            todo=[ROOT/source];seen=set()
            while todo:
                p=todo.pop();key=str(p.relative_to(ROOT))
                if key in seen:continue
                seen.add(key)
                for n in re.findall(r'^import ([\w.]+)$',p.read_text(),re.M):
                    q=ROOT/'lean'/Path(*n.split('.')).with_suffix('.lean')
                    if q.is_file():todo.append(q)
            assert seen==set(d['formal_source_hashes'])
        assert not d['production_changed'] and d['solver_calls']==0 and d['global_rank_claim'] is None
        assert not d['extension_field_tensor_rank_claim']
    emb,nine,rem=(subjects[n] for n in SUBJECTS)
    assert [len(d['formal_source_hashes']) for d in [emb,nine,rem]]==[22,9984,9985]
    assert [len(d['inherited_dependency_olean_hashes']) for d in [emb,nine,rem]]==[21,9983,9984]
    assert len(gates)==14
    old76=set(nine['qualified_axioms']);assert len(old76)==76 and set(rem['qualified_axioms'])==old76
    actual={PRE+'actual_original_profile14_only_FLAG_line_cases',PRE+'actual_original_profile14_reaches_remaining15',PRE+'actual_all_SEM_point7_8_reaches_remaining15'}
    for n,a in gates.items():assert set(a)==old76 if n in actual else set(a)<=STD
    assert emb['one_equivalence_to_exact_embedding_image'] and emb['all256_full_coefficients_derived']
    embedding=(L/'EmbeddingRestriction.lean').read_text()
    for s in ['(e : Fin 12 ↪ Fin r)','let J : Finset (Fin r):=univ.image e','Equiv.ofBijective f hf','(E t).val=e t','original_selected_full_restriction_equations D hD W J E hOutside h i k']:assert s in embedding
    data=json.loads((H/'data.json').read_text())
    table=(L/'BaseDomainData.lean').read_text();bases=array(table,'basisRows');contexts=array(table,'contextTable');offset=array(table,'contextOffset')
    profiles=array((L/'Finite14Normalization.lean').read_text(),'representativeProfiles14')
    source=(L/'BaseNineLinear.lean').read_text();rp=array(source,'baseLinearProfile');rc=array(source,'baseLinearOrientation');codes=array(source,'baseLinearCode')
    target_names=re.search(r'^def baseLinearTarget[^\n]*:= !\[(.+)\]$',source,re.M)[1].split(',')
    target_names=[s.removesuffix('.checkedTarget') for s in target_names]
    assert len(rp)==len(rc)==len(target_names)==9 and len(codes)==276 and all(0<=n<=9 for n in codes)
    linear=[(i,ch) for i,c in enumerate(data['cases']) for ch,o in enumerate(c['orientations']) if o['kind']=='LINEAR']
    assert list(zip(rp,rc))==linear==[(5,0),(11,6),(11,9),(11,22),(11,25),(13,5),(13,10),(13,21),(13,26)]
    family=json.loads((L/'literal_family_verification.json').read_text())
    first=json.loads((L/'first_linear_verification.json').read_text())
    expected_target=sum(tau(1<<i,w,1<<k)<<(64*h+8*i+k) for h,w in enumerate([1,4,64,128]) for i,k in product(range(8),repeat=2))
    checked_rows=0;leaf_gates=0;matches=0
    for n,(i,ch,name) in enumerate(zip(rp,rc,target_names)):
        p=L/(name+'.lean');s=p.read_text();key=str(p.relative_to(ROOT))
        item=(first if name=='FirstLinear' else family)['rebuilt_objects_and_logs'][key]
        fg=triple(key,item);assert all(set(a)<=STD for a in fg.values());leaf_gates+=len(fg)
        q=ast.literal_eval(re.search(r'^  profiles := (.+)$',s,re.M)[1].replace('!',''))
        a=ast.literal_eval(re.search(r'^  left := (.+)$',s,re.M)[1].replace('!',''))
        c=ast.literal_eval(re.search(r'^  right := (.+)$',s,re.M)[1].replace('!',''))
        target=int(re.search(r'^  target := (\d+)$',s,re.M)[1])
        refs=ast.literal_eval(re.search(r'^  references := (.+)$',s,re.M)[1])
        assert q==[v+1 for v in profiles[i]]==data['cases'][i]['first']
        assert a==[bases[k] for k in contexts[offset[i]+ch][0]]
        assert c==[bases[k] for k in contexts[offset[i]+ch][1]]
        assert len(a)==len(c)==12 and all(len(x)==7 for x in a+c)
        matches+=12+2*12*7
        assert target==expected_target
        rowxor=rhsxor=0
        for r in refs:
            assert 0<=r<256
            h,ik=divmod(r,64);aa,cc=divmod(ik,8)
            row=sum(1<<(49*t+7*j+k) for t,j,k in product(range(12),range(7),range(7)) if q[t]>>h&1 and a[t][j]>>aa&1 and c[t][k]>>cc&1)
            rowxor^=row;rhsxor^=target>>r&1;checked_rows+=1
        assert rowxor==0 and rhsxor==1
        assert codes[offset[i]+ch]==n
    assert leaf_gates==36
    assert len(set(offset))==14 and all(codes[k]==9 for k in range(276) if k not in {offset[i]+ch for i,ch in linear})
    zero=array((L/'BaseZeroExclusions.lean').read_text(),'baseZeroCode')
    live=array((L/'BaseLiveCapacity.lean').read_text(),'baseLiveCode')
    survivors=[];current=0
    for i,c in enumerate(data['cases']):
        assert offset[i]==current
        for ch,o in enumerate(c['orientations']):
            if zero[current]==24 and live[current]==11 and codes[current]==9:survivors.append((i,ch))
            current+=1
    remain_source=(L/'ActualRemaining15.lean').read_text();pr=array(remain_source,'remainingProfile');ch=array(remain_source,'remainingNearValue')
    assert current==276 and survivors==list(zip(pr,ch)) and len(survivors)==len(set(survivors))==15
    records=[data['cases'][i]['orientations'][c] for i,c in survivors]
    assert all(o['kind']=='LINES' for o in records)
    empty=[j for j,o in enumerate(records) if not o['flags']]
    assert len(empty)==1
    for s in ['original_any_SEM_point7_8_profile14_normalization hr D hD x hx hs hl hw','actual_original_profile14_reaches_remaining15 hr E hE e i hprof hout','((stabilizerMap (semFrameMap D f) a).reindex rho)','(∀ j,j∉Set.range e → rho j=j)','fullBaseSpan (remainingProfile k) (remainingNearChoice k) true t','fullBaseSpan (remainingProfile k) (remainingNearChoice k) false t']:
        assert s in remain_source,s
    for s in ['original_embedding_full_restriction_equations D hD e FirstLinear.canonicalW','base_linear_literal_radical_rows','actual_original_profile14_base_capacity_survivor hr D hD e i hq hout']:
        assert s in source,s
    assert nine['nine_direct_base_linear_cases_excluded']==9 and rem['exact_remaining_base_contexts']==15
    assert rem['all28_actual_SEM_centers'] and rem['no_external_count_profile_orientation_domain_membership_premise']
    assert rem['remaining14_FLAG_triggered_and_one_empty_trigger_cover'] and not rem['whole_point7_8_proved']
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    out=dict(status='INDEPENDENT_ORIGINAL_EMBEDDING_NINE_ACTUAL_LINEAR_EXCLUSIONS_AND_EXACT_REMAINING15_LEAN_PASS',
        audit_source_sha256=sha(__file__),subject_receipt_hashes=SUBJECTS,authenticated_unique_file_pins=len(pins),
        source_closures=[22,9984,9985],inherited_object_counts=[21,9983,9984],accepted_new_source_object_log_triples=3,
        reused_ordinary_literal_source_object_log_triples=9,new_printed_gates=14,reused_literal_printed_gates=leaf_gates,
        actual_final_old_axiom_count=76,new_native_premises=0,all_nine_actual_profile_and_full7_basis_entries=matches,
        independently_rebuilt_original588_source_XOR_rows=checked_rows,all_nine_positive_zero_row_one_rhs_contradictions=True,
        literal_target256_actual_coefficients_per_case=256,all276_original_shared_near_choices_checked=True,
        excluded_base_choice_count=261,remaining_exact_upper_cover_keys=survivors,
        remaining_actual_FLAG_triggered_records=14,remaining_empty_FLAG_trigger_records=1,
        same_original_embedding_full_factors_outside_and_whole_slot_normalization_retained=True,
        no_external_count_profile_orientation_full_domain_or_positive_premise=True,
        actual_full_line_domain_capacity_386matching_and_whole7_8_pending=True,
        compiler_exporter_producer_solver_calls=0,all_frozen_subject_bytes_preserved=True,
        production_admitted=False,whole_SEM12_or_global_claim=False,seconds=time.monotonic()-start)
    dest=H/'independent_nine_and_remaining15_lean_audit.json';assert not dest.exists()
    dest.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
