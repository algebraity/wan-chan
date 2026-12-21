"""Fresh complete bounded count-input enumeration; actual geometry separate."""
import argparse, json, os, re, subprocess, time
from pathlib import Path
from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

NAME = 'semisimple_minimal12_point6_count_cover18'
REL = Path('lean/sl3_F_2') / NAME
PREFIX = 'Sl3Rank.Sem12CountCover.'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    ap.add_argument('--result', type=Path, required=True)
    ap.add_argument('--cpu', type=int, default=55)
    args = ap.parse_args()
    output,result_path = ROOT/args.output,ROOT/args.result
    lib = output/'lib'
    assert not lib.exists(),'Fresh isolated output required'
    assert not result_path.exists(),'Preserve frozen receipt'
    prior_path = ROOT/REL/'bounds_verification.json'
    assert sha(prior_path)=='d67b6032a7bea817638c20398cc98bc9cf735d58149b4b14daf188bde510b15a'
    prior = json.loads(prior_path.read_text())
    assert prior['status'].endswith('LEAN_PASS') and prior['new_native_premises']==0
    support = {str(prior_path.relative_to(ROOT)):sha(prior_path)}
    for table in ['formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes',
                  'byte_checked_generated_export_hashes']:
        for p,h in prior[table].items():
            if p in support:assert support[p]==h,p
            support[p]=h
    assert len(prior['rebuilt_objects_and_logs'])==1
    prior_source,item = next(iter(prior['rebuilt_objects_and_logs'].items()))
    support[item['olean_path']]=item['olean_sha256']
    support[item['log_path']]=item['log_sha256']
    for p,h in support.items():assert sha(ROOT/p)==h,p
    source = ROOT/REL/'BoundedCompositions.lean'
    pins = closure(source)
    for p,h in pins.items():
        if p in support:assert support[p]==h,p
    tool_pins = {str(p.relative_to(ROOT)):sha(p) for p in
                 [Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
    private = lib/'sl3_F_2'/NAME
    private.mkdir(parents=True)
    (private/'NatBounds.olean').symlink_to(ROOT/item['olean_path'])
    target = private/'BoundedCompositions.olean'
    paths = [lib,ROOT/'lean/.lake/build/lib/lean',MATHLIB/'.lake/build/lib/lean']+sorted(
        (MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    start,tick = utc(),time.monotonic()
    cp = subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-o',str(target),str(source)],
        cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),text=True,capture_output=True)
    text = cp.stdout+cp.stderr
    log = output/'BoundedCompositions.log'
    log.write_text(text)
    assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-20000:]
    parsed = {n:{x.strip() for x in raw.split(',')} for n,raw in re.findall(
        r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
    for n in re.findall(r"'([^']+)' does not depend on any axioms",text):
        assert n not in parsed
        parsed[n]=set()
    expected = {PREFIX+n:STD for n in ['boundedCompositions_complete','join_odd_even',
                                      'necessary_counts_bounded_cover']}
    expected[PREFIX+'necessary_counts_fit']={'propext','Quot.sound'}
    expected[PREFIX+'bounded_composition_sizes']=set()
    assert parsed==expected,parsed
    for table in [pins,support,tool_pins]:
        for p,h in table.items():assert sha(ROOT/p)==h,p
    result = dict(status='COMPLETE_CONDITIONAL_63273_BOUNDED_COMPOSITION_INPUT_COVER_LEAN_PASS',
        started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=1,formal_source_hashes=pins,reproducer_source_hashes=tool_pins,
        authenticated_prior_source_object_log_input_and_engine_hashes=support,
        rebuilt_objects_and_logs={str(source.relative_to(ROOT)):dict(
            olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),
            log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))},
        qualified_axioms=sorted(STD),exact_public_axiom_gates={n:sorted(a) for n,a in parsed.items()},
        new_native_premises=0,generic_arbitrary_length_bounded_tuple_completeness_proved=True,
        original_count_tuple_reconstruction_proved=True,
        all_conditional_count_vectors_covered_by_bounded_composition_pairs=True,
        exact_odd_composition_list_length=483,exact_even_composition_list_length=131,
        complete_candidate_pair_list_length=63273,
        composition_list_lengths_have_no_axioms=True,
        no_multiplicity_bound_or_enumeration_oracle_assumed=True,
        actual_decomposition_to_count_premises_proved=False,actual_count853_or268_cover_proved=False,
        actual_selected_profile_normalization_proved=False,actual_whole_SEM12_point6_exclusion_proved=False,
        solver_calls=0,production_changed=False,global_rank_claim=None,
        extension_field_tensor_rank_claim=False)
    result_path.parent.mkdir(parents=True,exist_ok=True)
    result_path.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if not k.endswith('hashes') and k not in
        ['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))


if __name__=='__main__':
    main()
