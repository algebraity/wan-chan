"""Fresh same-histogram profile permutation and whole-original-family reindex."""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_point6_count_cover18'
REL=Path('lean/sl3_F_2')/NAME/'ProfilePermutation.lean'
PREFIX='Sl3Rank.Sl3.Sem12ProfileCounts.'


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--output',type=Path,required=True)
    ap.add_argument('--result',type=Path,required=True)
    ap.add_argument('--cpu',type=int,default=55)
    args=ap.parse_args()
    output,result_path=ROOT/args.output,ROOT/args.result
    lib=output/'lib'
    assert not lib.exists(),'Fresh isolated output required'
    assert not result_path.exists(),'Preserve frozen receipt'
    prior_path=ROOT/'lean/sl3_F_2'/NAME/'histogram_verification.json'
    assert sha(prior_path)=='9c8ebb154cbd618786af59c44c6e9bd5510c3e73f3ea0429f670a0c7eb6ab450'
    prior=json.loads(prior_path.read_text())
    support={str(prior_path.relative_to(ROOT)):sha(prior_path)}
    for key in ['formal_source_hashes','reproducer_source_hashes',
                'inherited_cached_dependency_olean_hashes']:
        support.update(prior[key])
    objects={}
    for source,item in prior['rebuilt_objects_and_logs'].items():
        objects[source]=item['olean_path']
        support[item['olean_path']]=item['olean_sha256']
        support[item['log_path']]=item['log_sha256']
    for p,h in support.items():assert sha(ROOT/p)==h,p
    pins=closure(ROOT/REL)
    tools={str(p.relative_to(ROOT)):sha(p) for p in
           [Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
    cache=ROOT/'lean/.lake/build/lib/lean'
    cached={}
    for p in pins:
        if p==str(REL) or p in objects:continue
        obj=cache/Path(p).relative_to('lean').with_suffix('.olean')
        assert obj.is_file(),obj
        cached[str(obj.relative_to(ROOT))]=sha(obj)
    target=lib/REL.relative_to('lean').with_suffix('.olean')
    target.parent.mkdir(parents=True)
    for source,obj in objects.items():
        (target.parent/Path(source).with_suffix('.olean').name).symlink_to(ROOT/obj)
    for p in (cache/'sl3_F_2').iterdir():
        dest=lib/'sl3_F_2'/p.name
        if not dest.exists():dest.symlink_to(p)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted(
        (MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    start,tick=utc(),time.monotonic()
    cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-o',str(target),str(ROOT/REL)],
        cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),text=True,capture_output=True)
    text=cp.stdout+cp.stderr
    log=output/'ProfilePermutation.log'
    log.write_text(text)
    assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-20000:]
    parsed={n:{x.strip() for x in raw.split(',')} for n,raw in re.findall(
        r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
    names=['exists_profile_permutation','exists_original_profile_reindex']
    assert parsed=={PREFIX+n:STD for n in names},parsed
    for table in [pins,tools,cached,support]:
        for p,h in table.items():assert sha(ROOT/p)==h,p
    result=dict(status='ORIGINAL_PROFILE_HISTOGRAM_PERMUTATION_AND_FULL_FAMILY_REINDEX_LEAN_PASS',
        started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=1,formal_source_hashes=pins,reproducer_source_hashes=tools,
        inherited_cached_dependency_olean_hashes=cached,
        authenticated_prior_source_object_and_log_hashes=support,
        rebuilt_objects_and_logs={str(REL):dict(olean_path=str(target.relative_to(ROOT)),
            olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))},
        qualified_axioms=sorted(STD),exact_public_axiom_gates={n:sorted(a) for n,a in parsed.items()},
        new_native_premises=0,original_selected_slots=12,nonzero_four_bit_types=15,
        equal_multiplicities_give_one_selected_original_slot_permutation=True,
        selected_permutation_extends_to_whole_original_factor_family=True,
        all_three_full_factor_families_reindexed_together=True,
        every_original_outside_slot_fixed_pointwise=True,
        actual_tensor_evaluation_preserved=True,
        arbitrary_original_length_repeated_factors_and_full_middle_lifts_retained=True,
        nonselected_original_middle_factors_annihilating_four_space_explicit=True,
        actual_canonical_point_pencil_FLAG_count_conditions_supplied=False,
        actual_selected_profile40_normalization_proved=False,actual_physical_transport_proved=False,
        actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,
        global_rank_claim=None,extension_field_tensor_rank_claim=False)
    result_path.parent.mkdir(parents=True,exist_ok=True)
    result_path.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if not k.endswith('hashes') and k not in
        ['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))


if __name__=='__main__':main()
