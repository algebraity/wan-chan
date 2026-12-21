"""Fresh original selected-factor to full256 coefficient source-row bridge."""
import argparse,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
REL=Path('lean/sl3_F_2')/NAME
PREFIX='Sl3Rank.Sl3.Sem12SevenEightSlots.'


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
    ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=56)
    args=ap.parse_args();output=ROOT/args.output;lib=output/'lib'
    assert not lib.exists(),'Fresh isolated output required'
    result_path=ROOT/args.result;assert not result_path.exists(),'Preserve frozen receipt'
    prior_path=ROOT/REL/'original_slot_verification.json';prior=json.loads(prior_path.read_text())
    assert prior['status'].endswith('LEAN_PASS') and prior['new_native_premises']==0
    assert set(prior['qualified_axioms'])==STD
    support={str(prior_path.relative_to(ROOT)):sha(prior_path)}
    for table in ['formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes',
                  'inherited_cached_dependency_olean_hashes','authenticated_existing_generic_engine_pins']:
        for p,h in prior[table].items():
            if p in support:assert support[p]==h,p
            support[p]=h
    for p,h in [(prior['rebuilt_olean_path'],prior['rebuilt_olean_sha256']),
                (prior['compile_log_path'],prior['compile_log_sha256'])]:support[p]=h
    for p,h in support.items():assert sha(ROOT/p)==h,p
    exporter=ROOT/'code/sl3_F_2/generate_sem12_seven_eight_full_source_lean.py'
    spec=importlib.util.spec_from_file_location('source588export',exporter);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
    byte_exports={}
    for name,body in m.export().items():
        p=ROOT/REL/name;assert p.read_bytes()==body.encode(),p;byte_exports[str(p.relative_to(ROOT))]=sha(p)
    pins=closure(ROOT/REL/'ActualRestriction.lean');pins.update(closure(ROOT/REL/'EncodedRows.lean'))
    for p,h in pins.items():
        if p in support:assert support[p]==h,p
    tools={str(Path(__file__).relative_to(ROOT)):sha(Path(__file__)),
           'code/sl3_F_2/verify_cartan_graph_lean.py':sha(ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py'),str(exporter.relative_to(ROOT)):sha(exporter)}
    own={str(REL/(s+'.lean')) for s in ['CoefficientRows','ActualRestriction','EncodedRows']}
    private=lib/'sl3_F_2'/NAME;private.mkdir(parents=True,exist_ok=True)
    (private/'OriginalSlots.olean').symlink_to(ROOT/prior['rebuilt_olean_path'])
    cache=ROOT/'lean/.lake/build/lib/lean';cached={}
    for p in (cache/'sl3_F_2').iterdir():
        target=lib/'sl3_F_2'/p.name
        if not target.exists():target.symlink_to(p)
    for p in pins:
        if p in own or p==str(REL/'OriginalSlots.lean'):continue
        obj=cache/Path(p).relative_to('lean').with_suffix('.olean');assert obj.is_file(),obj
        cached[str(obj.relative_to(ROOT))]=sha(obj)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
    names=['slotEquiv_apply','original_full_factor_coefficient_row','original_full_factors_source_holds',
           'original_selected_full_restriction_equations','original_selected_full_factor_source_coefficients','packedCoefficientRow_correct','tensorIndex_value','getD_ofFn_fin','packedSourceRows_get','packedSourceRhs_get','packed_full_rows_good']
    expected={PREFIX+n:STD for n in names};expected[PREFIX+'getD_ofFn_fin']={'propext'};parsed={};built={};start=utc();tick=time.monotonic()
    for stem in ['CoefficientRows','ActualRestriction','EncodedRows']:
        source=REL/(stem+'.lean');target=private/(stem+'.olean')
        cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(ROOT/source)],
            cwd=ROOT,env=env,text=True,capture_output=True)
        text=cp.stdout+cp.stderr;log=output/(stem+'.log');log.write_text(text)
        assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-20000:]
        gates={n:{x.strip() for x in raw.split(',')} for n,raw in re.findall(
            r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
        for n,a in gates.items():assert n in expected and a==expected[n],(n,a)
        parsed.update(gates);built[str(source)]=dict(olean_path=str(target.relative_to(ROOT)),
            olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))
        print(stem,'PASS',flush=True)
    assert parsed==expected
    for table in [pins,support,tools,cached,byte_exports]:
        for p,h in table.items():assert sha(ROOT/p)==h,p
    result=dict(status='ACTUAL_ORIGINAL_SELECTED12_SEVEN_COORDINATE_FULL_FACTORS_TO256_PACKED_SOURCE_ROWS_LEAN_PASS',
        started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=3,formal_source_hashes=pins,reproducer_source_hashes=tools,
        authenticated_prior_source_object_log_input_and_engine_hashes=support,byte_checked_generated_export_hashes=byte_exports,
        inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs=built,
        qualified_axioms=sorted(STD),exact_public_axiom_gates={n:sorted(a) for n,a in parsed.items()},
        new_native_premises=0,original_selected_slots=12,original_coefficient_source_coordinates=588,
        full_restricted_tensor_coefficients=256,all_eight_opposite_factor_coordinates_retained=True,
        actual_full_D_eval_tau_and_original_outside_vanishing_used=True,
        ordinary_coefficient_products_derived_from_original_full_factor_expansions=True,
        arbitrary_zero_or_repeated_original_factors_allowed=True,
        displayed_full_domain_membership_and_literal_row_matching_remain_explicit=True,
        actual_selected_profile_normalization_and_static_minor_cover_proved=False,
        actual_SEM12_point7_8_exclusion_proved=False,solver_calls=0,production_changed=False,
        global_rank_claim=None,extension_field_tensor_rank_claim=False)
    result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if not k.endswith('hashes') and k not in
        ['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))


if __name__=='__main__':main()
