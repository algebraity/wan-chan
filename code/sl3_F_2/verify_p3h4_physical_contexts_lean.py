"""Fresh-source audit of the scoped 144-context actual pencil implication.

This verifies all eight new modules, an exact deterministic context export,
and the exact existing 73-axiom baseline. It explicitly does not claim the
normal-form-to-hypotheses bridges or the entire P3/H4 case are formalized.
"""
import argparse
import importlib.util
import json
import os
from pathlib import Path
import re
import subprocess
import time

from verify_cartan_graph_lean import ROOT, LEAN, MATHLIB, STD, closure, sha, utc

NAME = 'semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18'
REL = Path('lean/sl3_F_2')/NAME
MODULES = ['MinimalPairs', 'ZeroSlices', 'Absorption', 'FullCoefficient',
           'ActualPencil', 'Contexts', 'PointContradiction', 'ScopedConditional']
BASE = STD | {f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1' for i in range(70)}
DATA = Path('proofs/sl3_F_2')/NAME/'data.json'
DATA_SHA = 'd65b7960c74ea7b005379abb009d040ba6fd6b040723e1dd6378844241c6c228'
PENCILS = Path('proofs/sl3_F_2/pencil_capacity18/data.json')
PENCILS_SHA = '478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788'
PREFIX = 'Sl3Rank.Sl3.P3H4Pencil.'


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--result', type=Path, required=True)
    parser.add_argument('--cpu', type=int, default=56)
    args = parser.parse_args()
    output = ROOT/args.output
    output.mkdir(parents=True, exist_ok=True)
    assert not (output/'lib').exists(), 'Fresh isolated library required'
    assert sha(ROOT/DATA) == DATA_SHA and sha(ROOT/PENCILS) == PENCILS_SHA
    sources = [ROOT/REL/(name+'.lean') for name in MODULES]
    pins = closure(sources[-1])
    tools = [Path(__file__), ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',
             ROOT/'code/sl3_F_2/generate_p3h4_pencil_contexts_lean.py']
    tool_pins = {str(p.relative_to(ROOT)): sha(p) for p in tools}
    spec = importlib.util.spec_from_file_location('physical_context_export', tools[-1])
    exporter = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(exporter)
    exported = exporter.export()
    assert exported.encode() == (ROOT/REL/'Contexts.lean').read_bytes(), 'Export byte mismatch'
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
    cached_objects = {}
    own = {str(p.relative_to(ROOT)) for p in sources}
    for key in pins:
        if key in own:
            continue
        obj = cache/Path(key).relative_to('lean').with_suffix('.olean')
        if obj.is_file():
            cached_objects[str(obj.relative_to(ROOT))] = sha(obj)
    paths = [lib, cache, MATHLIB/'.lake/build/lib/lean']
    paths += sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, LEAN_PATH=':'.join(map(str, paths)))
    started = utc()
    tick = time.monotonic()
    records = []
    all_gates = {}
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
        if source.stem not in ['ActualPencil', 'Contexts', 'ScopedConditional']:
            assert all(values == STD for values in parsed.values()), parsed
        if source.stem == 'ActualPencil':
            assert parsed[PREFIX+'actual_pencil_two_radicals'] == BASE
        if source.stem == 'Contexts':
            assert parsed[PREFIX+'contexts_ready'] == STD
            assert parsed[PREFIX+'context_pencil_two_radicals'] == BASE
        if source.stem == 'ScopedConditional':
            assert parsed[PREFIX+'physical_context_original_factor_contradiction'] == BASE
        all_gates.update({k: sorted(v) for k, v in parsed.items()})
        records.append(dict(source=str(source.relative_to(ROOT)), seconds=time.monotonic()-began,
                            source_sha256=sha(source), rebuilt_olean_sha256=sha(target),
                            compile_log_sha256=sha(log), public_axiom_gates=len(parsed)))
        print(source.stem, 'PASS', records[-1]['seconds'], flush=True)
    for table in [pins, tool_pins, cached_objects]:
        for key, expected in table.items():
            assert sha(ROOT/key) == expected, key
    assert sha(ROOT/DATA) == DATA_SHA and sha(ROOT/PENCILS) == PENCILS_SHA
    report = dict(status='ACTUAL_P3H4_144_PHYSICAL_PENCIL_CONTEXTS_SCOPED_ORIGINAL_FACTOR_IMPLICATION_LEAN_PASS',
                  started_utc=started, stopped_utc=utc(), elapsed_seconds=time.monotonic()-tick,
                  records=records, formal_source_hashes=pins, reproducer_source_hashes=tool_pins,
                  inherited_cached_dependency_olean_hashes=cached_objects,
                  reviewed_input_hashes={str(DATA): DATA_SHA, str(PENCILS): PENCILS_SHA},
                  qualified_axioms=sorted(BASE), exact_public_axiom_gates=all_gates,
                  new_native_premises=0, physical_contexts=144,
                  contexts_export_exact_byte_roundtrip=True,
                  actual_pencil_rank_eight_and_two_full_radicals_verified=True,
                  full_original_coefficient_positive_witness_verified=True,
                  original_selected_middle_third_factors_preserved=True,
                  original_outside_count_to_global_weight_bridge_verified=True,
                  actual_tight_point_final_contradiction_verified=True,
                  public_theorem=PREFIX+'physical_context_original_factor_contradiction',
                  explicit_remaining_hypotheses=[
                      'full original D.eval=tau',
                      'injective map g of nine original slots',
                      'E.eval is the actual recorded rank-eight pencil',
                      'E.b/E.c equal the full original B/C factors under g',
                      'the selected original middle word at 64 is nonzero',
                      'every outside slot has A(w)=0 or B(64)=0 at the recorded full coefficient',
                      'at most three outside original slots have B(64)=1',
                      'some original slot has B(64)=C(64)=1'],
                  complete_original_normal_form_to_hypotheses_bridges_formalized=False,
                  complete_actual_P3H4_obstruction_formalized=False,
                  production_changed=False, extension_field_formalization=False, global_rank_claim=None)
    result = ROOT/args.result
    result.parent.mkdir(parents=True, exist_ok=True)
    assert not result.exists(), 'Preserve existing frozen receipt'
    result.write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k not in
                     ['records', 'formal_source_hashes', 'inherited_cached_dependency_olean_hashes',
                      'exact_public_axiom_gates', 'qualified_axioms']}, indent=2))


if __name__ == '__main__':
    main()
