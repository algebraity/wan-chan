"""Fresh full original frame-to-physical-duals-to-C_I converse composition.

The original full rank-four span and three-slot circuit derive frame
independence and actual physical dual inputs, removing a former supplied
dual-input premise. Original D-to-rank/circuit extraction remains upstream.
"""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_near5_thirteen_mu1_point7_P3H4_full_form18'
REL=Path('lean/sl3_F_2')/NAME


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--result',type=Path,required=True)
    parser.add_argument('--cpu',type=int,default=57)
    args=parser.parse_args()
    output=ROOT/args.output
    output.mkdir(parents=True,exist_ok=True)
    assert not (output/'lib').exists(),'Fresh isolated library required'
    pins=closure(ROOT/REL/'FrameCoordinates.lean')
    tools=[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']
    tool_pins={str(p.relative_to(ROOT)):sha(p) for p in tools}
    inputs={str(p.relative_to(ROOT)):sha(p) for p in
            [ROOT/'proofs/sl3_F_2'/NAME/'data.json',ROOT/'proofs/sl3_F_2'/NAME/'verify.py',
             ROOT/REL/'full_coordinates_verification.json']}
    cache=ROOT/'lean/.lake/build/lib/lean'
    lib=output/'lib';lib.mkdir()
    for p in cache.iterdir():
        if p.name!='sl3_F_2':(lib/p.name).symlink_to(p,target_is_directory=p.is_dir())
    package=lib/'sl3_F_2';package.mkdir()
    for p in (cache/'sl3_F_2').iterdir():
        if p.name!=NAME:(package/p.name).symlink_to(p,target_is_directory=p.is_dir())
    local=package/NAME;local.mkdir()
    cached={}
    for key in pins:
        if Path(key).parent==REL:continue
        obj=cache/Path(key).relative_to('lean').with_suffix('.olean')
        if obj.is_file():cached[str(obj.relative_to(ROOT))]=sha(obj)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
    start=utc();tick=time.monotonic();records=[];gates={}
    for module in ['Frame','FullCoordinates','FrameCoordinates']:
        source=ROOT/REL/(module+'.lean');target=local/(module+'.olean');began=time.monotonic()
        cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-o',str(target),str(source)],cwd=ROOT,env=env,capture_output=True,text=True)
        text=cp.stdout+cp.stderr;log=output/(module+'.log');log.write_text(text)
        assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-10000:]
        parsed={name:{x.strip() for x in raw.split(',')} for name,raw in
                re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
        assert len(parsed)=={'Frame':2,'FullCoordinates':2,'FrameCoordinates':1}[module]
        assert all(values==STD for values in parsed.values()),parsed
        gates.update({k:sorted(v) for k,v in parsed.items()})
        records.append(dict(source=str(source.relative_to(ROOT)),source_sha256=sha(source),seconds=time.monotonic()-began,
                            rebuilt_olean_sha256=sha(target),compile_log_sha256=sha(log)))
        print(module,'PASS',records[-1]['seconds'],flush=True)
    for table in [pins,tool_pins,inputs,cached]:
        for key,expected in table.items():assert sha(ROOT/key)==expected,key
    result=dict(status='FULL_ORIGINAL_RANK4_CIRCUIT_FRAME_PHYSICAL_DUALS_AND_OUTSIDE_COORDINATES_LEAN_PASS',
                started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,records=records,
                formal_source_hashes=pins,reproducer_source_hashes=tool_pins,reviewed_input_hashes=inputs,
                inherited_cached_dependency_olean_hashes=cached,exact_public_axiom_gates=gates,
                qualified_axioms=sorted(STD),new_native_premises=0,
                original_four_column_frame_independence_derived_from_full_rank_and_circuit=True,
                actual_physical_dual_inputs_exist_without_external_catalogue=True,
                full_original_outside_C_common_lift_formula_composed=True,
                original_D_to_full_BI_rank4_and_P3_circuit_extraction_formalized=False,
                whole_original_normal_form_parameterization_formalized=False,
                production_changed=False,extension_field_formalization=False,global_rank_claim=None)
    destination=ROOT/args.result;destination.parent.mkdir(parents=True,exist_ok=True)
    assert not destination.exists(),'Preserve existing frozen receipt'
    destination.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in ['records','formal_source_hashes','inherited_cached_dependency_olean_hashes','exact_public_axiom_gates']},indent=2))


if __name__=='__main__':main()
