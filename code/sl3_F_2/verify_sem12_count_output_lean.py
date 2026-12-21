"""Fresh conditional 268-count output cover with exhaustive small chunks."""
import argparse, concurrent.futures, importlib.util, json, os, re, subprocess, time
from pathlib import Path
from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

NAME = 'semisimple_minimal12_point6_count_cover18'
REL = Path('lean/sl3_F_2')/NAME
PREFIX = 'Sl3Rank.Sem12CountCover.'


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--output',type=Path,required=True)
    ap.add_argument('--result',type=Path,required=True)
    ap.add_argument('--cpus',default='55,57,58,59')
    args=ap.parse_args()
    cpus=list(map(int,args.cpus.split(',')))
    assert cpus and len(cpus)==len(set(cpus))
    output,result_path=ROOT/args.output,ROOT/args.result
    lib=output/'lib'
    assert not lib.exists(),'Fresh isolated output required'
    assert not result_path.exists(),'Preserve frozen receipt'
    prior_path=ROOT/REL/'composition_verification.json'
    assert sha(prior_path)=='5246c4caa9398de35e7e94e91bef101b0fc13588610697a3e13c22707e638e78'
    prior=json.loads(prior_path.read_text())
    support={str(prior_path.relative_to(ROOT)):sha(prior_path)}
    for table in ['formal_source_hashes','reproducer_source_hashes',
                  'authenticated_prior_source_object_log_input_and_engine_hashes']:
        for p,h in prior[table].items():
            if p in support:assert support[p]==h,p
            support[p]=h
    bounds_path=ROOT/REL/'bounds_verification.json'
    assert sha(bounds_path)==support[str(bounds_path.relative_to(ROOT))]
    bounds=json.loads(bounds_path.read_text())
    objects={}
    for receipt in [prior,bounds]:
        assert receipt['status'].endswith('LEAN_PASS') and receipt['new_native_premises']==0
        for source,item in receipt['rebuilt_objects_and_logs'].items():
            objects[source]=item['olean_path']
            support[item['olean_path']]=item['olean_sha256']
            support[item['log_path']]=item['log_sha256']
    assert len(objects)==2
    for p,h in support.items():assert sha(ROOT/p)==h,p
    exporter=ROOT/'code/sl3_F_2/generate_sem12_count_output_lean.py'
    spec=importlib.util.spec_from_file_location('count_output_export',exporter)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    exports=module.export()
    assert len(exports)==33
    byte_exports={}
    for name,text in exports.items():
        p=ROOT/REL/name
        assert p.read_bytes()==text.encode(),p
        byte_exports[str(p.relative_to(ROOT))]=sha(p)
    pins=closure(ROOT/REL/'Main.lean')
    assert len(pins)==36
    for p,h in pins.items():
        if p in support:assert support[p]==h,p
    tools={str(p.relative_to(ROOT)):sha(p) for p in
           [Path(__file__),exporter,ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
    private=lib/'sl3_F_2'/NAME
    private.mkdir(parents=True)
    for source,obj in objects.items():
        (private/Path(source).with_suffix('.olean').name).symlink_to(ROOT/obj)
    paths=[lib,ROOT/'lean/.lake/build/lib/lean',MATHLIB/'.lake/build/lib/lean']+sorted(
        (MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
    start,tick=utc(),time.monotonic()
    built={}

    def compile_source(stem,cpu,expected):
        source=ROOT/REL/(stem+'.lean')
        target=private/(stem+'.olean')
        began=time.monotonic()
        cp=subprocess.run(['taskset','-c',str(cpu),str(LEAN),'-o',str(target),str(source)],
                          cwd=ROOT,env=env,text=True,capture_output=True)
        text=cp.stdout+cp.stderr
        log=output/(stem+'.log')
        log.write_text(text)
        assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,(stem,text[-20000:])
        gates={n:{x.strip() for x in raw.split(',')} for n,raw in re.findall(
            r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
        for n in re.findall(r"'([^']+)' does not depend on any axioms",text):
            assert n not in gates
            gates[n]=set()
        assert gates=={PREFIX+n:a for n,a in expected.items()},(stem,gates)
        print(stem,'PASS',flush=True)
        return dict(olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),
            log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),cpu=cpu,
            elapsed_seconds=time.monotonic()-began,
            exact_public_axiom_gates={n:sorted(a) for n,a in gates.items()})

    built[str(REL/'CountTrie.lean')]=compile_source('CountTrie',cpus[0],
        {'CountTrie.accepts_mem_rows':{'propext','Quot.sound'},'all_flatten_eq':{'propext'}})
    built[str(REL/'FiniteData.lean')]=compile_source('FiniteData',cpus[0],
        {'countTrie268_rows':set(),'literalCountRows268_length':set()})

    def worker(index):
        records={}
        for j in range(index,31,len(cpus)):
            label=str(j).zfill(2)
            stem='CountChunk'+label
            records[str(REL/(stem+'.lean'))]=compile_source(stem,cpus[index],
                {'countChunk'+label+'_good':{'propext'}})
            (output/('worker'+str(index)+'_progress.json')).write_text(
                json.dumps(dict(cpu=cpus[index],completed=records),indent=2)+'\n')
        return records

    with concurrent.futures.ThreadPoolExecutor(max_workers=len(cpus)) as pool:
        futures=[pool.submit(worker,j) for j in range(len(cpus))]
        for future in concurrent.futures.as_completed(futures):
            built.update(future.result())
    assert len(built)==33
    built[str(REL/'Main.lean')]=compile_source('Main',cpus[0],
        {'odd_chunks_complete':set(),'all_odd_chunks_good':{'propext'},
         'finite_count_check':{'propext'},'necessary_noFlag_counts_cover268':STD})
    assert len(built)==34
    for table in [pins,support,tools,byte_exports]:
        for p,h in table.items():assert sha(ROOT/p)==h,p
    for name,text in module.export().items():
        assert (ROOT/REL/name).read_bytes()==text.encode(),name
    result=dict(status='COMPLETE_CONDITIONAL_NOFLAG_FIVE268_COUNT_OUTPUT_COVER_LEAN_PASS',
        started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=34,formal_source_hashes=pins,reproducer_source_hashes=tools,
        byte_checked_generated_export_hashes=byte_exports,
        authenticated_prior_source_object_log_input_and_engine_hashes=support,
        rebuilt_objects_and_logs=built,qualified_axioms=sorted(STD),exact_public_axiom_gate_count=39,
        new_native_premises=0,complete_bounded_candidate_pairs=63273,
        exhaustive_finite_check_chunks=31,exact_literal_output_rows=268,
        output_trie_language_equals_literal_tuple_list_proved=True,
        integer_caps_and_bounded_enumeration_completeness_proved=True,
        arbitrary_count_tuple_satisfying_explicit_point_pencil_and_FLAG_constraints_covered=True,
        actual_decomposition_to_count_premises_proved=False,
        actual_selected_profile40_normalization_proved=False,actual_physical_transport_proved=False,
        actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,
        global_rank_claim=None,extension_field_tensor_rank_claim=False)
    result_path.parent.mkdir(parents=True,exist_ok=True)
    result_path.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if not k.endswith('hashes') and k not in
        ['rebuilt_objects_and_logs']},indent=2))


if __name__=='__main__':
    main()
