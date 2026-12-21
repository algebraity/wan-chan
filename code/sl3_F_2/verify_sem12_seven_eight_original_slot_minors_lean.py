"""Fresh original300-coordinate ordinary slot-minor source bridge."""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
REL=Path('lean/sl3_F_2')/NAME/'OriginalSlots.lean'
PREFIX='Sl3Rank.Sl3.Sem12SevenEightSlots.'


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--result',type=Path,required=True);parser.add_argument('--cpu',type=int,default=56)
    args=parser.parse_args();output=ROOT/args.output;output.mkdir(parents=True,exist_ok=True);lib=output/'lib'
    assert not lib.exists(),'Fresh isolated output required'
    destination=ROOT/args.result;assert not destination.exists(),'Preserve frozen receipt'
    engine=ROOT/'lean/sl3_F_2/flag_near5_exclusion18/source_minor_engine_verification.json'
    em=json.loads(engine.read_text());assert set(em['qualified_axioms'])==STD and em['new_native_premises']==0
    engine_pins={str(engine.relative_to(ROOT)):sha(engine)}
    for table in ['formal_source_hashes','input_hashes']:
        for p,h in em[table].items():assert sha(ROOT/p)==h,p;engine_pins[p]=h
    assert sha(ROOT/REL)=='1f5ad1bde5dd4f06ca493e8ccfe65fed07ffb5e9360e7d5de98fdab7fdddfb0d'
    pins=closure(ROOT/REL)
    tools={str(Path(__file__).relative_to(ROOT)):sha(Path(__file__)),
           'code/sl3_F_2/verify_cartan_graph_lean.py':sha(ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py')}
    inputs={str(Path('proofs/sl3_F_2')/NAME/f):sha(ROOT/'proofs/sl3_F_2'/NAME/f) for f in ['data.json','README.md','verify.py']}
    cache=ROOT/'lean/.lake/build/lib/lean';cached={}
    for source in pins:
        if source==str(REL):continue
        obj=cache/Path(source).relative_to('lean').with_suffix('.olean');assert obj.is_file(),obj
        cached[str(obj.relative_to(ROOT))]=sha(obj)
    target=lib/REL.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
    for entry in (cache/'sl3_F_2').iterdir():
        destination_entry=lib/'sl3_F_2'/entry.name
        if not destination_entry.exists():destination_entry.symlink_to(entry)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    start=utc();tick=time.monotonic()
    cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(ROOT/REL)],cwd=ROOT,
        env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),capture_output=True,text=True)
    text=cp.stdout+cp.stderr;log=output/'OriginalSlots.log';log.write_text(text)
    assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-18000:]
    parsed={n:{x.strip() for x in raw.split(',')} for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
    expected={PREFIX+n:STD for n in ['originalProducts_slotIndex','original_slot_readout',
        'original_slot_minors','original_slot_step_consequence','original_slot_chain_sound']}
    assert parsed==expected,parsed
    for table in [pins,tools,inputs,cached,engine_pins]:
        for path,value in table.items():assert sha(ROOT/path)==value,path
    result=dict(status='ORIGINAL588_COORDINATE_ORDINARY7X7_SLOT_MINOR_SOURCE_CHAIN_BRIDGE_LEAN_PASS',
        started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
        source=str(REL),rebuilt_olean_path=str(target.relative_to(ROOT)),rebuilt_olean_sha256=sha(target),
        compile_log_path=str(log.relative_to(ROOT)),compile_log_sha256=sha(log),
        formal_source_hashes=pins,reproducer_source_hashes=tools,reviewed_input_hashes=inputs,
        authenticated_existing_generic_engine_pins=engine_pins,
        inherited_cached_dependency_olean_hashes=cached,qualified_axioms=sorted(STD),
        exact_public_axiom_gates={n:sorted(a) for n,a in parsed.items()},new_native_premises=0,
        original_slot_count=12,full_coefficient_matrix_size_each=7,original_source_coordinates=588,
        every_bounded_slot_minor_derived_from_same_original_factor_products=True,
        original_source_vector_preserved_through_every_affine_certificate_round=True,
        generic_existing_source_minor_engine_authenticated=True,old_engine_source_unchanged=True,
        arbitrary_zero_or_repeated_full_coefficient_factors_allowed=True,
        actual_domain_coordinate_extraction_remains_separate=True,
        literal_source_rows_and_certificate_exports_formalized=False,
        actual_SEM12_point7_8_exclusion_proved=False,intrinsic_SEM_rank13_claim=False,
        solver_calls=0,production_changed=False,global_rank_claim=None,
        extension_field_tensor_rank_claim=False)
    destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in['exact_public_axiom_gates','authenticated_existing_generic_engine_pins','qualified_axioms']},indent=2))


if __name__=='__main__':main()
