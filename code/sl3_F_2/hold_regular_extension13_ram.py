"""Test the24 extension cases and retain only verified negative proofs in RAM."""
import argparse
import hashlib
import json
import os
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import regular_plane_extension13_query as query
from ram_capture import solve_cnf_capture
from ram_cdcl import REPO, utc


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out', required=True)
    p.add_argument('--release', required=True)
    p.add_argument('--cpus', default='18,19,22,23,26,28,29,30')
    p.add_argument('--seconds', type=float, default=180)
    a = p.parse_args()
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    release = Path(a.release)
    assert not release.exists()
    source = REPO/'proofs/sl3_F_2/regular_plane_extension13_query/input.json'
    data = json.loads(source.read_text())
    assert hashlib.sha256(Path(query.__file__).read_bytes()).hexdigest() == data['encoder_sha256']
    for name, digest in data['dependencies_sha256'].items():
        assert hashlib.sha256((REPO/name).read_bytes()).hexdigest() == digest, name
    jobs = []
    for record, case in enumerate(data['cases']):
        enc, factors, colors, target, alpha, meta = query.build(case['extension_index'], case['counts'])
        assert target == case['adapted_targets']
        dimacs = (f'p cnf {enc.n} {len(enc.clauses)}\n' +
                  ''.join(' '.join(map(str, c))+' 0\n' for c in enc.clauses)).encode()
        assert hashlib.sha256(dimacs).hexdigest() == case['cnf_sha256']
        jobs.append((record, case, enc, factors, colors, target, alpha, meta))
    assert len(jobs) == 24
    cpus = [int(c) for c in a.cpus.split(',')]
    assert cpus and len(set(cpus)) == len(cpus)
    lock = threading.Lock()
    held = []
    state = dict(status='RUNNING', holder_pid=os.getpid(), started_utc=utc(),
                 jobs=24, completed=0, seconds_per_case=a.seconds,
                 release_file=str(release), proof_storage='anonymous pipes and memfds; no disk histories',
                 input_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),
                 encoder_sha256=data['encoder_sha256'],
                 capture_source_sha256=hashlib.sha256((REPO/'code/sl3_F_2/ram_capture.py').read_bytes()).hexdigest(),
                 driver_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                 global_rank_claim=None, formal_coverage_status='PENDING')

    def save():
        temp = out/'status.json.next'
        temp.write_text(json.dumps(state, indent=2)+'\n')
        os.replace(temp, out/'status.json')

    save()
    print(json.dumps(state), flush=True)

    def work(job):
        record, case, enc, factors, colors, target, alpha, meta = job
        with lock:
            cpu = cpus.pop()
        result_path = out/f'record{record:02}.json'
        result = dict(meta, record=record, case_index=case['case_index'],
                      status='RUNNING', cpu=cpu, global_rank_claim=None)

        def started(metadata):
            result.update(metadata)
            result_path.write_text(json.dumps(result, indent=2)+'\n')

        try:
            r = solve_cnf_capture(enc.n, enc.clauses, timeout=a.seconds, cpu=cpu,
                                  on_started=started, validate_sat=True)
            assert r['cnf_sha256'] == case['cnf_sha256']
            model = r.pop('model', None)
            r.pop('solver_output', None)
            if r['status'] == 'SAT_CNF_VERIFIED':
                terms, bits = query.decode(model, factors, alpha)
                assert query.verify(terms, colors, bits, target)
                candidate = dict(record=record, metadata=meta, colors=colors,
                                 adapted_opposite_factors=terms, first_extension_bits=bits,
                                 actual_restricted_coefficients_checked=192,
                                 full_bracket_decomposition=False)
                (out/f'candidate{record:02}.json').write_text(json.dumps(candidate, indent=2)+'\n')
                r.update(status='SAT_ACTUAL_EXTENSION_RELAXATION_VERIFIED',
                         actual_restricted_coefficients_checked=192,
                         full_bracket_decomposition=False)
            result.update(r)
            result_path.write_text(json.dumps(result, indent=2)+'\n')
            with lock:
                if 'proof_fd' in r:
                    held.append(r['proof_fd'])
                state['completed'] += 1
                state['observed_utc'] = utc()
                save()
            print(json.dumps({k: result.get(k) for k in
                  ('record', 'extension_index', 'case_index', 'status', 'elapsed_s',
                   'variables', 'clauses', 'proof_bytes', 'stopped_utc')}), flush=True)
            return result
        finally:
            with lock:
                cpus.append(cpu)

    try:
        with ThreadPoolExecutor(max_workers=len(cpus)) as pool:
            results = list(pool.map(work, jobs))
        all_negative = all(r['status'] == 'UNSAT_VERIFIED' for r in results)
        state.update(status='ALL24_RAM_REFUTATIONS_READY_PENDING_COVERAGE' if all_negative
                     else 'CASES_COMPLETE_WITH_UNRESOLVED_OR_POSITIVE_CASES',
                     stopped_utc=utc(), retained_proofs=len(held),
                     proof_bytes=sum(r.get('proof_bytes', 0) for r in results))
        save()
        print(json.dumps(state), flush=True)
        if held:
            while not release.exists():
                time.sleep(1)
            state.update(status='RELEASED_AFTER_REVIEW', released_utc=utc())
            save()
    finally:
        for fd in held:
            os.close(fd)


if __name__ == '__main__':
    main()
