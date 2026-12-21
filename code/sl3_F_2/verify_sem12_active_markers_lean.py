"""Fresh original SEM12 point-six marker support, full kernel lines and parity."""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_point5_actual_lean import RANK12,FULL

NAME='semisimple_minimal12_active_lines18'
REL=Path('lean/sl3_F_2')/NAME/'Markers.lean'
PREFIX='Sl3Rank.Sl3.Sem12Active.'
PRIORS=[
 ('semisimple_minimal12_point5_obstruction18','verification.json',FULL),
 ('semisimple_minimal12_active_lines18','actual_core_verification.json',RANK12),
 ('semisimple_minimal12_active_lines18','full_ranks_verification.json',RANK12),
 ('semisimple_minimal12_exclusion18','selected_nonzero_verification.json',RANK12)]


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--result',type=Path,required=True);parser.add_argument('--cpu',type=int,default=58)
    args=parser.parse_args();output=ROOT/args.output;output.mkdir(parents=True,exist_ok=True)
    lib=output/'lib';assert not lib.exists(),'Require fresh isolated object'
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
    assert len(objects)==38
    for path,value in support.items():assert sha(ROOT/path)==value,path
    pins=closure(ROOT/REL)
    for path,value in pins.items():
        if path in support:assert support[path]==value,path
    tools=[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',
           ROOT/'code/sl3_F_2/verify_sem12_point5_actual_lean.py']
    tool_pins={str(p.relative_to(ROOT)):sha(p) for p in tools}
    inputs={str(Path('proofs/sl3_F_2')/NAME/f):sha(ROOT/'proofs/sl3_F_2'/NAME/f)
            for f in ['data.json','verify.py']}
    for source,(object_path,_) in objects.items():
        target=lib/Path(source).relative_to('lean').with_suffix('.olean')
        target.parent.mkdir(parents=True,exist_ok=True);target.symlink_to(ROOT/object_path)
    cache=ROOT/'lean/.lake/build/lib/lean';cached={}
    for path in (cache/'sl3_F_2').iterdir():
        target=lib/'sl3_F_2'/path.name
        if not target.exists():target.symlink_to(path)
    for source in pins:
        if source==str(REL) or source in objects:continue
        obj=cache/Path(source).relative_to('lean').with_suffix('.olean')
        assert obj.is_file(),obj;cached[str(obj.relative_to(ROOT))]=sha(obj)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    start=utc();tick=time.monotonic();target=lib/REL.relative_to('lean').with_suffix('.olean')
    cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-o',str(target),str(ROOT/REL)],cwd=ROOT,
                      env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),capture_output=True,text=True)
    text=cp.stdout+cp.stderr;log=output/'Markers.log';log.write_text(text)
    assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-20000:]
    parsed={name:{x.strip() for x in raw.split(',')} for name,raw in
            re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
    expected={PREFIX+n:STD for n in ['binary_rank_one_row_marker','binary_kernel_marker_support_ge_two',
                                           'six_column_rank_five_kernel_eq_marker_line']}
    expected[PREFIX+'actual_sem_point6_original_markers']=RANK12
    assert parsed==expected,parsed
    for table in [pins,support,tool_pins,inputs,cached,receipts]:
        for path,value in table.items():assert sha(ROOT/path)==value,path
    result=dict(status='ACTUAL_ORIGINAL_SEM12_POINT6_MARKERS_SUPPORT_KERNEL_LINES_AND_PARITY_LEAN_PASS',
                started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,source=str(REL),
                rebuilt_olean_path=str(target.relative_to(ROOT)),rebuilt_olean_sha256=sha(target),
                compile_log_path=str(log.relative_to(ROOT)),compile_log_sha256=sha(log),
                formal_source_hashes=pins,reproducer_source_hashes=tool_pins,reviewed_input_hashes=inputs,
                authenticated_prior_receipt_hashes=receipts,authenticated_dependency_objects=38,
                authenticated_prior_source_object_log_and_input_hashes=support,
                inherited_cached_dependency_olean_hashes=cached,qualified_actual_axioms=sorted(RANK12),
                exact_public_axiom_gates={k:sorted(v) for k,v in parsed.items()},new_native_premises=0,
                actual_physical_SEM_directions=28,
                original_nonzero_selected_factors_derived_from_minimality=True,
                markers_are_actual_original_basis_evaluation_rows=True,
                markers_exactly_detect_nonzero_active_radical_restrictions=True,
                both_nonzero_marker_support_weights_at_least_two=True,
                both_full_active_kernel_lines_equal_marker_spans=True,
                original_marker_dot_product_zero_proved=True,
                literal_seven_value_line_parameterization_formalized=False,
                actual_whole_SEM12_completion_exclusion_proved=False,intrinsic_SEM_rank13_claim=False,
                requires_FLAG_five_exclusion=False,requires_global_lower18=False,production_changed=False,
                solver_calls=0,extension_field_formalization=False,global_tensor_rank_claim=None)
    destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
    omit={'formal_source_hashes','authenticated_prior_source_object_log_and_input_hashes',
          'inherited_cached_dependency_olean_hashes','qualified_actual_axioms','exact_public_axiom_gates'}
    print(json.dumps({k:v for k,v in result.items() if k not in omit},indent=2))


if __name__=='__main__':main()
