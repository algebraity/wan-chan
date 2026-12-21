"""Fresh full actual SEM12 point-five proof, with exact source and axiom gates.

All 28 SEM contexts and 784 actual avoiding pencils are exported from the
frozen analytic input and rechecked by the Lean kernel.  Original full
factor slots supply the unknown kernel plane and seven-term upper bound.
No solver, CNF export, new native premise, or production mutation is used.
"""
import argparse,concurrent.futures,importlib.util,json,os,queue,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc

NAME='semisimple_minimal12_point5_obstruction18'
REL=Path('lean/sl3_F_2')/NAME
PREFIX='Sl3Rank.Sl3.Sem12Point5.'
RANK12=STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1',
            'Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
PENCIL=STD|{f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1' for i in range(70)}
FULL=RANK12|PENCIL


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--result',type=Path,required=True)
    parser.add_argument('--cpus',default='56,57,58,59')
    args=parser.parse_args();cpus=[int(x) for x in args.cpus.split(',')]
    output=ROOT/args.output;output.mkdir(parents=True,exist_ok=True)
    lib=output/'lib';assert not lib.exists(),'Require isolated fresh library'
    destination=ROOT/args.result;assert not destination.exists(),'Preserve frozen receipt'
    spec=importlib.util.spec_from_file_location('sem12_export',ROOT/'code/sl3_F_2/generate_sem12_point5_lean.py')
    gen=importlib.util.module_from_spec(spec);spec.loader.exec_module(gen)
    exports=gen.export();export_pins={}
    for name,text in exports.items():
        p=ROOT/REL/name;assert p.read_bytes()==text.encode(),name
        export_pins[str(p.relative_to(ROOT))]=sha(p)
    source=ROOT/REL/'Main.lean';pins=closure(source)
    extraction=Path('lean/sl3_F_2/semisimple_minimal12_exclusion18/Extraction.lean')
    own={str(p.relative_to(ROOT)) for p in (ROOT/REL).glob('*.lean')}|{str(extraction)}
    assert own<=set(pins) and len(own)==35,(len(own),own-set(pins))
    tool_paths=[Path(__file__),Path(gen.__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']
    tool_pins={str(p.relative_to(ROOT)):sha(p) for p in tool_paths}
    input_paths=[ROOT/'proofs/sl3_F_2'/NAME/'data.json',ROOT/'proofs/sl3_F_2'/NAME/'verify.py',
                 ROOT/'proofs/sl3_F_2/semisimple_minimal12_exclusion18/data.json',
                 ROOT/'proofs/sl3_F_2/semisimple_minimal12_exclusion18/verify.py',
                 ROOT/'proofs/sl3_F_2/semisimple_centralizer_rank12_witness/data.json']
    inputs={str(p.relative_to(ROOT)):sha(p) for p in input_paths}
    prior=ROOT/'lean/sl3_F_2/semisimple_minimal12_exclusion18/extraction_verification.json'
    prior_hash=sha(prior);prior_data=json.loads(prior.read_text())
    assert prior_data['new_native_premises']==0
    cache=ROOT/'lean/.lake/build/lib/lean';cached={}
    for key in pins:
        if key in own:continue
        obj=cache/Path(key).relative_to('lean').with_suffix('.olean')
        assert obj.is_file(),obj
        cached[str(obj.relative_to(ROOT))]=sha(obj)
    for sub in ['sl3_F_2/'+NAME,'sl3_F_2/semisimple_minimal12_exclusion18']:
        (lib/sub).mkdir(parents=True,exist_ok=True)
    for path in (cache/'sl3_F_2').iterdir():
        target=lib/'sl3_F_2'/path.name
        if not target.exists():target.symlink_to(path)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
    expected={}
    for n in ['actual_rank4_live_ge_twelve','actual_live12_selected_opposites_point_zero',
              'actual_selected_twelve_term_restriction']:
        expected['Sl3Rank.Sl3.Sem12Actual.'+n]=RANK12
    for n in ['actual_live12_original_partition','outside_middle_vanishes']:
        expected['Sl3Rank.Sl3.Sem12Actual.'+n]=STD
    for n in ['mem_outsideFirstKernel','outsideFirstKernel_le_actual_radical',
              'outsideFirstKernel_finrank_ge_two','actual_point_not_mem_outsideFirstKernel',
              'pointActive_subset_selected','original_seven_survivor_bound','kernel8_complete',
              'SemPencilContext.actual_radical_cover','plane_eq_span_fin_two',
              'sem_contexts_ready']:
        expected[PREFIX+n]=STD
    expected[PREFIX+'actual_sem_contexts_cover']=STD-{'Classical.choice'}
    for n in ['actual_live12_exists_original_kernel_two_plane','actual_oriented_live12_point5_impossible']:
        expected[PREFIX+n]=RANK12
    expected[PREFIX+'SemPencilContext.every_actual_avoiding_two_plane_lower8']=PENCIL
    for i in range(28):expected[PREFIX+f'sem_context_{i}_ready']=STD
    for n in ['actual_live12_own_point5_impossible_at_context','actual_sem_live12_own_point_ne_five',
              'actual_sem_own_point5_live_ge_thirteen','actual_sem_all_modes_point5_live_ge_thirteen']:
        expected[PREFIX+n]=FULL
    resources=queue.Queue()
    for cpu in cpus:resources.put(cpu)
    built={};parsed={};timings={};start=utc();tick=time.monotonic()
    def build(rel):
        cpu=resources.get();stamp=time.monotonic()
        try:
            target=lib/rel.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
            assert not target.exists(),target
            cp=subprocess.run(['taskset','-c',str(cpu),str(LEAN),'-o',str(target),str(ROOT/rel)],
                              cwd=ROOT,env=env,capture_output=True,text=True)
            text=cp.stdout+cp.stderr;log=output/(rel.stem+'.log');log.write_text(text)
            assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-18000:]
            gates={name:{a.strip() for a in raw.split(',')} for name,raw in
                   re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
            for name,axioms in gates.items():assert name in expected and axioms==expected[name],(name,axioms)
            parsed.update(gates);built[str(rel)]=dict(olean_sha256=sha(target),log_sha256=sha(log),
                                                    olean_path=str(target.relative_to(ROOT)),log_path=str(log.relative_to(ROOT)))
            timings[str(rel)]=time.monotonic()-stamp
            print(rel.name,'PASS',round(timings[str(rel)],6),flush=True)
        finally:resources.put(cpu)
    build(extraction)
    for name in ['OutsideKernel','SevenSurvivors','PencilCover','PencilContexts']:build(REL/(name+'.lean'))
    with concurrent.futures.ThreadPoolExecutor(max_workers=len(cpus)) as executor:
        futures=[executor.submit(build,REL/f'PencilCheck{i}.lean') for i in range(28)]
        for future in concurrent.futures.as_completed(futures):future.result()
    for name in ['PencilChecks','Main']:build(REL/(name+'.lean'))
    assert parsed==expected,(set(expected)-set(parsed),set(parsed)-set(expected))
    for table in [pins,tool_pins,inputs,cached]:
        for key,value in table.items():assert sha(ROOT/key)==value,key
    assert sha(prior)==prior_hash
    result=dict(status='ACTUAL_ORDINARY_SEM12_OWN_POINT5_EXCLUSION_ALL28_DIRECTIONS_ALL_THREE_MODES_LEAN_PASS',
                started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
                fresh_sources_compiled=len(built),generated_exports_byte_checked=len(export_pins),
                formal_source_hashes=pins,reproducer_source_hashes=tool_pins,reviewed_input_hashes=inputs,
                prior_frozen_actual_sem12_extraction_receipt_sha256=prior_hash,
                inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs=built,
                compile_seconds=timings,generated_export_hashes=export_pins,
                exact_public_axiom_gates={k:sorted(v) for k,v in parsed.items()},
                qualified_actual_axioms=sorted(FULL),qualified_generic_axioms=sorted(STD),
                new_native_premises=0,actual_physical_SEM_directions=28,complete_avoiding_planes=784,
                original_outside_full_column_kernel_two_plane_constructed=True,
                arbitrary_unknown_kernel_plane_covered_by_actual_finite_pencil_records=True,
                seven_survivors_are_exact_original_selected_minus_original_active_slots=True,
                original_full_factor_lifts_zeros_repetitions_and_shorter_lengths_covered=True,
                near_tight_opposite_orientations_and_all_three_whole_modes_proved=True,
                true_intrinsic_rank12_lower_bound_used=True,intrinsic_SEM_rank13_claim=False,
                actual_whole_SEM12_completion_exclusion_proved=False,
                requires_FLAG_five_exclusion=False,requires_global_lower18=False,
                solver_calls=0,production_changed=False,extension_field_formalization=False,global_tensor_rank_claim=None)
    destination.parent.mkdir(parents=True,exist_ok=True)
    destination.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in ['formal_source_hashes','inherited_cached_dependency_olean_hashes',
          'rebuilt_objects_and_logs','exact_public_axiom_gates','compile_seconds','generated_export_hashes']},indent=2))


if __name__=='__main__':main()
