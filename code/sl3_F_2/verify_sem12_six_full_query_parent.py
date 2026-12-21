"""Root replay of the frozen full SEM12 point-six necessary encoder.

The mathematical coverage argument is reviewed separately. Historical receipts
are preserved byte for byte; no solver, proof holder or production state changes.
"""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import time

from ram_cdcl import REPO, utc

BASE = REPO/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18'
PINS = {
    'query.py': 'c19d92e231389e45dc1c5ac28c5fa533f9293f1d992757ed653f7a501725e20e',
    'input.json': 'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44',
    'verify.py': '34f53e6ef8eea26acfa3f2f6ece897a3dd406cea7da9c52583cff529afbc468c',
    'instance_manifest.json': 'ad60c548771ff957e08412c269a511eaed8479b98c9e6e84cb1c290bf2923148',
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def physical_tensor(terms):
    value = 0
    for a, b, c in terms:
        for i in range(8):
            if a >> i & 1:
                for j in range(8):
                    if b >> j & 1:
                        value ^= c << (64*i+8*j)
    return value


def semantic(value):
    if isinstance(value, dict):
        return {k: semantic(v) for k, v in value.items() if k != 'seconds'}
    if isinstance(value, list):
        return [semantic(v) for v in value]
    return value


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--peer-sha', required=True)
    args = parser.parse_args()
    pins = dict(PINS, **{'independent_audit.py': args.peer_sha})
    for name, digest in pins.items():
        assert sha(BASE/name) == digest, name
    original = {p: p.read_bytes() for p in BASE.glob('*.json')}
    primary = json.loads(original[BASE/'verification.json'])
    peer = json.loads(original[BASE/'independent_audit.json'])
    assert primary['status'] == 'COMPLETE_FULL18_SEM12_POINT6_QUERY_COVER_AND_CONTROLS_PASS'
    assert peer['status'] == 'INDEPENDENT_FULL512_SEM12_POINT6_ENCODER_PASS'
    assert peer['audit_source_sha256'] == args.peer_sha
    assert primary['complete_cases'] == peer['all_factor_layouts_checked'] == 29160
    assert peer['ordered_complete_netlists_checked'] == 729
    assert peer['all268_profiles_used_not183_rank7_filter'] is True
    assert peer['independent_opposite_full_lifts'] is True
    started, tick = utc(), time.monotonic()
    try:
        replay = subprocess.run(['taskset', '-c', '18', sys.executable, '-B', str(BASE/'verify.py')],
            cwd=REPO, capture_output=True, text=True, timeout=60)
        assert replay.returncode == 0, (replay.stdout, replay.stderr)
        replay_primary = json.loads(replay.stdout)
        assert semantic(replay_primary) == semantic(primary)
        assert (BASE/'instance_manifest.json').read_bytes() == original[BASE/'instance_manifest.json']
        for p, body in original.items():
            if p.read_bytes() != body:
                p.write_bytes(body)
        manifest = json.loads(original[BASE/'instance_manifest.json'])['all29160_actual_instances']
        for record in peer['sample_actual_instance_hashes']:
            index = record['rep']*729 + record['A']*27 + record['C']
            assert manifest[index]['cnf_sha256'] == record['cnf_sha256']
        spec = importlib.util.spec_from_file_location('root_full_sem_query', BASE/'query.py')
        query = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(query)
        data = json.loads(original[BASE/'input.json'])
        choices = data['coupled_line_opposite_span_choices27']
        samples, clause_checks = [], 0
        for rep in (0, 1, 2):
            for ai, ci in ((0, 0), (0, 1), (0, 5), (0, 10)):
                a, c = choices[ai], choices[ci]
                q = query.encode_case(rep, a['line_W4'], a['y'], c['line_W4'], c['y'])
                expected = manifest[rep*729+ai*27+ci]
                assert q.target_is_actual and q.cnf_hash() == expected['cnf_sha256']
                assert q.nvars == expected['variables'] and len(q.clauses) == expected['clauses']
                for mode in ('zero', 'ones', 'mixed'):
                    bits = (0 if mode == 'zero' else (1 << 276)-1 if mode == 'ones' else
                        int.from_bytes(hashlib.sha512(f'root-{rep}-{ai}-{ci}'.encode()).digest(), 'little') & ((1 << 276)-1))
                    model = q.intended_model(bits)
                    terms = []
                    for term in q.factor_layout:
                        factors = []
                        for factor in term:
                            value = factor['offset8']
                            for basis, var in zip(factor['basis'], factor['variables']):
                                if model[var]:
                                    value ^= basis
                            factors.append(value)
                        terms.append(tuple(factors))
                    target = physical_tensor(terms)
                    synthetic = query.retarget(q, target)
                    decoded = query.verify_model(synthetic, model, include_hash=False)
                    assert decoded['terms'] == terms and not decoded['target_is_actual']
                    val = lambda literal: model[abs(literal)] == (literal > 0)
                    assert any(not any(val(l) for l in cs) for cs in query.retarget(q, target ^ 1).clauses)
                    clause_checks += len(synthetic.clauses)
                samples.append(dict(rep=rep, A=ai, C=ci, variables=q.nvars,
                    clauses=len(q.clauses), cnf_sha256=q.cnf_hash()))
        generic, model = query.generic_tau19_control()
        decoded = query.verify_model(generic, model)
        assert len(decoded['terms']) == 19 and physical_tensor(decoded['terms']) == data['actual_tau512']
        for name, digest in pins.items():
            assert sha(BASE/name) == digest, name
        assert all(p.read_bytes() == body for p, body in original.items())
        report = dict(status='FULL512_NECESSARY_ENCODER_INDEPENDENT_AND_ROOT_REPLAY_PASS_LEAN_PENDING',
            started_utc=started, stopped_utc=utc(), elapsed_s=round(time.monotonic()-tick, 6),
            pins=pins, mathematical_coverage_argument_read_and_reviewed=True,
            all_original_full_factor_lifts_retained=True, selected_J_free_lifts=48,
            factor_coordinates=276, actual_tensor_equations=512,
            complete_parameter_branches=29160, independent_actual_manifest_hashes_compared=729,
            primary_synthetic_models=58320, primary_control_clauses=primary['CNF_clauses_checked'],
            root_synthetic_models=36, root_control_clauses=clause_checks, root_target_flip_controls=36,
            root_selected_instances=samples, actual19_generic_control=True,
            actual18_branch_control_claim=False, all268_broad_profiles_retained=True,
            full_selected_rank8_preserved=True, requires_analytic_noFLAG5_for_count_cover=True,
            primary_receipt_sha256=hashlib.sha256(original[BASE/'verification.json']).hexdigest(),
            independent_receipt_sha256=hashlib.sha256(original[BASE/'independent_audit.json']).hexdigest(),
            root_reproducer_sha256=sha(Path(__file__)), frozen_receipts_preserved=True,
            solver_calls=0, formal_coverage_pending=True, production_admitted=False, global_rank_claim=None)
        dest = REPO/'results/sl3_F_2/semisimple_minimal12_six_completion_query18'
        dest.mkdir(exist_ok=True)
        (dest/'parent_preparation_audit.json').write_text(json.dumps(report, indent=2)+'\n')
        print(json.dumps({k:v for k,v in report.items() if k != 'root_selected_instances'}, indent=2))
    finally:
        for p, body in original.items():
            if p.read_bytes() != body:
                p.write_bytes(body)


if __name__ == '__main__':
    main()
