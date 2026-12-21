"""Fresh selected-original-slot extension over an authenticated fresh context build.

Run verify_p3h4_physical_contexts_lean.py first. The eight objects it freshly
rebuilt are pinned and imported here; only Selection and OriginalSlots are
newly compiled. No full normal-form coverage or global rank claim follows.
"""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import time

from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc
from verify_p3h4_physical_contexts_lean import NAME, REL, MODULES, BASE, PREFIX

STATUS = 'ACTUAL_P3H4_144_PHYSICAL_PENCIL_CONTEXTS_SCOPED_ORIGINAL_FACTOR_IMPLICATION_LEAN_PASS'


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--contexts-build', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--result', type=Path, required=True)
    parser.add_argument('--cpu', type=int, default=57)
    args = parser.parse_args()
    build = ROOT/args.contexts_build
    frozen = ROOT/REL/'physical_context_verification.json'
    primary = json.loads(frozen.read_text())
    fresh = json.loads((build/'verification.json').read_text())
    assert primary['status'] == fresh['status'] == STATUS
    for field in ['formal_source_hashes', 'reproducer_source_hashes', 'qualified_axioms',
                  'exact_public_axiom_gates', 'reviewed_input_hashes']:
        assert fresh[field] == primary[field], field
    assert len(fresh['records']) == len(MODULES) == 8
    objects = {}
    for record in fresh['records']:
        module = Path(record['source']).stem
        assert module in MODULES
        assert sha(ROOT/record['source']) == record['source_sha256']
        obj = build/'lib/sl3_F_2'/NAME/(module+'.olean')
        log = build/(module+'.log')
        assert obj.is_file() and not obj.is_symlink()
        assert sha(obj) == record['rebuilt_olean_sha256']
        assert sha(log) == record['compile_log_sha256']
        objects[module] = obj
    assert set(objects) == set(MODULES)
    output = ROOT/args.output
    output.mkdir(parents=True, exist_ok=True)
    assert not (output/'lib').exists(), 'Fresh extension library required'
    sources = [ROOT/REL/(n+'.lean') for n in ['Selection', 'OriginalSlots']]
    pins = closure(sources[-1])
    tools = [Path(__file__), ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',
             ROOT/'code/sl3_F_2/verify_p3h4_physical_contexts_lean.py',
             ROOT/'code/sl3_F_2/generate_p3h4_pencil_contexts_lean.py']
    tool_pins = {str(p.relative_to(ROOT)): sha(p) for p in tools}
    inputs = {str(frozen.relative_to(ROOT)):sha(frozen),
              str((build/'verification.json').relative_to(ROOT)):sha(build/'verification.json')}
    inputs.update(primary['reviewed_input_hashes'])
    for table in [primary['formal_source_hashes'], primary['inherited_cached_dependency_olean_hashes'],
                  primary['reproducer_source_hashes'], inputs]:
        for key, expected in table.items():
            assert sha(ROOT/key) == expected, key
    cache = ROOT/'lean/.lake/build/lib/lean'
    lib = output/'lib'
    lib.mkdir()
    for p in cache.iterdir():
        if p.name != 'sl3_F_2':
            (lib/p.name).symlink_to(p, target_is_directory=p.is_dir())
    package = lib/'sl3_F_2'
    package.mkdir()
    for p in (cache/'sl3_F_2').iterdir():
        if p.name != NAME:
            (package/p.name).symlink_to(p, target_is_directory=p.is_dir())
    local = package/NAME
    local.mkdir()
    for module, obj in objects.items():
        (local/(module+'.olean')).symlink_to(obj)
    paths = [lib, cache, MATHLIB/'.lake/build/lib/lean']
    paths += sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, LEAN_PATH=':'.join(map(str, paths)))
    start = utc()
    tick = time.monotonic()
    records = []
    gates = {}
    for source in sources:
        began = time.monotonic()
        target = local/(source.stem+'.olean')
        cp = subprocess.run(['taskset', '-c', str(args.cpu), str(LEAN), '-o', str(target), str(source)],
                            cwd=ROOT, env=env, capture_output=True, text=True)
        text = cp.stdout+cp.stderr
        log = output/(source.stem+'.log')
        log.write_text(text)
        assert cp.returncode == 0 and 'error:' not in text and 'sorryAx' not in text, text[-10000:]
        parsed = {name: {x.strip() for x in raw.split(',')} for name, raw in
                  re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", text, re.S)}
        assert parsed and all(values in [STD, BASE] for values in parsed.values()), parsed
        if source.stem == 'Selection':
            assert len(parsed) == 2 and all(values == STD for values in parsed.values())
        else:
            assert parsed[PREFIX+'dot_zero_on_recorded_plane'] == STD
            assert parsed[PREFIX+'original_slots_physical_context_impossible'] == BASE
        gates.update({k: sorted(v) for k,v in parsed.items()})
        records.append(dict(source=str(source.relative_to(ROOT)), source_sha256=sha(source),
                            seconds=time.monotonic()-began, rebuilt_olean_sha256=sha(target),
                            compile_log_sha256=sha(log)))
        print(source.stem, 'PASS', records[-1]['seconds'], flush=True)
    for table in [pins, tool_pins, inputs, primary['inherited_cached_dependency_olean_hashes']]:
        for key, expected in table.items():
            assert sha(ROOT/key) == expected, key
    for record in fresh['records']:
        assert sha(objects[Path(record['source']).stem]) == record['rebuilt_olean_sha256']
    result = dict(status='ACTUAL_P3H4_144_CONTEXTS_ORIGINAL_FULL_SLOT_CONDITIONAL_OBSTRUCTION_LEAN_PASS',
                  started_utc=start, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
                  records=records, formal_source_hashes=pins, reproducer_source_hashes=tool_pins,
                  input_hashes=inputs, authenticated_fresh_context_receipt=str((build/'verification.json').relative_to(ROOT)),
                  inherited_eight_fresh_objects={k:sha(v) for k,v in objects.items()},
                  qualified_axioms=sorted(BASE), exact_public_axiom_gates=gates,
                  physical_contexts=144, new_native_premises=0,
                  public_theorem=PREFIX+'original_slots_physical_context_impossible',
                  actual_pencil_constructed_from_full_original_slots=True,
                  actual_pencil_rank8_two_radicals_and_positive_coefficient_kernel_checked=True,
                  original_full_first_factor_plane_annihilation_proved=True,
                  original_slot_count_to_point_weight_and_tight_contradiction_proved=True,
                  explicit_remaining_hypotheses=[
                      'D.eval=tau with arbitrary original full factors',
                      'a context index among the 144 physical S/v/T records',
                      'an injective map of nine original slots',
                      'outside original first factors vanish on both actual T directions',
                      'the selected original middle word at 64 is nonzero',
                      'every outside original A lies in the recorded S plane or original B(64)=0',
                      'at most three outside original B(64) evaluations are one',
                      'some original slot has B(64)=C(64)=1'],
                  complete_original_normal_form_to_context_and_hypotheses_formalized=False,
                  complete_actual_P3H4_obstruction_formalized=False,
                  production_changed=False, extension_field_formalization=False, global_rank_claim=None)
    destination = ROOT/args.result
    destination.parent.mkdir(parents=True, exist_ok=True)
    assert not destination.exists(), 'Preserve existing frozen receipt'
    destination.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in
                    ['records', 'formal_source_hashes', 'exact_public_axiom_gates', 'qualified_axioms']}, indent=2))


if __name__ == '__main__':
    main()
