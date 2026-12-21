"""Fresh H4/G-span structural extension over ten authenticated fresh objects.

Run the physical-context and original-slot gates first. This derives the
selected nonzero G word and original H4 count/active-point requirements,
then composes them. Normal-form coverage remains an explicit separate gate.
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


def check_hashes(table):
    for key, expected in table.items():
        assert sha(ROOT/key) == expected, key


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--original-slots-build', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--result', type=Path, required=True)
    parser.add_argument('--cpu', type=int, default=57)
    args = parser.parse_args()
    original = ROOT/args.original_slots_build
    original_receipt = original/'verification.json'
    old = json.loads(original_receipt.read_text())
    frozen_original = ROOT/REL/'original_slots_verification.json'
    primary_original = json.loads(frozen_original.read_text())
    assert old['status'] == primary_original['status'] == 'ACTUAL_P3H4_144_CONTEXTS_ORIGINAL_FULL_SLOT_CONDITIONAL_OBSTRUCTION_LEAN_PASS'
    for field in ['formal_source_hashes', 'reproducer_source_hashes', 'qualified_axioms', 'exact_public_axiom_gates']:
        assert old[field] == primary_original[field], field
    check_hashes(old['input_hashes'])
    context_receipt = ROOT/old['authenticated_fresh_context_receipt']
    context = json.loads(context_receipt.read_text())
    frozen_context = ROOT/REL/'physical_context_verification.json'
    primary_context = json.loads(frozen_context.read_text())
    assert context['status'] == primary_context['status'] == 'ACTUAL_P3H4_144_PHYSICAL_PENCIL_CONTEXTS_SCOPED_ORIGINAL_FACTOR_IMPLICATION_LEAN_PASS'
    for field in ['formal_source_hashes', 'reproducer_source_hashes', 'qualified_axioms', 'exact_public_axiom_gates', 'reviewed_input_hashes']:
        assert context[field] == primary_context[field], field
    objects = {}
    for receipt, build in [(context,context_receipt.parent), (old,original)]:
        for record in receipt['records']:
            module = Path(record['source']).stem
            obj = build/'lib/sl3_F_2'/NAME/(module+'.olean')
            assert obj.is_file() and not obj.is_symlink()
            assert sha(obj) == record['rebuilt_olean_sha256']
            assert sha(build/(module+'.log')) == record['compile_log_sha256']
            assert sha(ROOT/record['source']) == record['source_sha256']
            objects[module] = obj
    assert set(objects) == set(MODULES+['Selection','OriginalSlots'])
    for name, expected in old['inherited_eight_fresh_objects'].items():
        assert sha(objects[name]) == expected
    for receipt in [old,context]:
        check_hashes(receipt['formal_source_hashes'])
        check_hashes(receipt['reproducer_source_hashes'])
    check_hashes(context['inherited_cached_dependency_olean_hashes'])
    output = ROOT/args.output
    output.mkdir(parents=True, exist_ok=True)
    assert not (output/'lib').exists(), 'Fresh structural extension library required'
    sources = [ROOT/REL/(n+'.lean') for n in ['HWords','GWord','PreciseInterface']]
    pins = closure(sources[-1])
    tools = [Path(__file__), ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',
             ROOT/'code/sl3_F_2/verify_p3h4_physical_contexts_lean.py',
             ROOT/'code/sl3_F_2/verify_p3h4_original_slots_lean.py',
             ROOT/'code/sl3_F_2/generate_p3h4_pencil_contexts_lean.py']
    tool_pins = {str(p.relative_to(ROOT)):sha(p) for p in tools}
    input_pins = {str(p.relative_to(ROOT)):sha(p) for p in
                  [original_receipt,context_receipt,frozen_original,frozen_context]}
    input_pins.update(context['reviewed_input_hashes'])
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
    for name, obj in objects.items():
        (local/(name+'.olean')).symlink_to(obj)
    cached_objects = {}
    own = {str((REL/(name+'.lean'))) for name in list(objects)+['HWords','GWord','PreciseInterface']}
    for key in pins:
        if key in own:
            continue
        obj = cache/Path(key).relative_to('lean').with_suffix('.olean')
        if obj.is_file():
            cached_objects[str(obj.relative_to(ROOT))] = sha(obj)
    paths = [lib, cache, MATHLIB/'.lake/build/lib/lean']
    paths += sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, LEAN_PATH=':'.join(map(str,paths)))
    start = utc()
    tick = time.monotonic()
    records = []
    gates = {}
    for source in sources:
        began = time.monotonic()
        target = local/(source.stem+'.olean')
        cp = subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-o',str(target),str(source)],
                            cwd=ROOT,env=env,capture_output=True,text=True)
        text = cp.stdout+cp.stderr
        log = output/(source.stem+'.log')
        log.write_text(text)
        assert cp.returncode == 0 and 'error:' not in text and 'sorryAx' not in text,text[-10000:]
        parsed = {name:{x.strip() for x in raw.split(',')} for name,raw in
                  re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
        if source.stem in ['HWords','GWord']:
            assert len(parsed) == {'HWords':6,'GWord':2}[source.stem]
            assert all(values == STD for values in parsed.values()),parsed
        else:
            assert parsed == {PREFIX+'structural_original_G_only_pencil_impossible':BASE},parsed
        gates.update({k:sorted(v) for k,v in parsed.items()})
        records.append(dict(source=str(source.relative_to(ROOT)),source_sha256=sha(source),
                            seconds=time.monotonic()-began,rebuilt_olean_sha256=sha(target),
                            compile_log_sha256=sha(log)))
        print(source.stem,'PASS',records[-1]['seconds'],flush=True)
    for table in [pins,tool_pins,input_pins,cached_objects]:
        check_hashes(table)
    for receipt in [old,context]:
        for record in receipt['records']:
            assert sha(objects[Path(record['source']).stem]) == record['rebuilt_olean_sha256']
    result = dict(status='ACTUAL_P3H4_144_CONTEXT_STRUCTURAL_ORIGINAL_H4_G9_PENCIL_OBSTRUCTION_LEAN_PASS',
                  started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
                  records=records,formal_source_hashes=pins,reproducer_source_hashes=tool_pins,
                  input_hashes=input_pins,inherited_cached_dependency_olean_hashes=cached_objects,
                  inherited_ten_fresh_objects={name:sha(obj) for name,obj in objects.items()},
                  exact_public_axiom_gates=gates,qualified_axioms=sorted(BASE),new_native_premises=0,
                  public_theorem=PREFIX+'structural_original_G_only_pencil_impossible',physical_contexts=144,
                  derived_inside_Lean=['actual G9 pencil and its rank-eight lower bound',
                      'both full common radical contractions',
                      'selected original C(v) nonzero from full positive coefficient',
                      'selected original B(x) nonzero from annihilator span using q=M_w(v)',
                      'full original H4 first-factor relation from tau(-,x,x)=0',
                      'H4 active count at most three from nonzero full first-column sum',
                      'outside original active count and active-diagonal witness',
                      'full coefficient, generic absorption, weight-one, and tight-point contradiction'],
                  remaining_structural_hypotheses=['actual full D.eval=tau',
                      'context index and injective original G9/H4 slot maps',
                      'outside G original first factors vanish on the physical two-plane',
                      'outside G original first factor lies in S or original B(x)=0',
                      'Ann(v) contained in full original B_G span',
                      'every original H third factor has value one at x',
                      'outside H original B(x)C(x)=0',
                      'original full H first-column sum nonzero and middle H-word nonzero',
                      'outside G active original middle slots lie in the H map'],
                  complete_original_normal_form_to_context_and_structural_hypotheses_formalized=False,
                  complete_actual_P3H4_obstruction_formalized=False,
                  production_changed=False,extension_field_formalization=False,global_rank_claim=None)
    destination = ROOT/args.result
    destination.parent.mkdir(parents=True,exist_ok=True)
    assert not destination.exists(),'Preserve existing frozen receipt'
    destination.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in
                    ['records','formal_source_hashes','qualified_axioms','exact_public_axiom_gates',
                     'inherited_ten_fresh_objects','inherited_cached_dependency_olean_hashes']},indent=2))


if __name__ == '__main__':
    main()
