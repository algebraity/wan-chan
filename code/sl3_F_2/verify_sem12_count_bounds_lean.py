"""Fresh conditional integer multiplicity bounds; no actual geometry claim."""
import argparse, importlib.util, json, os, re, subprocess, time
from itertools import product
from pathlib import Path
from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, closure, sha, utc

NAME = 'semisimple_minimal12_point6_count_cover18'
REL = Path('lean/sl3_F_2') / NAME
DATA = ROOT / 'proofs/sl3_F_2/semisimple_minimal12_rank7_count_diagnostic18/data.json'
EXPECTED = {'propext', 'Quot.sound'}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    ap.add_argument('--result', type=Path, required=True)
    ap.add_argument('--cpu', type=int, default=55)
    args = ap.parse_args()
    output, result_path = ROOT / args.output, ROOT / args.result
    lib = output / 'lib'
    assert not lib.exists(), 'Fresh isolated output required'
    assert not result_path.exists(), 'Preserve frozen receipt'
    assert sha(DATA) == '959685faf8bc07b68ae683a45513329dddfc07777834ebfa4f433bb19c8bf7a7'
    data = json.loads(DATA.read_text())
    inputs = {str(DATA.relative_to(ROOT)):sha(DATA)} | data['dependencies']
    for p,h in inputs.items():
        assert sha(ROOT/p) == h,p
    exporter = ROOT / 'code/sl3_F_2/generate_sem12_count_bounds_lean.py'
    spec = importlib.util.spec_from_file_location('count_bounds_export', exporter)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    exports = module.export()
    byte_exports = {}
    for name,content in exports.items():
        p = ROOT/REL/name
        assert p.read_bytes() == content.encode(),p
        byte_exports[str(p.relative_to(ROOT))] = sha(p)
    source = ROOT/REL/'NatBounds.lean'
    pins = closure(source)
    tools = {str(p.relative_to(ROOT)):sha(p) for p in
        [Path(__file__),exporter,ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
    target = lib/REL.relative_to('lean')/'NatBounds.olean'
    target.parent.mkdir(parents=True)
    cache = ROOT/'lean/.lake/build/lib/lean'
    paths = [lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted(
        (MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    start,tick = utc(),time.monotonic()
    cp = subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-o',str(target),str(source)],
        cwd=ROOT,env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),text=True,capture_output=True)
    text = cp.stdout+cp.stderr
    log = output/'NatBounds.log'
    log.write_text(text)
    assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-20000:]
    gates = {n:{x.strip() for x in raw.split(',')} for n,raw in re.findall(
        r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
    assert gates == {'Sl3Rank.Sem12CountCover.'+n:EXPECTED for n in
                     ['pencil_counts_small','necessary_counts_small']},gates
    for table in [pins,tools,inputs,byte_exports]:
        for p,h in table.items():
            assert sha(ROOT/p)==h,p
    for name,content in module.export().items():
        assert (ROOT/REL/name).read_bytes()==content.encode(),name
    odd_caps=[module.CAPS[q-1] for q in range(1,16) if q&4]
    even_caps=[module.CAPS[q-1] for q in range(1,16) if not q&4]
    odd=sum(sum(v)==6 for v in product(*(range(c+1) for c in odd_caps)))
    even=sum(sum(v)==6 for v in product(*(range(c+1) for c in even_caps)))
    assert (odd,even,odd*even)==(483,131,63273)
    result = dict(status='CONDITIONAL_PENCIL_COUNTS_FORCE_ALL15_SMALL_MULTIPLICITIES_LEAN_PASS',
        started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
        fresh_sources_compiled=1,formal_source_hashes=pins,reproducer_source_hashes=tools,
        reviewed_input_hashes=inputs,byte_checked_generated_export_hashes=byte_exports,
        rebuilt_objects_and_logs={str(source.relative_to(ROOT)):dict(
            olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),
            log_path=str(log.relative_to(ROOT)),log_sha256=sha(log))},
        qualified_axioms=sorted(EXPECTED),exact_public_axiom_gates={n:sorted(a) for n,a in gates.items()},
        new_native_premises=0,multiplicity_caps_by_nonzero_covector_1_to15=module.CAPS,
        own6_and_other6_totals_and_35_exact_pencil_inequalities_are_explicit_premises=True,
        point_floors_and_FLAG_five_premise_not_needed_for_caps=True,
        no_multiplicity_bound_assumed=True,LP_oracle_or_numerical_certificate_premise=False,
        conditional_bounded_composition_counts_python_calibration=[odd,even,odd*even],
        finite_composition_cover_proved_in_Lean=False,actual_decomposition_to_count_premises_proved=False,
        actual_count853_or268_cover_proved=False,actual_selected_profile_normalization_proved=False,
        actual_whole_SEM12_point6_exclusion_proved=False,solver_calls=0,production_changed=False,
        global_rank_claim=None,extension_field_tensor_rank_claim=False)
    result_path.parent.mkdir(parents=True,exist_ok=True)
    result_path.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if not k.endswith('hashes') and k not in
                     ['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))


if __name__=='__main__':
    main()
