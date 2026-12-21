"""Fresh actual SEM12 original-factor coupled active/remainder domains.

All original active full covectors are covered by their literal eight-bit
encoding. Every new source is rebuilt; thirty finite exports are compared
without writes. No solver, new native premise, or production change occurs.
"""
import argparse,concurrent.futures,importlib.util,json,os,queue,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_point5_actual_lean import RANK12,FULL
NAME='semisimple_minimal12_six_completion_query18'
REL=Path('lean/sl3_F_2')/NAME
PREFIX='Sl3Rank.Sl3.Sem12CompletionCover.'
PRIORS=[('semisimple_minimal12_point5_obstruction18','verification.json',FULL),
        ('semisimple_minimal12_active_lines18','actual_core_verification.json',RANK12),
        ('semisimple_minimal12_six_remainder_ranks18','generic_verification.json',STD),
        ('semisimple_minimal12_six_remainder_ranks18','verification.json',RANK12),
        ('semisimple_minimal12_six_remainder_domains18','verification.json',RANK12),
        ('semisimple_minimal12_six_remainders_exact5_18','verification.json',RANK12),
        ('semisimple_minimal12_six_nine_remainder_domains18','verification.json',RANK12)]


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--result',type=Path,required=True);parser.add_argument('--cpus',default='56,57,58,59')
    args=parser.parse_args();cpus=[int(x) for x in args.cpus.split(',')]
    output=ROOT/args.output;output.mkdir(parents=True,exist_ok=True);lib=output/'lib'
    assert not lib.exists(),'Require fresh isolated objects'
    destination=ROOT/args.result;assert not destination.exists(),'Preserve frozen receipt'
    support={};objects={};receipts={}
    def pin(path,value):
        if path in support:assert support[path]==value,path
        support[path]=value
    for directory,filename,axioms in PRIORS:
        p=ROOT/'lean/sl3_F_2'/directory/filename;j=json.loads(p.read_text())
        assert j['status'].endswith('LEAN_PASS') and j['new_native_premises']==0
        assert set(j.get('qualified_actual_axioms',j.get('qualified_axioms',[])))==axioms
        receipts[str(p.relative_to(ROOT))]=sha(p)
        for table in ['formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes',
                      'inherited_cached_dependency_olean_hashes','authenticated_prior_source_object_log_and_input_hashes']:
            for path,value in j.get(table,{}).items():pin(path,value)
        if 'rebuilt_objects_and_logs' in j:
            for source,item in j['rebuilt_objects_and_logs'].items():
                objects[source]=(item['olean_path'],item['olean_sha256'])
                pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256'])
        else:
            objects[j['source']]=(j['rebuilt_olean_path'],j['rebuilt_olean_sha256'])
            pin(j['rebuilt_olean_path'],j['rebuilt_olean_sha256']);pin(j['compile_log_path'],j['compile_log_sha256'])
    assert len(objects)==137
    for path,value in support.items():assert sha(ROOT/path)==value,path
    spec=importlib.util.spec_from_file_location('sem12_remainder_export',ROOT/'code/sl3_F_2/generate_sem12_coupled_completion_cover_lean.py')
    gen=importlib.util.module_from_spec(spec);spec.loader.exec_module(gen)
    exports=gen.export();assert len(exports)==30
    export_pins={}
    for filename,text in exports.items():
        p=ROOT/REL/filename;assert p.read_bytes()==text.encode(),filename
        export_pins[str(p.relative_to(ROOT))]=sha(p)
    pins=closure(ROOT/REL/'Main.lean')
    own={str(p.relative_to(ROOT)) for p in (ROOT/REL).glob('*.lean') }
    assert len(own)==33 and own<=set(pins)
    for path,value in pins.items():
        if path in support:assert support[path]==value,path
    tools=[Path(__file__),Path(gen.__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',
           ROOT/'code/sl3_F_2/verify_sem12_point5_actual_lean.py']
    tool_pins={str(p.relative_to(ROOT)):sha(p) for p in tools}
    inputs={}
    for directory,files in [(NAME,['input.json','query.py','verify.py']),
        ('semisimple_minimal12_six_nine_remainder_domains18',['data.json','verify.py']),
        ('semisimple_minimal12_six_remainder_domains18',['data.json','verify.py'])]:
        for file in files:
            p=ROOT/'proofs/sl3_F_2'/directory/file;inputs[str(p.relative_to(ROOT))]=sha(p)
    for source,(object_path,_) in objects.items():
        target=lib/Path(source).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
        target.symlink_to(ROOT/object_path)
    cache=ROOT/'lean/.lake/build/lib/lean';cached={}
    for path in (cache/'sl3_F_2').iterdir():
        target=lib/'sl3_F_2'/path.name
        if not target.exists():target.symlink_to(path)
    for source in pins:
        if source in own or source in objects:continue
        obj=cache/Path(source).relative_to('lean').with_suffix('.olean');assert obj.is_file(),obj
        cached[str(obj.relative_to(ROOT))]=sha(obj)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
    expected={}
    for n in ['bitDot_eq_of_dot_eq','fullProfile_eq_of_equal_on_radical','fullProfile_zero',
              'original_active_columns_in_full_domain','coupled_labels_pairwise_distinct',
              'zero_profile_vanishes_on_actual_radical']:
        expected[PREFIX+n]=STD
    for n in ['actual_sem_point6_original_common_active_profile',
              'actual_sem_point6_oriented_original_coupled_cover_at_context',
              'actual_sem_point6_both_original_coupled_full_domain_cover']:
        expected[PREFIX+n]=RANK12
    for label in ['cover','membership','geometry','Wbasis','basisProfiles','zeroProfile','distinct']:
        expected[PREFIX+'pair_'+label]=STD
        for i in range(28):
            expected[PREFIX+f'pair_{i}_'+label]=({'propext','Quot.sound'} if label=='cover' else {'propext'})
    resources=queue.Queue()
    for cpu in cpus:resources.put(cpu)
    built={};parsed={};timings={};start=utc();tick=time.monotonic()
    def build(stem):
        cpu=resources.get();began=time.monotonic();rel=REL/(stem+'.lean')
        try:
            target=lib/rel.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
            assert not target.exists(),target
            cp=subprocess.run(['taskset','-c',str(cpu),str(LEAN),'-o',str(target),str(ROOT/rel)],cwd=ROOT,
                              env=env,capture_output=True,text=True)
            text=cp.stdout+cp.stderr;log=output/(stem+'.log');log.write_text(text)
            assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-20000:]
            gates={n:{x.strip() for x in raw.split(',')} for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
            for n,axioms in gates.items():assert n in expected and axioms==expected[n],(n,axioms)
            parsed.update(gates);built[str(rel)]=dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),
                                                    log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))
            timings[str(rel)]=time.monotonic()-began;print(stem,'PASS',round(timings[str(rel)],6),flush=True)
        finally:resources.put(cpu)
    for stem in ['ActiveProfiles','Profiles','PairContexts']:build(stem)
    with concurrent.futures.ThreadPoolExecutor(max_workers=len(cpus)) as executor:
        futures=[executor.submit(build,f'PairCheck{i}') for i in range(28)]
        for future in concurrent.futures.as_completed(futures):future.result()
    build('PairChecks');build('Main');assert parsed==expected
    for table in [pins,support,tool_pins,inputs,cached,receipts]:
        for path,value in table.items():assert sha(ROOT/path)==value,path
    result=dict(status='ACTUAL_ORIGINAL_SEM12_POINT6_COUPLED27_FULL_ACTIVE_AND_REMAINDER_DOMAIN_COVER_LEAN_PASS',
        started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=len(built),generated_exports_byte_checked=len(exports),formal_source_hashes=pins,
        reproducer_source_hashes=tool_pins,reviewed_input_hashes=inputs,authenticated_prior_receipt_hashes=receipts,
        authenticated_prior_objects=137,authenticated_prior_source_object_log_and_input_hashes=support,
        inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs=built,compile_seconds=timings,
        generated_export_hashes=export_pins,exact_public_axiom_gates={n:sorted(a) for n,a in parsed.items()},
        qualified_actual_axioms=sorted(RANK12),qualified_generic_axioms=sorted(STD),new_native_premises=0,
        actual_physical_SEM_directions=28,distinct_coupled_source_choices_per_center=27,
        complete_actual_coupled_choices=28*27,full_covector_codes_per_actual_center=256,
        all_original_active_covector_lifts_included=True,no_H_or_line_catalogue_normal_form_premise=True,
        both_original_active_K_full_column_blocks_in_literal_five_spaces=True,
        both_original_R_full_spans_equal_oppositely_coupled_nine_domains=True,
        original_nonzero_active_line_witnesses_preserved=True,
        original_outside_and_active_full_annihilation_at_source_point_preserved=True,
        all_original_full_zero_and_repeated_factors_preserved=True,all_ordinary_lengths_at_most18_covered=True,
        selected_profile_count_and_normalization_cover_formalized=False,
        affine_minor_obstruction_formalized=False,full_query_CNF_semantics_formalized=False,
        requires_FLAG_five_exclusion=False,requires_global_lower18=False,requires_old_pencil_certificates=False,
        intrinsic_SEM_rank13_claim=False,actual_whole_SEM12_point6_exclusion_proved=False,
        actual_whole_SEM12_completion_exclusion_proved=False,solver_calls=0,production_changed=False,
        extension_field_tensor_rank_claim=False,global_rank_claim=None)
    destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
    omit={'formal_source_hashes','authenticated_prior_source_object_log_and_input_hashes',
          'inherited_cached_dependency_olean_hashes','rebuilt_objects_and_logs','compile_seconds',
          'generated_export_hashes','exact_public_axiom_gates'}
    print(json.dumps({k:v for k,v in result.items() if k not in omit},indent=2))


if __name__=='__main__':main()
