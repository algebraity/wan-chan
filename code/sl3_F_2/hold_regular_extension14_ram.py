"""Run the eighteen frozen tight-radical cases; retain negatives in RAM."""
import argparse
import hashlib
import json
import os
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import regular_extension14_fixed_query as query
from ram_capture import solve_cnf_capture
from ram_cdcl import REPO, utc


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', required=True)
    parser.add_argument('--release', required=True)
    parser.add_argument('--cpus', default='18,19,22,23,26,28,29,30')
    parser.add_argument('--seconds', type=float, default=180)
    parser.add_argument('--cases', default=','.join(map(str, range(18))))
    args = parser.parse_args()
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    release = Path(args.release)
    assert not release.exists()
    source = REPO/'proofs/sl3_F_2/regular_extension14_fixed_query/input.json'
    data = json.loads(source.read_text())
    assert hashlib.sha256(Path(query.__file__).read_bytes()).hexdigest() == data['encoder_sha256']
    for name, digest in data['dependencies_sha256'].items():
        assert hashlib.sha256((REPO/name).read_bytes()).hexdigest() == digest, name
    selected = [int(c) for c in args.cases.split(',')]
    assert selected and len(set(selected)) == len(selected)
    assert all(0 <= c < 18 for c in selected)
    jobs = []
    for case in data['cases']:
        if case['case_index'] not in selected:
            continue
        enc, factors, colors, target, parameters, metadata = query.build(case['case_index'])
        assert json.loads(json.dumps(metadata)) == {k:case[k] for k in metadata}
        assert target == data['actual_three_slice_targets']
        dimacs = (f'p cnf {enc.n} {len(enc.clauses)}\n' +
                  ''.join(' '.join(map(str, c))+' 0\n' for c in enc.clauses)).encode()
        assert hashlib.sha256(dimacs).hexdigest() == case['cnf_sha256']
        jobs.append((case, enc, factors, colors, target, metadata))
    assert len(jobs) == len(selected)
    cpus = [int(c) for c in args.cpus.split(',')]
    assert cpus and len(set(cpus)) == len(cpus)
    lock = threading.Lock()
    held = []
    state = dict(status='RUNNING', holder_pid=os.getpid(), started_utc=utc(),
                 jobs=len(jobs), selected_cases=selected,
                 omitted_input_cases=[i for i in range(18) if i not in selected],
                 completed=0, seconds_per_case=args.seconds,
                 release_file=str(release), proof_storage='anonymous pipes and memfds; no disk histories',
                 input_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),
                 encoder_sha256=data['encoder_sha256'],
                 capture_source_sha256=hashlib.sha256((REPO/'code/sl3_F_2/ram_capture.py').read_bytes()).hexdigest(),
                 driver_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                 global_rank_claim=None, formal_coverage_status='PENDING')

    def save():
        temporary = out/'status.json.next'
        temporary.write_text(json.dumps(state, indent=2)+'\n')
        os.replace(temporary, out/'status.json')

    save()
    print(json.dumps(state), flush=True)

    def work(job):
        case, enc, factors, colors, target, metadata = job
        record = case['case_index']
        with lock:
            cpu = cpus.pop()
        result_path = out/f'record{record:02}.json'
        result = dict(metadata, status='RUNNING', cpu=cpu, global_rank_claim=None)

        def started(details):
            result.update(details)
            result_path.write_text(json.dumps(result, indent=2)+'\n')

        try:
            answer = solve_cnf_capture(enc.n, enc.clauses, timeout=args.seconds,
                                       cpu=cpu, on_started=started, validate_sat=True)
            assert answer['cnf_sha256'] == case['cnf_sha256']
            model = answer.pop('model', None)
            answer.pop('solver_output', None)
            if answer['status'] == 'SAT_CNF_VERIFIED':
                terms = query.decode(model, factors)
                assert query.verify(terms, colors, metadata['fixed_extension_bits'], target)
                candidate = dict(record=record, metadata=metadata,
                                 adapted_opposite_factors=terms,
                                 actual_restricted_coefficients_checked=192,
                                 full_bracket_decomposition=False)
                (out/f'candidate{record:02}.json').write_text(json.dumps(candidate, indent=2)+'\n')
                answer.update(status='SAT_COMPRESSED_ACTUAL_EXTENSION_RELAXATION_VERIFIED',
                              actual_restricted_coefficients_checked=192,
                              full_bracket_decomposition=False)
            result.update(answer)
            result_path.write_text(json.dumps(result, indent=2)+'\n')
            with lock:
                if 'proof_fd' in answer:
                    held.append(answer['proof_fd'])
                state['completed'] += 1
                state['observed_utc'] = utc()
                save()
            print(json.dumps({k:result.get(k) for k in
                  ('case_index', 'status', 'elapsed_s', 'variables', 'clauses',
                   'proof_bytes', 'stopped_utc')}), flush=True)
            return result
        finally:
            with lock:
                cpus.append(cpu)

    try:
        with ThreadPoolExecutor(max_workers=len(cpus)) as pool:
            results = list(pool.map(work, jobs))
        all_negative = all(result['status'] == 'UNSAT_VERIFIED' for result in results)
        state.update(status='ALL_SELECTED_RAM_REFUTATIONS_READY_PENDING_COVERAGE' if all_negative
                     else 'CASES_COMPLETE_WITH_UNRESOLVED_OR_POSITIVE_CASES',
                     stopped_utc=utc(), retained_proofs=len(held),
                     proof_bytes=sum(result.get('proof_bytes', 0) for result in results))
        save()
        print(json.dumps(state), flush=True)
        if held:
            while not release.exists():
                time.sleep(1)
            state.update(status='RELEASED_AFTER_REVIEW', released_utc=utc())
            save()
    finally:
        for descriptor in held:
            os.close(descriptor)


if __name__ == '__main__':
    main()
