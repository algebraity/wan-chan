"""Authenticate retained bounded SEM12 certificates without writing proof text."""
import argparse
from collections import Counter
import hashlib
import importlib.util
import json
from pathlib import Path
import os
import time

from ram_cdcl import REPO, utc

BASE = REPO/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18'
DRIVER_SHA = 'deeaeca0192e2aa453d49d8fb7ec9805f0ed059896fcbde72b342dcbc3d29dfe'
STRICT_SHA = '3ab378b24de5f68200f4d1ae413c0bac200f1b7850523fbeb0af7a258d5ea04d'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def stream_sha(path):
    digest, length = hashlib.sha256(), 0
    with path.open('rb') as stream:
        while data := stream.read(1 << 20):
            digest.update(data)
            length += len(data)
    return length, digest.hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--batch', type=Path, action='append', required=True)
    parser.add_argument('--out', type=Path, required=True)
    args = parser.parse_args()
    assert sha(REPO/'code/sl3_F_2/hold_sem12_six_completion_ram.py') == DRIVER_SHA
    assert sha(REPO/'.work/sl3_F_2/check_positive_lrat') == STRICT_SHA
    review_path = REPO/'results/sl3_F_2/semisimple_minimal12_six_completion_query18/parent_preparation_audit.json'
    review = json.loads(review_path.read_text())
    for name, digest in review['pins'].items():
        assert sha(BASE/name) == digest
    spec = importlib.util.spec_from_file_location('retention_query', BASE/'query.py')
    query = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(query)
    started, tick, all_cases, batches = utc(), time.monotonic(), set(), []
    for directory in args.batch:
        directory = directory.resolve()
        state = json.loads((directory/'status.json').read_text())
        assert state['status'] == 'BOUNDED_CASES_FINISHED_PENDING_REVIEW'
        assert state['proof_holder_alive'] and state['driver_sha256'] == DRIVER_SHA
        assert state['root_review_sha256'] == sha(review_path)
        assert state['strict_checker_binary_sha256'] == STRICT_SHA
        pid = state['holder_pid']
        assert not Path(state['release_file']).exists()
        fields = Path(f'/proc/{pid}/stat').read_text().rsplit(')', 1)[1].split()
        assert fields[0] != 'Z'
        assert len(state['completed']) == state['case_count']
        indices = {r['case_index'] for r in state['completed']}
        assert indices == set(range(state['case_count']))
        records, proof_total, cnf_total = [], 0, 0
        for index in sorted(indices):
            record = json.loads((directory/f'case_{index:04d}/status.json').read_text())
            assert record['status'] == 'UNSAT_STATIC_STRICT_VERIFIED_PENDING_LEAN_AND_COVER'
            assert record['strict_checker_exit'] == 0
            assert 'c VERIFIED_POSITIVE_LRAT' in record['strict_checker_output']
            params = record['parameters']
            assert params == state['cases'][index]
            q = query.encode_case(**params)
            assert q.target_is_actual and q.cnf_hash() == record['cnf_sha256']
            cnf, proof = Path(record['cnf_path']), Path(record['proof_path'])
            assert str(cnf).startswith(f'/proc/{pid}/fd/')
            assert str(proof).startswith(f'/proc/{pid}/fd/')
            assert 'memfd:' in os.readlink(cnf) and 'memfd:' in os.readlink(proof)
            count, digest = stream_sha(proof)
            assert (count, digest) == (record['proof_bytes'], record['proof_sha256'])
            cnf_bytes = cnf.read_bytes()
            assert cnf_bytes == ''.join(q.dimacs_lines()).encode()
            assert hashlib.sha256(cnf_bytes).hexdigest() == record['cnf_sha256']
            all_cases.add(tuple(sorted(params.items())))
            proof_total += count
            cnf_total += len(cnf_bytes)
            records.append(dict(case=index, parameters=params, proof_bytes=count,
                proof_sha256=digest, cnf_sha256=record['cnf_sha256']))
        batches.append(dict(directory=str(directory.relative_to(REPO)), holder_pid=pid,
            holder_start_ticks=int(fields[19]), started_utc=state['started_utc'],
            stopped_utc=state['stopped_utc'], cases=len(indices), proof_bytes=proof_total,
            cnf_bytes=cnf_total, original_RAM_handles_authenticated=True,
            strict_negatives=len(indices), records=records))
    out = dict(status='RETAINED_FULL512_BRANCH_CERTIFICATES_AUTHENTICATED_ROOT_PASS',
        started_utc=started, stopped_utc=utc(), elapsed_s=round(time.monotonic()-tick, 6),
        batches=batches, unique_parameter_cases=len(all_cases),
        strict_negative_records=sum(b['strict_negatives'] for b in batches),
        retained_proof_bytes=sum(b['proof_bytes'] for b in batches),
        retained_cnf_bytes=sum(b['cnf_bytes'] for b in batches),
        proof_text_written_to_disk=False, terminal_LRAT_replays_previously_passed=True,
        Lean_full_encoder_and_case_cover_pending=True, completed_full_case_cover=False,
        global_rank_claim=None, auditor_sha256=sha(Path(__file__)))
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k != 'batches'}, indent=2))


if __name__ == '__main__':
    main()
