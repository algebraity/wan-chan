"""Fresh Boolean packed source-row generation and full coefficient semantics."""
import argparse,json,os,re,subprocess,time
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
    prior_path=ROOT/REL/'first_linear_verification.json';prior=json.loads(prior_path.read_text())
    assert prior['status'].endswith('LEAN_PASS') and prior['new_native_premises']==0
    assert set(prior['qualified_axioms'])==STD
    support={str(prior_path.relative_to(ROOT)):sha(prior_path)}
    for table in ['formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes',
                  'inherited_cached_dependency_olean_hashes','authenticated_prior_source_object_log_input_and_engine_hashes']:
        for p,h in prior.get(table,{}).items():
            if p in support:assert support[p]==h,p
            support[p]=h
    objects={}
    for source,item in prior['rebuilt_objects_and_logs'].items():
        objects[source]=item['olean_path']
        support[item['olean_path']]=item['olean_sha256'];support[item['log_path']]=item['log_sha256']
    linear_path=ROOT/REL/'linear_targets_verification.json';linear=json.loads(linear_path.read_text())
    for source,item in linear['rebuilt_objects_and_logs'].items():objects[source]=item['olean_path']
    chain_path=ROOT/REL/'physical_minor_chains_verification.json';chain=json.loads(chain_path.read_text())
    for source,item in chain['rebuilt_objects_and_logs'].items():objects[source]=item['olean_path']
    slot_path=ROOT/REL/'physical_slot_verification.json';slot=json.loads(slot_path.read_text())
    for source,item in slot['rebuilt_objects_and_logs'].items():objects[source]=item['olean_path']
    full_path=ROOT/REL/'full_factor_source_verification.json';assert sha(full_path)==support[str(full_path.relative_to(ROOT))]
    full=json.loads(full_path.read_text())
    for source,item in full['rebuilt_objects_and_logs'].items():objects[source]=item['olean_path']
    ordinary_path=ROOT/REL/'original_slot_verification.json';ordinary=json.loads(ordinary_path.read_text())
    assert sha(ordinary_path)==support[str(ordinary_path.relative_to(ROOT))]
    objects[ordinary['source']]=ordinary['rebuilt_olean_path']
    for p,h in support.items():assert sha(ROOT/p)==h,p
    assert sha(ROOT/REL/'FirstMinor.lean')=='2f2b03250a0869ebccf29d3bee9c96374c4c095af9283b56c87e7f600b803efc'
    from generate_sem12_seven_eight_first_minor_lean import export,INPUTS,ALG,ALG_SHA
    exported,metadata=export();assert (ROOT/REL/'FirstMinor.lean').read_text()==exported
    support.update(INPUTS);support[str(ALG.relative_to(ROOT))]=ALG_SHA
    pins=closure(ROOT/REL/'FirstMinor.lean')
    for p,h in pins.items():
        if p in support:assert support[p]==h,p
    tools={str(Path(__file__).relative_to(ROOT)):sha(Path(__file__)),
           'code/sl3_F_2/verify_cartan_graph_lean.py':sha(ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py'),
           'code/sl3_F_2/generate_sem12_seven_eight_first_minor_lean.py':sha(ROOT/'code/sl3_F_2/generate_sem12_seven_eight_first_minor_lean.py')}
    own={str(REL/'FirstMinor.lean')}
    private=lib/'sl3_F_2'/NAME;private.mkdir(parents=True,exist_ok=True)
    for source,obj in objects.items():
        (private/Path(source).with_suffix('.olean').name).symlink_to(ROOT/obj)
    cache=ROOT/'lean/.lake/build/lib/lean';cached={}
    for p in (cache/'sl3_F_2').iterdir():
        target=lib/'sl3_F_2'/p.name
        if not target.exists():target.symlink_to(p)
    for p in pins:
        if p in own or p in objects:continue
        obj=cache/Path(p).relative_to('lean').with_suffix('.olean');assert obj.is_file(),obj
        cached[str(obj.relative_to(ROOT))]=sha(obj)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
    names=['FirstMinor.checkedRowsBlock'+str(b)for b in range(8)]+['FirstMinor.literalSourceRows_eq','FirstMinor.literalSourceRhs_eq','FirstMinor.checkedStage0','FirstMinor.checkedTarget_good','FirstMinor.checkedTarget_ordinary_impossible']
    expected={PREFIX+n:STD for n in names}
    parsed={};built={};start=utc();tick=time.monotonic()
    for stem in ['FirstMinor']:
        source=REL/(stem+'.lean');target=private/(stem+'.olean')
        cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(ROOT/source)],
            cwd=ROOT,env=env,text=True,capture_output=True)
        text=cp.stdout+cp.stderr;log=output/(stem+'.log');log.write_text(text)
        assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-20000:]
        gates={n:{x.strip() for x in raw.split(',')} for n,raw in re.findall(
            r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
        for n,a in gates.items():assert n in expected and a<=expected[n],(n,a)
        parsed.update(gates);built[str(source)]=dict(olean_path=str(target.relative_to(ROOT)),
            olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))
        print(stem,'PASS',flush=True)
    assert set(parsed)==set(expected)
    for table in [pins,support,tools,cached]:
        for p,h in table.items():assert sha(ROOT/p)==h,p
    result=dict(status='FIRST_PHYSICAL_MINOR7_8_LITERAL_ORDINARY_ORIGINAL588_EXCLUSION_LEAN_PASS',
        started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=1,formal_source_hashes=pins,reproducer_source_hashes=tools,
        authenticated_prior_source_object_log_input_and_engine_hashes=support,
        inherited_cached_dependency_olean_hashes=cached,rebuilt_objects_and_logs=built,
        qualified_axioms=sorted(STD),exact_public_axiom_gates={n:sorted(a) for n,a in parsed.items()},
        new_native_premises=0,original_selected_slots=12,original_coefficient_source_coordinates=588,
        full_restricted_tensor_coefficients=256,all_eight_opposite_factor_coordinates_retained=True,
        one_literal_physical_minor_certificate_kernel_checked=True,
        exact_case=metadata["case"],exact_orientation=metadata["orientation"],
        exact_leaf=metadata["leaf"],exact_modes=metadata["modes"],
        stages=metadata["stages"],ordinary_physical_minors=metadata["minors"],
        physical_original588_readouts=metadata["readouts"],
        actual256target_equality_inherited_from_first_linear=True,
        displayed_original_profiles_full_domains_and256coefficient_equations_explicit=True,
        arbitrary_literal_factor_profiles_full_bases_and_target_bits_covered=True,
        no_per_case_field_coefficient_check_assumed=True,
        remaining_actual_normalization_and_domain_coverage_explicit=True,
        actual_selected_profile_normalization_and_static_minor_cover_proved=False,
        actual_SEM12_point7_8_exclusion_proved=False,solver_calls=0,production_changed=False,
        global_rank_claim=None,extension_field_tensor_rank_claim=False)
    result_path.parent.mkdir(parents=True,exist_ok=True);result_path.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if not k.endswith('hashes') and k not in
        ['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))


if __name__=='__main__':main()
