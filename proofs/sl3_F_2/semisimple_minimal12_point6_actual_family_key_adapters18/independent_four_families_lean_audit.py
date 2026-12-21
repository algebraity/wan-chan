"""Read-only exact original-key four-family and two-remaining Lean review."""
from pathlib import Path
from collections import Counter
import ast, hashlib, json, re, time

H=Path(__file__).resolve().parent;ROOT=H.parents[2]
NAME='semisimple_minimal12_point6_actual_family_key_adapters18'
L=ROOT/'lean/sl3_F_2'/NAME
PRIMARY='ea1979049334a3361474ab01fa70a184d7b24ce903c4404727f328617f02bb68'
TWO='b911e39fdea83cc966173e7463faecd2f1203db6e643a1e2dfe44c66cfdc2daa'
STD={'Classical.choice','Quot.sound','propext'}
ACTUAL=STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def literal(s,name):
    rows=[x for x in s.splitlines()if x.startswith('def '+name+' ')]
    assert len(rows)==1,name
    return ast.literal_eval(rows[0].split(':=',1)[1].strip().replace('![','['))
def tuples(s):return [tuple(map(int,x))for x in re.findall(r'⟨\((\d+),(\d+),(\d+)\),',s)]
def gates(log):
    out={n:sorted(x.strip()for x in a.split(',')if x.strip())for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
    for n in re.findall(r"'([^']+)' does not depend on any axioms",log):out[n]=[]
    return out
def main():
    start=time.monotonic();pins={}
    def pin(p,h):
        if p in pins:assert pins[p]==h,p
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    docs=[]
    for n,h in [('verification.json',PRIMARY),('two_remaining_verification.json',TWO)]:
        pin(str((L/n).relative_to(ROOT)),h);d=json.loads((L/n).read_text());docs.append(d)
        assert d['status'].endswith('LEAN_PASS')and d['new_native_premises']==0
        assert d['solver_calls']==0 and not d['production_changed']
        for field,table in d.items():
            if isinstance(table,dict)and(field.endswith('hashes')or field.endswith('_pins')):
                for p,digest in table.items():
                    if isinstance(digest,str)and re.fullmatch('[a-f0-9]{64}',digest):pin(p,digest)
    d,two=docs
    assert d['exact_families_instantiated']==[0,1,2,3]and d['exact_family_sizes']==[896,1018,924,3426]
    assert d['no_completed_obstruction_leaf_rebuilt']and not d['actual_whole_SEM12_point6_exclusion_proved']
    assert two['completed_exact_actual_families']==[0,1,2,3,6]
    assert two['remaining_explicit_family_premises']==[4,5]
    assert not two['unconditional_point6_exclusion_proved']and not two['whole_SEM12_proved']
    # Accepted completed objects are taken only from authenticated successful
    # recovery inventories, never from failure logs or unaccepted drafts.
    objects={};manifests=[]
    for p in list(pins):
        if p.startswith('results/sl3_F_2/'+NAME+'/PARTIAL_')and p.endswith('.json'):
            partial=json.loads((ROOT/p).read_text());manifests.append(p)
            for source,item in partial['completed_objects_and_logs'].items():
                assert source.startswith('lean/sl3_F_2/'+NAME+'/')
                pin(source,item['source_sha256'])
                if source in objects:assert objects[source]==item
                objects[source]=item
    assert len(manifests)==7
    for doc in docs:
        for source,item in doc['rebuilt_objects_and_logs'].items():
            assert source not in objects;objects[source]=item
    parsed_gates={};census=Counter();historical_axiom_free_omissions={}
    for source,item in objects.items():
        pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256'])
        if 'returncode'in item:assert item['returncode']==0
        text=(ROOT/source).read_text();log=(ROOT/item['log_path']).read_text()
        assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b',text)
        assert 'error:'not in log and 'sorryAx'not in log
        found=gates(log);expected=item.get('exact_public_axiom_gates')
        if expected is None:
            expected=two['exact_public_axiom_gates']
            assert source.endswith('/TwoFamiliesRemaining.lean')
        expected={n:sorted(aa)for n,aa in expected.items()}
        assert expected and set(expected)<=set(found)
        assert all(found[n]==aa for n,aa in expected.items()),source
        extra={n:found[n]for n in set(found)-set(expected)}
        assert all(not aa for aa in extra.values()),(source,extra)
        historical_axiom_free_omissions.update(extra)
        assert set(re.findall(r'#print axioms ([\w.]+)',text))==set(found),source
        for n,aa in found.items():
            assert n not in parsed_gates;parsed_gates[n]=aa
            actual=any(n.endswith(x)for x in ['actualFamily0Key_obstruction','actual_family0_original_raw_obstructions','four_completed_actual_families','all_named_families_of_remaining_two'])
            if n.endswith('actual_sem_live12_point6_impossible_of_two_remaining_families'):
                assert set(aa)==set(two['qualified_axioms'])and len(aa)==76
            elif actual:assert set(aa)==ACTUAL,(n,aa)
            else:assert set(aa)<=STD,(n,aa)
            census[tuple(aa)]+=1
    assert historical_axiom_free_omissions=={
        'Sl3Rank.Sl3.Sem12FamilyCover.symbolic_plain_codes_bounded':[],
        'Sl3Rank.Sl3.Sem12FamilyCover.symbolic_codes_plain_chunks':[]}
    original=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_family_cover18/Data.lean').read_text()
    packed=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_family_cover_packed18/PackedData.lean').read_text()
    sizes=literal(original,'familySize');families=literal(original,'familyKeyCodes');pk=literal(packed,'familyPackedKeys')
    assert sizes==[896,1018,924,3426,2240,384,76]
    raw0=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/CommonPointRawData.lean').read_text()
    keys0=literal(raw0,'commonPointRawKey')
    keys1=tuples((ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_linear_compatible_targets18/Main.lean').read_text())
    keys2=tuples((ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_single_minor_targets18/Actual.lean').read_text())
    keys3=[];chunk_checks=0
    plain=(L/'SymbolicPlainCodeChunks.lean').read_text()
    for b in range(54):
        name=f'{b:02d}';metadata=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_multiple_minor_actual_targets18'/f'CollectionChunk{name}.lean'
        actual=tuples(metadata.read_text());symbolic=(L/f'SymbolicKeysChunk{name}.lean').read_text()
        literal_keys=literal(symbolic,'symbolicMultipleKeysChunk'+name)
        assert actual==literal_keys and len(actual)==(64 if b<53 else 34)
        assert f'multiple_minor_chunk{name}.map (fun s => s.key)=symbolicMultipleKeysChunk{name} := by rfl'in symbolic
        cc=(L/f'SymbolicCodeChunk{name}.lean').read_text();codes=literal(cc,'symbolicMultipleCodesChunk'+name)
        assert codes==[729*i+27*a+c for i,a,c in actual]
        assert codes==literal(plain,'symbolicPlainCodesChunk'+name)
        congr=(L/f'SymbolicCodeCongruence{name}.lean').read_text()
        assert f'symbolicMultipleCodesChunk{name}=symbolicPlainCodesChunk{name} := by rfl'in congr
        assert 'symbolic_code_chunk'+name in cc and ' := by rfl'in cc
        keys3.extend(actual);chunk_checks+=1
    all_keys=[keys0,keys1,keys2,keys3];ordered_hashes=[];block_entries=0;wrapped=0
    for f,keys in enumerate(all_keys):
        keys=[tuple(x)for x in keys]
        assert len(keys)==len(set(keys))==sizes[f]
        codes=[729*i+27*a+c for i,a,c in keys]
        assert all(0<=i<40 and 0<=a<27 and 0<=c<27 for i,a,c in keys)
        assert codes==families[f]
        residual=pk[f]
        for c in codes:assert residual&32767==c;residual>>=15
        assert residual==0
        ordered_hashes.append(hashlib.sha256(json.dumps(keys,separators=(',',':')).encode()).hexdigest())
        types=(L/f'Family{f}Types.lean').read_text()
        assert 'intro r hr D hD e hc'in types and 'ActualRawKeyObstruction (actualFamily'in types
        calls=['all896_actual_original_raw_common_point_cases_impossible m hr D hD e hc','all1018_compatible_linear_actual_raw_impossible m D e hc','all924_single_minor_actual_original_raw_impossible m D e hc','all3426_multiple_minor_actual_original_raw_impossible m D e hc']
        assert 'exact '+calls[f]in types
        if f<3:
            blocks=(sizes[f]+63)//64;covered=Counter()
            for b in range(blocks):
                text=(L/f'Family{f}Block{b:02d}.lean').read_text()
                assert f'familyChunkIndex {sizes[f]} (by decide) {b} j'in text
                assert f'packedDigit 32768 (familyPackedKeys {f}) m.val='in text and 'decide +kernel'in text
                for j in range(64):
                    m=(64*b+j)%sizes[f];covered[m]+=1;block_entries+=1
                    assert (pk[f]>>(15*m))&32767==codes[m]
            assert set(covered)==set(range(sizes[f]));wrapped+=64*blocks-sizes[f]
            adapter=(L/f'Family{f}Adapter.lean').read_text()
            assert f'all_family_indices_of_checked_chunks (n:={sizes[f]}) (blocks:={blocks})'in adapter
            assert f'actual_family_obstructions_of_checked_key_map {f} actualFamily{f}Key rfl'in adapter
    # Read every append and lookup stage: these retain the original list index,
    # including getD defaults, before key-code injectivity restores the triple.
    symbolic=(L/'SymbolicCongruentCodeProof.lean').read_text()
    for b in range(54):assert f'symbolic_code_congruence{b:02d}'in symbolic
    assert symbolic.count('congrArg₂ List.append')==53
    assert 'symbolic_key_code_list'in symbolic and 'symbolic_codes_original_lookup'in symbolic
    a3=(L/'Family3CongruentPackedAdapter.lean').read_text()
    for token in ['original_case_key_getD','actual_multiple_minor_all_keys','original_list_getD_map','symbolic_key_code_list','symbolic_codes_original_lookup','actualFamily3Key_obstruction']:
        assert token in a3
    assert 'actual_family_obstructions_of_checked_key_map 3 actualFamily3Key rfl'in a3
    assert 'List.getElem?_map'in(L/'KeyMapGetD.lean').read_text()
    glue=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_family_cover_cached18/ActualGlue.lean').read_text()
    assert 'have he:=keyCode_injective hcode'in glue and 'exact @hactual j r hr D hD e (by simpa only [heq] using hc)'in glue
    assert len({729*i+27*a+c for i in range(40)for a in range(27)for c in range(27)})==29160
    four=(L/'FourFamiliesCongruent.lean').read_text();conditional=(L/'TwoFamiliesRemaining.lean').read_text()
    assert 'fin_cases f'in four
    for f in range(3):assert f'exact actual_family{f}_original_raw_obstructions'in four
    assert 'exact actual_family3_original_raw_obstructions_packed'in four
    assert '(h4 : FamilyOriginalRawObstructions 4) (h5 : FamilyOriginalRawObstructions 5)'in conditional
    assert conditional.count('exact h4')==conditional.count('exact h5')==1
    assert 'exact actual_family6_original_raw_obstructions'in conditional
    assert 'all_named_families_of_remaining_two h4 h5) hr D hD x hx hs hl hk'in conditional
    assert sum(sizes[f]for f in (0,1,2,3))==6264
    assert sum(sizes[f]for f in (0,1,2,3,6))==6340 and sizes[4]+sizes[5]==2624
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    out=dict(status='INDEPENDENT_FOUR_ACTUAL_FAMILY_EXACT_ORIGINAL_KEYS_AND_TWO_EXPLICIT_REMAINING_LEAN_REVIEW_PASS',
        audit_source_sha256=sha(__file__),four_family_subject_receipt_sha256=PRIMARY,two_remaining_subject_receipt_sha256=TWO,
        authenticated_unique_file_pins=len(pins),authenticated_successful_recovery_manifests=len(manifests),
        accepted_recovered_and_final_objects=len(objects),accepted_public_axiom_gates=len(parsed_gates),
        exact_axiom_set_census={','.join(k):v for k,v in census.items()},new_native_premises=0,
        two_historical_recovery_inventories_omit_only_these_axiom_free_log_gates=historical_axiom_free_omissions,
        exact_original_family_sizes=sizes[:4],all6264_original_keys_independently_matched=True,
        ordered_original_family_key_hashes=ordered_hashes,all54_original_metadata_symbolic_code_plain_chunks_matched=True,
        all54_literal_code_congruences_checked=chunk_checks,all53_append_congruences_checked=True,
        modular_block_entries_checked=block_entries,wrapped_modular_tail_entries=wrapped,
        full29160_original_key_code_injectivity_checked=True,same_original_D_e_and_literal_key_retained=True,
        no_extra_key_layout_support_positive_or_nonzero_premise=True,
        exact_completed_family_indices=[0,1,2,3,6],exact_remaining_explicit_family_indices=[4,5],
        completed_representative_keys=6340,remaining_representative_keys=2624,
        all_completed_leaf_objects_reused=True,no_exporter_subject_verifier_compiler_or_solver_run=True,
        all_frozen_bytes_preserved=True,unconditional_point6_exclusion=False,whole_SEM12_exclusion=False,
        production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-start)
    (H/'independent_four_families_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))
if __name__=='__main__':main()
