"""Read-only complete original full base-domain semantics and artifacts.
No exporter, producer, compiler, solver or worker is invoked. Literal
tables are independently checked as full eight-coordinate identities and
original zero origins; the global near choice is never split by slot.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import ast,hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
SUBJECT='bfebae29f7c517926dfd568499a04f85dcb6aa868f099167bf4e751b12fa8df6'
STD={'Classical.choice','Quot.sound','propext'}
OLD5=STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
PRE='Sl3Rank.Sl3.Sem12SevenEightBaseDomains.'
def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()
def array(text,name,trailing=''):
    s=re.search(r'^def '+name+r'[^\n]*:= (.+)$',text,re.M)[1]
    if trailing:assert s.endswith(trailing);s=s[:-len(trailing)]
    return ast.literal_eval(re.sub(r'⟨(\d+),by decide⟩',r'\1',s).replace('!',''))
def dot(a,b):return (a&b).bit_count()%2
def span(bs):
    out={0}
    for b in bs:out|={w^b for w in tuple(out)}
    return out
def mat(v):
    b=[v>>i&1 for i in range(8)]
    return (b[6],b[0],b[1],b[2],b[6]^b[7],b[3],b[4],b[5],b[7])
def mm(a,b):return tuple(sum(a[3*i+k]*b[3*k+j] for k in range(3))%2 for i in range(3) for j in range(3))
def tau(a,b,c):
    ab,ba=mm(mat(a),mat(b)),mm(mat(b),mat(a));v=mm(tuple(x^y for x,y in zip(ab,ba)),mat(c))
    return v[0]^v[4]^v[8]
def main():
    start=time.monotonic();pins={};gates={};triples=0
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    receipt=L/'actual_base_domains_verification.json';pin(receipt.relative_to(ROOT),SUBJECT);d=json.loads(receipt.read_text())
    assert d['new_native_premises']==0 and d['fresh_sources_compiled']==0 and d['reused_successful_source_objects']==40
    for k,table in d.items():
        if k.endswith('hashes') and isinstance(table,dict):
            for p,h in table.items():
                if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
    assert len(d['rebuilt_objects_and_logs'])==len(d['byte_checked_generated_export_hashes'])==40
    for p,o in d['rebuilt_objects_and_logs'].items():
        pin(p,o['source_sha256']);pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);triples+=1
        text=(ROOT/p).read_text();log=(ROOT/o['log_path']).read_text()
        assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',text) and 'error:' not in log and 'sorryAx' not in log
        found={n:sorted(v.strip() for v in a.split(',') if v.strip()) for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
        for n in re.findall(r"'([^']+)' does not depend on any axioms",log):assert n not in found;found[n]=[]
        assert set(found)==set(re.findall(r'#print axioms ([\w.]+)',text)) and not(set(gates)&set(found));gates.update(found)
        for n,a in found.items():assert set(a)==OLD5 if n==PRE+'actual_original_profile14_full_base_domains' else set(a)<=STD
    assert gates==d['exact_public_axiom_gates'] and len(gates)==315
    todo=[L/'ActualBaseDomains.lean'];seen=set()
    while todo:
        p=todo.pop();key=str(p.relative_to(ROOT))
        if key in seen:continue
        seen.add(key)
        for n in re.findall(r'^import ([\w.]+)$',p.read_text(),re.M):
            q=ROOT/'lean'/Path(*n.split('.')).with_suffix('.lean')
            if q.is_file():todo.append(q)
    assert seen==set(d['formal_source_hashes']) and len(seen)==9473 and len(d['inherited_dependency_olean_hashes'])==9433
    data=(L/'BaseDomainData.lean').read_text();B=array(data,'basisRows');LL=array(data,'leftRows');RR=array(data,'rightRows');C=array(data,'constraintsRows');ctx=array(data,'contextTable');offset=array(data,'contextOffset');rad=array(data,'actualRadicalBasis')
    assert len(B)==len(LL)==len(RR)==len(C)==150 and len(ctx)==276 and len(offset)==14 and len(rad)==15
    assert all(len(b)==len(l)==7 and len(r)==len(c)==8 for b,l,r,c in zip(B,LL,RR,C))
    assert all(0<=x<256 for arr in [B,LL,RR,C,rad] for row in arr for x in row)
    masks=[];cells=0
    for b,l,r,c in zip(B,LL,RR,C):
        for i,j in product(range(8),repeat=2):
            lhs=sum((b[k]>>i&1)*(l[k]>>j&1) for k in range(7))^sum((r[i]>>k&1)*(c[k]>>j&1) for k in range(8))
            assert lhs%2==int(i==j);cells+=1
        null={v for v in range(256) if all(not dot(v,w) for w in c)};assert null==span(b)
        masks.append(sum(1<<v for v in null))
    assert cells==9600
    finite=(L/'Finite14Normalization.lean').read_text();profiles=array(finite,'representativeProfiles14');near=array((L/'NearOrientations.lean').read_text(),'nearPoints14',' i');floors=array((L/'SelectedBaseDomains.lean').read_text(),'pointFloor',' u')
    assert len(profiles)==len(near)==14 and len(floors)==15
    U=[1<<i for i in range(8)];W=[1,4,64,128]
    points=[sum(w for i,w in enumerate(W) if u>>i&1) for u in range(1,16)]
    for u,p in enumerate(points):
        assert len(rad[u])==4 and all(not tau(p,w,a) for w in rad[u] for a in U)
        actual={w for w in range(256) if all(not tau(p,w,a) for a in U)};assert span(rad[u])==actual and len(actual)==1<<(8-floors[u])
    analytic=json.loads((H/'data.json').read_text());assert len(analytic['cases'])==14
    origins=Counter();contexts=0;rowuses=0;orientation_ids=[]
    core=(L/'BaseOriginCore.lean').read_text();candidate={}
    block=core.split('def radicalCandidates',1)[1].split('theorem radical_candidates_valid',1)[0]
    for code,ps in re.findall(r'^  \| (\d+) => (\[[^\n]*\])$',block,re.M):candidate[int(code)]=ast.literal_eval(ps)
    assert len(candidate)==13
    for code,ps in candidate.items():assert all(rad[u][k]==code for u,k in ps)
    current=0
    for i,(profile,ns,case) in enumerate(zip(profiles,near,analytic['cases'])):
        weights=[sum(dot(q+1,u) for q in profile) for u in range(1,16)]
        assert case['first']==[q+1 for q in profile] and all(w>=f for w,f in zip(weights,floors))
        assert ns==[u for u,w in enumerate(weights) if w==floors[u]+1]
        assert offset[i]==current and len(case['orientations'])==1<<len(ns)
        for ch in range(1<<len(ns)):
            orientation_ids.append((i,ch));table=ctx[current];assert len(table)==2 and all(len(s)==12 for s in table)
            assert case['orientations'][ch]['near_choice']==ch
            for side in range(2):
                for t,q0 in enumerate(profile):
                    domain=table[side][t];assert 0<=domain<150
                    assert masks[domain]==case['orientations'][ch]['base_domains'][side][t]
                    allowed={0,64}
                    for u in range(15):
                        active=dot(q0+1,u+1)
                        sided=u in ns and ((ch>>ns.index(u)&1)==(1 if side==0 else 0))
                        if active and (weights[u]<=floors[u] or sided):allowed.update(rad[u])
                    for code in C[domain]:
                        assert code in allowed;rowuses+=1
                        if code in [0,64]:origins['zero' if not code else 'center']+=1
                        else:
                            valid=[(u,k) for u,k in candidate.get(code,[]) if dot(q0+1,u+1) and (weights[u]<=floors[u] or u in ns and (ch>>ns.index(u)&1)==(1 if side==0 else 0))]
                            assert valid;origins['tight_or_shared_global_near']+=1
                    contexts+=1
            current+=1
    assert current==276 and contexts==6624 and rowuses==52992
    assert 'contextTable ⟨(contextOffset i+ch.val)%276,by omega⟩ (if side then 0 else 1) t' in data
    all_choices=[]
    for b in range(35):
        s=(L/f'BaseOriginChunk{b:02d}.lean').read_text()
        defs=re.findall(r'theorem context_zero_origins_choice(\d+) : ∀ \(side : Bool\) \(t : Fin 12\) \(j : Fin 8\),\s*zeroOriginCheck (\d+) ⟨(\d+),by decide⟩ side t\s*\(constraintsRows \(contextId (\d+) ⟨(\d+),by decide⟩ side t\) j\)=true := by\s*decide \+kernel',s)
        assert len(defs)==min(8,276-8*b)
        for idx,i,ch,i2,ch2 in defs:
            ix=int(idx);assert ix==len(all_choices) and (int(i),int(ch))==orientation_ids[ix] and i==i2 and ch==ch2;all_choices.append(ix)
    glue=(L/'BaseDomainOrigins.lean').read_text();uses=[int(v) for v in re.findall(r'    · exact context_zero_origins_choice(\d+) side t j',glue)]
    assert uses==all_choices==list(range(276))
    actual=(L/'ActualBaseDomains.lean').read_text()
    for s in ['all6624_context_zero_origins i ch side t j','mem_radical.2 (actual_radical_basis_valid u k)','hbase.tight u htight t hactive','hnear a t','mem_column_span_of_zero_evaluations','(all150_full_domain_factorizations d) v hv','original_selected_base_conditions D hD e','original_profile14_near_orientation D hD e i hq hout','∃ ch : Fin (2^(nearPoints14 i).length),∀ t,','fullBaseSpan i ch true t ∧ D.c (e t)∈fullBaseSpan i ch false t']:assert s in actual,s
    for k in ['arbitrary_original_decomposition_length','same_original_selected_embedding_profiles_and_full_factors_retained','entire_outside_annihilation_retained','actual_full_base_domain_membership_proved','all6624_contexts_and150_full_domain_factorizations_covered','capacity_rejections_and_FLAG_line_domains_and_whole7_8_pending']:assert d[k] is True
    assert not d['production_changed'] and d['solver_calls']==0 and d['global_rank_claim'] is None and not d['extension_field_tensor_rank_claim']
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    out=dict(status='INDEPENDENT_COMPLETE_SAME_ORIGINAL_ALL276_FULL_BASE_DOMAINS_LEAN_PASS',audit_source_sha256=sha(__file__),subject_receipt_sha256=SUBJECT,authenticated_unique_file_pins=len(pins),accepted_unchanged_source_object_log_triples=triples,source_closure=9473,inherited_objects=9433,exact_printed_gates=315,actual_final_exact_old_axioms=5,new_native_premises=0,all150_full_coordinate_factorizations_and9600_identity_cells=True,all150_full_binary_nullspaces_equal_literal_basis_spans=True,distinct_full_base_domains=len(set(masks)),all15_actual_radical_spans_checked=True,complete_shared_global_near_orientations=276,complete_both_side_original_slot_contexts=6624,original_zero_constraint_row_uses=rowuses,positive_zero_origin_census=dict(origins),all35_eight_orientation_chunks_and_glue_coverage_checked=True,bit_one_A_bit_zero_C_preserved=True,all_full_original_factors_embedding_and_outside_annihilation_retained=True,extra_actual_positivity_or_count_or_normalization_premise=False,capacity_FLAG_actual395_matching_and_whole7_8_pending=True,whole_SEM12_or_global_claim=False,production_admitted=False,compiler_exporter_producer_solver_calls=0,all_frozen_subject_bytes_preserved=True,seconds=time.monotonic()-start)
    dest=H/'independent_actual_base_domains_lean_audit.json';assert not dest.exists();dest.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
