"""Read-only complete natural-count cover and retained Lean artifact audit."""
from pathlib import Path
from itertools import product
from collections import Counter
import ast,hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
SUBJECT='0f0ab74e8f6de445a26bcb0c7f6653a66e05e4d878fa2fd53009307978ee3102'
PRE='Sl3Rank.Sem12SevenEightArithmetic.'
STD={'Classical.choice','Quot.sound','propext'}
HEAD='\nnamespace Sl3Rank.Sem12SevenEightArithmetic\nopen Sl3Rank.Sem12Upper8Arithmetic\nset_option maxHeartbeats 900000000\nset_option maxRecDepth 200000\n\n'
TAIL='\nend Sl3Rank.Sem12SevenEightArithmetic\n'
def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()
def main():
    tick=time.monotonic();own=sha(__file__);pins={}
    def pin(p,h):
        p=str(p)
        if p in pins:assert pins[p]==h,p
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    pin((L/'count_cover_verification.json').relative_to(ROOT),SUBJECT)
    d=json.loads((L/'count_cover_verification.json').read_text())
    for k,t in d.items():
        if isinstance(t,dict) and k.endswith('hashes'):
            for p,h in t.items():
                if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
    assert d['fresh_sources_compiled']==483 and d['reused_successful_source_objects']==3 and d['kernel_blocks']==483
    assert d['new_native_premises']==0 and d['complete_unbounded_natural_histogram_cover_proved']
    assert d['finite_parameter_sizes']==[21,729,3,3,2] and d['distinct_parameter_tuples']==275562
    assert d['actual14orbit_and_full_factor_extraction_pending'] and not d['actual_point7_8_exclusion_proved'] and not d['production_changed'] and d['solver_calls']==0
    pin((H/'independent_count_inputs_pilot_lean_audit.py').relative_to(ROOT),'5e7feffcb89f65ad048561b17d5def51dfcf3f068024a65a96c514c71f2cf132')
    pin((H/'independent_count_inputs_pilot_lean_audit.json').relative_to(ROOT),'065466210697a736f65110570b7710bc030387fe23da2242eb388460d814f182')
    prior_review=json.loads((H/'independent_count_inputs_pilot_lean_audit.json').read_text())
    assert prior_review['unbounded_special_sum_and_four_pencil_integer_certificates_read_and_checked'] and prior_review['all96_literal_candidates_and_full_fifteen_coordinate_matcher_checked']
    pilot=json.loads((L/'count_cover_pilot_verification.json').read_text())
    assert len(pilot['rebuilt_objects_and_logs'])==3
    for p,o in pilot['rebuilt_objects_and_logs'].items():
        assert d['rebuilt_objects_and_logs'][p]==o and d['formal_source_hashes'][p]==pilot['formal_source_hashes'][p]
    # The producer uses the pinned shared Lean path. Reauthenticate the same
    # retained compiler/manifest against the inherited input receipt as well.
    bounds_receipt=json.loads((L/'count_bounds_verification.json').read_text())
    engine_pins=0
    for k,t in bounds_receipt.items():
        if isinstance(t,dict) and ('compiler' in k or 'manifest' in k):
            for p,h in t.items():
                if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h);engine_pins+=1
    found={};census=Counter()
    assert len(d['rebuilt_objects_and_logs'])==486 and len(d['byte_checked_generated_export_hashes'])==486
    for p,o in d['rebuilt_objects_and_logs'].items():
        assert o.get('returncode',0)==0 and p in d['formal_source_hashes']
        pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256'])
        text=(ROOT/p).read_text();log=(ROOT/o['log_path']).read_text()
        assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b',text) and 'error:' not in log and 'sorryAx' not in log
        gg={n:sorted(a.strip() for a in raw.split(',') if a.strip()) for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
        for n in re.findall(r"'([^']+)' does not depend on any axioms",log):assert n not in gg;gg[n]=[]
        assert set(gg)==set(re.findall(r'#print axioms ([\w.]+)',text))
        for n,a in gg.items():
            assert n not in found and set(a)<=STD and a==d['exact_public_axiom_gates'][n]
            found[n]=a;census[','.join(a)]+=1
        assert d['byte_checked_generated_export_hashes'][p]==d['formal_source_hashes'][p]
    assert found==d['exact_public_axiom_gates'] and len(found)==488
    for s,b in product(range(21),range(23)):
        name=f'SevenEightCountBlock{s}_{b:02d}.lean';th=f'seven_eight_count_block_{s}_{b:02d}'
        expected=f'import sl3_F_2.{H.name}.CountCandidates\n'+HEAD+f'''theorem {th} :
    ∀ j : Fin 32,∀ a b : Fin 3,∀ c : Fin 2,
      SevenEightCounts (smallGeneratedCounts {s} (boundedOddIndex {b} j) a b c) →
        IsCountCandidate (smallGeneratedCounts {s} (boundedOddIndex {b} j) a b c) := by
  decide +kernel
'''+TAIL+f'#print axioms {PRE}{th}\n'
        assert (L/name).read_text()==expected,name
    first='''theorem every_bounded_seven_eight_count_is_candidate
    (s : Fin 21) (o : Fin 729) (a b : Fin 3) (c : Fin 2)
    (h : SevenEightCounts (smallGeneratedCounts s o a b c)) :
    IsCountCandidate (smallGeneratedCounts s o a b c) := by
  have hall (s : Fin 21) (block : Fin 23) (j : Fin 32) (a b : Fin 3) (c : Fin 2) :
      SevenEightCounts (smallGeneratedCounts s (boundedOddIndex block.val j) a b c) →
        IsCountCandidate (smallGeneratedCounts s (boundedOddIndex block.val j) a b c) := by
    fin_cases s <;> fin_cases block
'''
    last='''  let block : Fin 23:=⟨o.val/32,by have ho:=o.isLt;omega⟩
  let j : Fin 32:=⟨o.val%32,Nat.mod_lt _ (by decide)⟩
  have ho : boundedOddIndex block.val j=o := by
    apply Fin.ext
    change (32*(o.val/32)+o.val%32)%729=o.val
    have he : 32*(o.val/32)+o.val%32=o.val := by omega
    rw [he,Nat.mod_eq_of_lt o.isLt]
  have hh:=hall s block j a b c
  rw [ho] at hh
  exact hh h

theorem every_natural_seven_eight_count_is_candidate (n : Fin 15 → ℕ)
    (h : SevenEightCounts n) : IsCountCandidate n := by
  obtain ⟨s,o,a,b,c,hn⟩:=all_natural_seven_eight_counts_have_small_parameters n h
  rw [hn] at h ⊢
  exact every_bounded_seven_eight_count_is_candidate s o a b c h
'''
    expected='\n'.join(f'import sl3_F_2.{H.name}.SevenEightCountBlock{s}_{b:02d}' for s,b in product(range(21),range(23)))+'\n'+HEAD+first
    expected+=''.join(f'    · exact seven_eight_count_block_{s}_{b:02d} j a b c\n' for s,b in product(range(21),range(23)))+last+TAIL
    expected+=''.join('#print axioms '+PRE+n+'\n' for n in ['every_bounded_seven_eight_count_is_candidate','every_natural_seven_eight_count_is_candidate'])
    assert (L/'CountCoverMain.lean').read_text()==expected
    bounds=(L/'CountBounds.lean').read_text();candidate=(L/'CountCandidates.lean').read_text()
    raw=bounds.split('def SevenEightCounts',1)[1].split(':=',1)[1].split('\nprivate theorem',1)[0].strip()
    clauses=[]
    def side(s):
        ids=re.findall(r'n\s+(\d+)',s)
        return tuple(map(int,ids)) if ids else int(s.strip())
    for c in raw.split('∧'):
        c=c.strip().removeprefix('(').removesuffix(')');m=re.fullmatch(r'(.*?)\s*(≤|≠|=)\s*(.*?)',c);assert m,c
        clauses.append((side(m[1]),m[2],side(m[3])))
    assert len(clauses)==56 and clauses[0]==(tuple(range(15)),'=',12)
    def val(c,n):return sum(n[i] for i in c) if isinstance(c,tuple) else c
    def ok(n):
        for a,op,b in clauses:
            x,y=val(a,n),val(b,n)
            if (op=='=' and x!=y) or (op=='≤' and x>y) or (op=='≠' and x==y):return False
        return True
    specials=sorted([p for p in product(range(3),repeat=5) if sum(p)<=2],key=lambda p:(sum(p),p))
    listed=ast.literal_eval(re.search(r'def specialDigit.*?:=\s*\((.*?) s\) j',bounds,re.S)[1].replace('!',''))
    assert list(map(tuple,listed))==specials and len(specials)==21
    rows=ast.literal_eval(re.search(r'def candidateCounts.*?:=\s*\((.*?) k\)',candidate,re.S)[1].replace('!',''))
    candidates=set(map(tuple,rows));assert rows==json.loads((H/'data.json').read_text())['all96_candidates'] and len(candidates)==96
    si=[2,6,8,9,14];oi=[3,4,5,11,12,13];passing=set();total=0;own_census=Counter()
    # Enumerate each distinct tuple once; the block-cover calculation below
    # independently includes the published final-block modular repetitions.
    for s,o,a,b,c in product(range(21),range(729),range(3),range(3),range(2)):
        n=[0]*15
        for i,x in zip(si,specials[s]):n[i]=x
        for j,i in enumerate(oi):n[i]=o//(3**j)%3
        n[0],n[1],n[7]=a,b,c;n[10]=max(0,12-sum(n));n=tuple(n);total+=1
        if ok(n):
            assert n in candidates and n not in passing;passing.add(n)
            own_census[sum(n[i] for i in range(15) if (i+1)&4)]+=1
    assert total==275562 and passing==candidates
    multiplicity=Counter((32*b+j)%729 for b,j in product(range(23),range(32)))
    assert set(multiplicity)==set(range(729)) and Counter(multiplicity.values())=={1:722,2:7}
    for o in range(729):assert o//32<23 and (32*(o//32)+o%32)%729==o
    assert 21*23*32*3*3*2==278208 and (278208-total)==2646
    core=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point_upper8_18/CountArithmeticCore.lean').read_text()
    assert '⟨(32*block+j.val)%729,Nat.mod_lt _ (by decide)⟩' in core
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    assert sha(__file__)==own
    out=dict(status='INDEPENDENT_ALL483_UNBOUNDED_NATURAL_SEVEN_EIGHT_COUNT_COVER_LEAN_REVIEW_PASS',audit_source_sha256=own,subject_receipt_sha256=SUBJECT,authenticated_unique_file_pins=len(pins),accepted_source_object_log_triples=486,new_sources=483,reused_unchanged_pilot_sources=3,exact_standard_or_subset_axiom_gates=488,exact_axiom_set_census=dict(census),new_native_premises=0,current_inherited_compiler_and_manifest_pins=engine_pins,all483_block_and_Main_generated_bytes_independently_reconstructed=True,earlier_unbounded_reconstruction_caps_matcher_and_pilot_review_authenticated=True,all56_exact_count_predicate_clauses_parsed=True,all21_special_patterns_and729_odd_codes_reconstructed=True,distinct_complete_parameter_tuples=total,expanded_block_parameter_visits=278208,final_block_wrap_duplicate_visits=2646,all483_kernel_implications_independently_checked=True,all_and_only96_candidate_histograms_survive=True,literal_candidate_own_weight_census=dict(own_census),final_unbounded_Nat_theorem_has_no_cap_or_candidate_membership_premise=True,actual14orbit_entry_and_full_domain_extraction_separate=True,actual_point7_8_or_SEM12_exclusion_proved=False,production_changed=False,global_rank_claim=None,extension_field_tensor_rank_claim=False,exporter_producer_compiler_solver_calls=0,all_frozen_subject_bytes_preserved=True,seconds=time.monotonic()-tick)
    (H/'independent_all483_count_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
