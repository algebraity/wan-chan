"""Fresh actual SEM12 point-six original union-kernel rank-four lines.

Rebuild every new Lean source in isolation, authenticate all prior source,
object, log and receipt bytes, and compare thirty generated finite exports.
No solver, CNF export, new native assumption or production mutation occurs.
"""
import argparse,concurrent.futures,importlib.util,json,os,queue,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_point5_actual_lean import RANK12,FULL

NAME='semisimple_minimal12_six_kernel_point_rank4_18'
REL=Path('lean/sl3_F_2')/NAME
PREFIX='Sl3Rank.Sl3.Sem12KernelPoint.'
PRIORS=[
 ('semisimple_minimal12_point5_obstruction18','verification.json',FULL),
 ('semisimple_minimal12_active_lines18','actual_core_verification.json',RANK12),
 ('semisimple_minimal12_active_lines18','full_ranks_verification.json',RANK12),
 ('semisimple_minimal12_outside_active_span18','rank_tradeoff_verification.json',FULL),
 ('semisimple_minimal12_outside_active_span18','outside_bases_verification.json',FULL),
 ('semisimple_minimal12_outside_active_span18','outside_kernels_verification.json',FULL)]


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--result',type=Path,required=True);parser.add_argument('--cpus',default='56,57,58,59')
    args=parser.parse_args();cpus=[int(x) for x in args.cpus.split(',')]
    output=ROOT/args.output;output.mkdir(parents=True,exist_ok=True)
    lib=output/'lib';assert not lib.exists(),'Require fresh isolated objects'
    destination=ROOT/args.result;assert not destination.exists(),'Preserve frozen receipt'
    support={};objects={};receipts={}
    def record(path,value):
        if path in support:assert support[path]==value,path
        support[path]=value
    for directory,filename,axioms in PRIORS:
        p=ROOT/'lean/sl3_F_2'/directory/filename;j=json.loads(p.read_text())
        assert j['status'].endswith('LEAN_PASS') and j['new_native_premises']==0
        assert set(j.get('qualified_actual_axioms',[]))==axioms
        receipts[str(p.relative_to(ROOT))]=sha(p)
        for table in ['formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes',
                      'inherited_cached_dependency_olean_hashes',
                      'authenticated_prior_source_object_log_and_input_hashes']:
            for path,value in j.get(table,{}).items():record(path,value)
        if 'rebuilt_objects_and_logs' in j:
            for source,item in j['rebuilt_objects_and_logs'].items():
                objects[source]=(item['olean_path'],item['olean_sha256'])
                record(item['olean_path'],item['olean_sha256']);record(item['log_path'],item['log_sha256'])
        else:
            objects[j['source']]=(j['rebuilt_olean_path'],j['rebuilt_olean_sha256'])
            record(j['rebuilt_olean_path'],j['rebuilt_olean_sha256'])
            record(j['compile_log_path'],j['compile_log_sha256'])
    assert len(objects)==40
    for path,value in support.items():assert sha(ROOT/path)==value,path
    spec=importlib.util.spec_from_file_location('sem12_kernel_point_export',ROOT/'code/sl3_F_2/generate_sem12_kernel_point_lean.py')
    gen=importlib.util.module_from_spec(spec);spec.loader.exec_module(gen)
    exports=gen.export();assert len(exports)==30
    export_pins={}
    for filename,text in exports.items():
        source=ROOT/REL/filename;assert source.read_bytes()==text.encode(),filename
        export_pins[str(source.relative_to(ROOT))]=sha(source)
    pins=closure(ROOT/REL/'Main.lean')
    own={str(p.relative_to(ROOT)) for p in (ROOT/REL).glob('*.lean')}
    assert len(own)==32 and own<=set(pins)
    for path,value in pins.items():
        if path in support:assert support[path]==value,path
    tools=[Path(__file__),Path(gen.__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',
           ROOT/'code/sl3_F_2/verify_sem12_point5_actual_lean.py']
    tool_pins={str(p.relative_to(ROOT)):sha(p) for p in tools}
    input_paths=[Path('proofs/sl3_F_2')/directory/filename for directory,filename in [
        (NAME,'data.json'),(NAME,'verify.py'),
        ('semisimple_minimal12_outside_active_span18','data.json'),
        ('semisimple_minimal12_outside_active_span18','verify.py'),
        ('pencil_capacity18','data.json')]]
    inputs={str(p):sha(ROOT/p) for p in input_paths}
    for source,(object_path,_) in objects.items():
        target=lib/Path(source).relative_to('lean').with_suffix('.olean')
        target.parent.mkdir(parents=True,exist_ok=True);target.symlink_to(ROOT/object_path)
    (lib/'sl3_F_2'/NAME).mkdir(parents=True,exist_ok=True)
    cache=ROOT/'lean/.lake/build/lib/lean';cached={}
    for path in (cache/'sl3_F_2').iterdir():
        target=lib/'sl3_F_2'/path.name
        if not target.exists():target.symlink_to(path)
    for source in pins:
        if source in own or source in objects:continue
        obj=cache/Path(source).relative_to('lean').with_suffix('.olean')
        assert obj.is_file(),obj;cached[str(obj.relative_to(ROOT))]=sha(obj)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
    expected={PREFIX+n:STD for n in ['union_kernel_le_outside_kernel','original_regular_union_kernel_impossible',
                                    'regular_contexts_ready','regular_contexts_cover','eight_input_rank_seven_kernel_line']}
    for i in range(28):
        expected[PREFIX+f'regular_context_{i}_ready']=STD
        expected[PREFIX+f'regular_context_{i}_cover']=STD-{'Classical.choice'}
    expected[PREFIX+'all_actual_rank4_contractions']=STD
    for n in ['actual_sem_point6_first_union_kernel_point_rank_four',
              'actual_sem_point6_first_unique_kernel_line','actual_sem_point6_both_unique_kernel_lines']:
        expected[PREFIX+n]=FULL
    resources=queue.Queue()
    for cpu in cpus:resources.put(cpu)
    built={};parsed={};timings={};start=utc();tick=time.monotonic()
    def build(stem):
        cpu=resources.get();stamp=time.monotonic();rel=REL/(stem+'.lean')
        try:
            target=lib/rel.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
            assert not target.exists(),target
            cp=subprocess.run(['taskset','-c',str(cpu),str(LEAN),'-o',str(target),str(ROOT/rel)],cwd=ROOT,
                              env=env,capture_output=True,text=True)
            text=cp.stdout+cp.stderr;log=output/(stem+'.log');log.write_text(text)
            assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-20000:]
            gates={name:{x.strip() for x in raw.split(',')} for name,raw in
                    re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
            for name,axioms in gates.items():assert name in expected and axioms==expected[name],(name,axioms)
            parsed.update(gates);built[str(rel)]=dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),
                                                    log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))
            timings[str(rel)]=time.monotonic()-stamp
            print(stem,'PASS',round(timings[str(rel)],6),flush=True)
        finally:resources.put(cpu)
    build('PointCore');build('Contexts')
    with concurrent.futures.ThreadPoolExecutor(max_workers=len(cpus)) as executor:
        futures=[executor.submit(build,f'Check{i}') for i in range(28)]
        for future in concurrent.futures.as_completed(futures):future.result()
    build('Checks');build('Main')
    assert parsed==expected,(set(expected)-set(parsed),set(parsed)-set(expected))
    for table in [pins,support,tool_pins,inputs,cached,receipts]:
        for path,value in table.items():assert sha(ROOT/path)==value,path
    result=dict(status='ACTUAL_ORIGINAL_SEM12_POINT6_BOTH_RANK4_UNIQUE_PHYSICAL_UNION_KERNEL_LINES_LEAN_PASS',
                started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
                fresh_sources_compiled=len(built),generated_exports_byte_checked=len(exports),
                formal_source_hashes=pins,reproducer_source_hashes=tool_pins,reviewed_input_hashes=inputs,
                authenticated_prior_receipt_hashes=receipts,authenticated_dependency_objects=40,
                authenticated_prior_source_object_log_and_input_hashes=support,
                inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs=built,
                compile_seconds=timings,generated_export_hashes=export_pins,
                qualified_actual_axioms=sorted(FULL),qualified_generic_axioms=sorted(STD),
                exact_public_axiom_gates={k:sorted(v) for k,v in parsed.items()},new_native_premises=0,
                actual_physical_SEM_directions=28,complete_SEM_regular_pencil_pairs=140,
                every_regular_point_of_every_actual_SEM_radical_kernel_covered=True,
                arbitrary_unknown_original_union_kernel_points_covered=True,
                unique_line_constructed_from_exact_original_union_rank_seven=True,
                rank_four_points_may_be_FLAG_or_SEM=True,
                both_physical_opposite_kernel_lines_kept_separate=True,
                original_full_factor_lifts_zeros_repetitions_and_shorter_lengths_covered=True,
                outside_full_middle_factors_still_allowed_zero_or_repeated=True,
                literal_plane_line_catalogue_parameterization_formalized=False,
                all4704_finite_partition_records_formalized=False,
                actual_whole_SEM12_point6_exclusion_proved=False,
                actual_whole_SEM12_completion_exclusion_proved=False,intrinsic_SEM_rank13_claim=False,
                requires_FLAG_five_exclusion=False,requires_global_lower18=False,production_changed=False,
                solver_calls=0,extension_field_formalization=False,global_tensor_rank_claim=None)
    destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
    omit={'formal_source_hashes','authenticated_prior_source_object_log_and_input_hashes',
          'inherited_cached_dependency_olean_hashes','qualified_actual_axioms','exact_public_axiom_gates',
          'rebuilt_objects_and_logs','compile_seconds','generated_export_hashes'}
    print(json.dumps({k:v for k,v in result.items() if k not in omit},indent=2))


if __name__=='__main__':main()
