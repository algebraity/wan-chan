"""Fresh actual original I-union-K rank tradeoff over authenticated SEM geometry."""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,closure,sha,utc
from verify_sem12_point5_actual_lean import RANK12,FULL

NAME='semisimple_minimal12_outside_active_span18'
REL=Path('lean/sl3_F_2')/NAME/'RankTradeoff.lean'
PREFIX='Sl3Rank.Sl3.Sem12OutsideActive.'


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--result',type=Path,required=True)
    parser.add_argument('--cpu',type=int,default=58)
    parser.add_argument('--point5-receipt',type=Path,
                        default=Path('lean/sl3_F_2/semisimple_minimal12_point5_obstruction18/verification.json'))
    args=parser.parse_args();output=ROOT/args.output;output.mkdir(parents=True,exist_ok=True)
    lib=output/'lib';assert not lib.exists(),'Require a fresh isolated object'
    destination=ROOT/args.result;assert not destination.exists(),'Preserve frozen receipt'
    prior_path=ROOT/args.point5_receipt;prior_hash=sha(prior_path);prior=json.loads(prior_path.read_text())
    assert prior['status']=='ACTUAL_ORDINARY_SEM12_OWN_POINT5_EXCLUSION_ALL28_DIRECTIONS_ALL_THREE_MODES_LEAN_PASS'
    assert set(prior['qualified_actual_axioms'])==FULL and prior['new_native_premises']==0
    pins=closure(ROOT/REL);support={}
    for table in ['formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes',
                  'inherited_cached_dependency_olean_hashes']:
        for path,value in prior[table].items():
            if path in support:assert support[path]==value,path
            support[path]=value
    for item in prior['rebuilt_objects_and_logs'].values():
        support[item['olean_path']]=item['olean_sha256'];support[item['log_path']]=item['log_sha256']
    for path,value in support.items():assert sha(ROOT/path)==value,path
    tools=[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',
           ROOT/'code/sl3_F_2/verify_sem12_point5_actual_lean.py']
    tool_pins={str(p.relative_to(ROOT)):sha(p) for p in tools}
    inputs={str((Path('proofs/sl3_F_2')/NAME/f)):sha(ROOT/'proofs/sl3_F_2'/NAME/f)
            for f in ['data.json','verify.py']}
    assert len(prior['rebuilt_objects_and_logs'])==35
    for source,item in prior['rebuilt_objects_and_logs'].items():
        target=lib/Path(source).relative_to('lean').with_suffix('.olean')
        target.parent.mkdir(parents=True,exist_ok=True);target.symlink_to(ROOT/item['olean_path'])
    own_dir=lib/'sl3_F_2'/NAME;own_dir.mkdir(parents=True,exist_ok=True)
    cache=ROOT/'lean/.lake/build/lib/lean'
    for path in (cache/'sl3_F_2').iterdir():
        target=lib/'sl3_F_2'/path.name
        if not target.exists():target.symlink_to(path)
    cached={}
    for source in pins:
        if source==str(REL) or source in prior['rebuilt_objects_and_logs']:continue
        obj=cache/Path(source).relative_to('lean').with_suffix('.olean')
        assert obj.is_file(),obj;cached[str(obj.relative_to(ROOT))]=sha(obj)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    start=utc();tick=time.monotonic();target=own_dir/'RankTradeoff.olean'
    cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-o',str(target),str(ROOT/REL)],
                      cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),capture_output=True,text=True)
    text=cp.stdout+cp.stderr;log=output/'RankTradeoff.log';log.write_text(text)
    assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-18000:]
    parsed={name:{x.strip() for x in raw.split(',')} for name,raw in
            re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
    assert parsed=={PREFIX+'original_outside_active_first_rank_ge_seven':RANK12,
                    PREFIX+'actual_sem_outside_active_both_ranks_ge_seven':FULL,
                    PREFIX+'actual_sem_outside_active_both_full_spans_ge_seven':FULL},parsed
    for table in [pins,support,tool_pins,inputs,cached]:
        for path,value in table.items():assert sha(ROOT/path)==value,path
    assert sha(prior_path)==prior_hash
    result=dict(status='ACTUAL_ORIGINAL_SEM12_OUTSIDE_UNION_ACTIVE_BOTH_FULL_SPANS_RANK_GE7_LEAN_PASS',
                started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
                source=str(REL),rebuilt_olean_path=str(target.relative_to(ROOT)),rebuilt_olean_sha256=sha(target),
                compile_log_path=str(log.relative_to(ROOT)),compile_log_sha256=sha(log),
                formal_source_hashes=pins,reproducer_source_hashes=tool_pins,reviewed_input_hashes=inputs,
                authenticated_prior_point5_receipt=str(args.point5_receipt),
                authenticated_prior_point5_receipt_sha256=prior_hash,authenticated_prior_fresh_objects=35,
                authenticated_prior_source_object_log_and_input_hashes=support,
                inherited_cached_dependency_olean_hashes=cached,
                qualified_actual_axioms=sorted(FULL),exact_public_axiom_gates={k:sorted(v) for k,v in parsed.items()},
                new_native_premises=0,actual_physical_SEM_directions=28,
                original_outside_and_active_full_slots_defined_from_D=True,
                arbitrary_unknown_union_kernel_plane_constructed_and_covered=True,
                both_opposite_full_spans_rank_ge_seven=True,
                selected_point_weight_ge_five_required=True,requires_length_bound=False,
                point_six_outside_independence_and_active_line_transversality_formalized=False,
                actual_whole_SEM12_completion_exclusion_proved=False,intrinsic_SEM_rank13_claim=False,
                requires_FLAG_five_exclusion=False,requires_global_lower18=False,
                production_changed=False,solver_calls=0,extension_field_formalization=False,global_tensor_rank_claim=None)
    destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in ['formal_source_hashes','authenticated_prior_source_object_log_and_input_hashes',
          'inherited_cached_dependency_olean_hashes','qualified_actual_axioms','exact_public_axiom_gates']},indent=2))


if __name__=='__main__':main()
