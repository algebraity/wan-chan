"""Run the twelve reviewed code-orientation cases with a frozen proved prefix."""
import argparse
import hashlib
import json
import os
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import triangle_free_code_anchored_query as query
from ram_capture import solve_cnf_capture
from ram_cdcl import REPO, utc


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', required=True)
    parser.add_argument('--release', required=True)
    parser.add_argument('--seconds', type=float, default=180)
    parser.add_argument('--cpus', default='18,19,22,23,26,28')
    args = parser.parse_args()
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    release = Path(args.release)
    assert not release.exists()
    source = REPO/'proofs/sl3_F_2/triangle_free_code_anchored_query/input.json'
    inputs = json.loads(source.read_text())
    assert sha(Path(query.__file__)) == inputs['encoder_sha256']
    base_inputs = json.loads((REPO/'proofs/sl3_F_2/triangle_free_code_gl8_query/input.json').read_text())
    assert sha(REPO/inputs['base_encoder_path']) == inputs['base_encoder_sha256'] == base_inputs['encoder_sha256']
    assert sha(query.COVER) == inputs['point_cover_sha256']
    for rel, digest in base_inputs['dependencies_sha256'].items():
        assert sha(REPO/rel) == digest, rel
    manifest_path = REPO/'.work/sl3_F_2/admitted_tau18.json'
    manifest_blob = manifest_path.read_bytes()
    manifest = json.loads(manifest_blob)
    assert [entry['name'] for entry in manifest] == [
        'plane65_capacity18', 'minimal_factors18', 'pencil_capacity18',
        'fresh_capacity18', 'plane13_capacity18', 'two_eights_capacity18']
    packets = []
    current = 225133
    for entry in manifest:
        assert entry['admitted_by'] == 'Agent1' and entry['lean_verified'] is True
        packet_path = Path(entry['clauses_file'])
        assert sha(packet_path) == entry['clauses_sha256']
        packet = json.loads(packet_path.read_text())
        assert packet['start_var'] == current
        current = packet['variables']
        packets.append(packet)
    assert current == 552517
    # Builders temporarily replace shared encoder methods; construct serially.
    jobs = []
    for case in range(12):
        encoding, matrix_ids, metadata = query.build(case, packets=packets)
        assert metadata['packets_before_gl8'] == 6 and metadata['whole_term_lex_omitted']
        assert all(v > current for row in matrix_ids for v in row)
        jobs.append((case, encoding, matrix_ids, metadata))
    prepared = dict(input_sha256=sha(source), encoder_sha256=inputs['encoder_sha256'],
                    manifest_snapshot_sha256=hashlib.sha256(manifest_blob).hexdigest(),
                    admitted_stages=[entry['name'] for entry in manifest],
                    prefix_entries=manifest, cases=[metadata for _,_,_,metadata in jobs],
                    full_formulas_frozen=True, additional_dynamic_packets=False)
    (out/'prepared_cases.json').write_text(json.dumps(prepared, indent=2)+'\n')
    cpus = [int(c) for c in args.cpus.split(',')]
    assert cpus and len(cpus) == len(set(cpus))
    lock = threading.Lock()
    held = []
    state = dict(status='RUNNING', holder_pid=os.getpid(), started_utc=utc(),
                 jobs=12, completed=0, seconds_per_case=args.seconds,
                 proof_storage='anonymous RAM pipes and retained memfds; no disk histories',
                 release_file=str(release), input_sha256=sha(source),
                 encoder_sha256=inputs['encoder_sha256'],
                 driver_sha256=sha(Path(__file__)),
                 capture_source_sha256=sha(REPO/'code/sl3_F_2/ram_capture.py'),
                 admitted_stages=prepared['admitted_stages'],
                 manifest_snapshot_sha256=prepared['manifest_snapshot_sha256'],
                 formal_coverage_status='PENDING', global_rank_claim=None)

    def save():
        temporary = out/'status.json.next'
        temporary.write_text(json.dumps(state, indent=2)+'\n')
        os.replace(temporary, out/'status.json')

    save()
    print(json.dumps(state), flush=True)

    def work(job):
        case, encoding, matrix_ids, metadata = job
        with lock:
            cpu = cpus.pop()
        path = out/f'record{case:02}.json'
        record = dict(metadata, case_index=case, status='RUNNING', cpu=cpu, global_rank_claim=None)

        def started(details):
            record.update(details)
            path.write_text(json.dumps(record, indent=2)+'\n')

        try:
            answer = solve_cnf_capture(encoding.n, encoding.clauses,
                                       timeout=args.seconds, cpu=cpu,
                                       on_started=started, validate_sat=True)
            assert answer['cnf_sha256'] == metadata['cnf_sha256']
            model = answer.pop('model', None)
            answer.pop('solver_output', None)
            if answer['status'] == 'SAT_CNF_VERIFIED':
                matrix, terms = query.decode(model, matrix_ids)
                assert query.verify(terms, matrix, case)
                candidate = dict(case_index=case, matrix=matrix,
                                 trace_covector_terms=terms, metadata=metadata,
                                 trace_coefficients_checked=512,
                                 bracket_coefficients_checked=512,
                                 rank18_witness_verified=True)
                (out/f'witness{case:02}.json').write_text(json.dumps(candidate, indent=2)+'\n')
                answer.update(status='SAT_ORDINARY18_BRACKET_WITNESS_VERIFIED',
                              trace_coefficients_checked=512, bracket_coefficients_checked=512)
            record.update(answer)
            path.write_text(json.dumps(record, indent=2)+'\n')
            with lock:
                if 'proof_fd' in answer:
                    held.append(answer['proof_fd'])
                state['completed'] += 1
                state['observed_utc'] = utc()
                save()
            print(json.dumps({k:record.get(k) for k in
                  ('case_index', 'code_index', 'status', 'variables', 'clauses',
                   'elapsed_s', 'proof_bytes', 'stopped_utc')}), flush=True)
            return record
        finally:
            with lock:
                cpus.append(cpu)

    try:
        with ThreadPoolExecutor(max_workers=len(cpus)) as pool:
            results = list(pool.map(work, jobs))
        negative = all(result['status'] == 'UNSAT_VERIFIED' for result in results)
        state.update(status='ALL12_CONDITIONAL_REFUTATIONS_PENDING_COVERAGE' if negative
                     else 'CASES_COMPLETE_WITH_UNRESOLVED_OR_POSITIVE_CASES',
                     stopped_utc=utc(), retained_proofs=len(held),
                     proof_bytes=sum(result.get('proof_bytes', 0) or 0 for result in results))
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
