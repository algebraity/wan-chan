"""Rebuild bounded balanced SEM13 formulas and recheck retained RAM certificates."""
import argparse
from collections import Counter
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import time

from ram_cdcl import REPO, utc

BASE = REPO/'proofs/sl3_F_2/semisimple_near5_thirteen_ten_completion_query18'
DRIVER_SHA = 'a28a9ae70a3014a7c6f0361a7d6a1222d58a9821723c426450b2cc7e555c051a'
STRICT_SHA = '3ab378b24de5f68200f4d1ae413c0bac200f1b7850523fbeb0af7a258d5ea04d'
NEGATIVE = 'UNSAT_STATIC_STRICT_VERIFIED_PENDING_LEAN_AND_COVER'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def stream_sha(path):
    digest, count = hashlib.sha256(), 0
    with path.open('rb') as stream:
        while chunk := stream.read(1 << 20):
            digest.update(chunk)
            count += len(chunk)
    return count, digest.hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--batch', type=Path, action='append', required=True)
    parser.add_argument('--out', type=Path, required=True)
    args = parser.parse_args()
    started, tick = utc(), time.monotonic()
    assert sha(REPO/'code/sl3_F_2/hold_balanced_sem13_ten_completion_ram.py') == DRIVER_SHA
    strict = REPO/'.work/sl3_F_2/check_positive_lrat'
    assert sha(strict) == STRICT_SHA
    review_path = REPO/'results/sl3_F_2/semisimple_near5_thirteen_ten_completion_query18/parent_preparation_audit.json'
    review = json.loads(review_path.read_text())
    assert review['status'] == 'FULL512_BALANCED_SEM13_ENCODER_INDEPENDENT_AND_ROOT_REPLAY_PASS_LEAN_PENDING'
    for filename, digest in review['pins'].items():
        assert sha(BASE/filename) == digest
    spec = importlib.util.spec_from_file_location('balanced_sem13_retention_query', BASE/'query.py')
    query = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(query)
    batches, unique_negative_cases = [], set()
    for directory in args.batch:
        directory = directory.resolve()
        state = json.loads((directory/'status.json').read_text())
        assert state['status'] == 'BOUNDED_CASES_FINISHED_PENDING_REVIEW'
        assert state['driver_sha256'] == DRIVER_SHA
        assert state['root_review_sha256'] == sha(review_path)
        assert state['encoder_pins'] == review['pins']
        assert state['strict_checker_binary_sha256'] == STRICT_SHA
        assert not Path(state['release_file']).exists()
        assert len(state['completed']) == state['case_count'] == len(state['cases'])
        indices = {r['case_index'] for r in state['completed']}
        assert indices == set(range(state['case_count']))
        summaries = {r['case_index']: r for r in state['completed']}
        negatives = [r for r in state['completed'] if r['status'] == NEGATIVE]
        pid = state['holder_pid']
        process = None
        if negatives:
            assert state['proof_holder_alive']
            fields = Path(f'/proc/{pid}/stat').read_text().rsplit(')', 1)[1].split()
            assert fields[0] != 'Z'
            assert b'hold_balanced_sem13_ten_completion_ram.py' in Path(f'/proc/{pid}/cmdline').read_bytes()
            process = dict(pid=pid, start_ticks=int(fields[19]))
        records, proof_total, cnf_total = [], 0, 0
        for index in sorted(indices):
            record = json.loads((directory/f'case_{index:04d}/status.json').read_text())
            assert all(record.get(key) == value for key, value in summaries[index].items())
            params = record['parameters']
            assert params == state['cases'][index]
            q = query.encode_case(**params)
            assert q.target_is_actual and len(q.coefficient_variables) == 248
            assert (q.nvars, len(q.clauses), q.cnf_hash()) == (
                record['variables'], record['clauses'], record['cnf_sha256'])
            detail = dict(case=index, parameters=params, status=record['status'],
                variables=q.nvars, clauses=len(q.clauses), cnf_sha256=q.cnf_hash())
            if record['status'] == NEGATIVE:
                assert record['strict_checker_exit'] == 0
                assert 'c VERIFIED_POSITIVE_LRAT' in record['strict_checker_output']
                cnf, proof = Path(record['cnf_path']), Path(record['proof_path'])
                for path in (cnf, proof):
                    assert str(path).startswith(f'/proc/{pid}/fd/')
                    assert 'memfd:' in os.readlink(path)
                count, digest = stream_sha(proof)
                assert (count, digest) == (record['proof_bytes'], record['proof_sha256'])
                body = cnf.read_bytes()
                assert body == ''.join(q.dimacs_lines()).encode()
                assert hashlib.sha256(body).hexdigest() == record['cnf_sha256']
                checked = subprocess.run([str(strict), str(cnf), str(proof)],
                    capture_output=True, text=True, timeout=180)
                assert checked.returncode == 0 and 'c VERIFIED_POSITIVE_LRAT' in checked.stdout
                detail.update(proof_bytes=count, proof_sha256=digest,
                    proof_path=str(proof), cnf_path=str(cnf),
                    proof_memfd_inode=proof.stat().st_ino,
                    cnf_memfd_inode=cnf.stat().st_ino,
                    fresh_strict_checker_output=checked.stdout)
                proof_total += count
                cnf_total += len(body)
                unique_negative_cases.add(tuple(sorted(params.items())))
            else:
                assert record['status'] in ('CAPTURE_FAILED', 'UNKNOWN_TIMEOUT')
                assert 'proof_path' not in record and 'proof_sha256' not in record
                if record['status'] == 'CAPTURE_FAILED':
                    assert record['capture_errors'] == ["RuntimeError('static proof RAM cap exceeded')"]
                detail['mathematical_negative_claim'] = False
            records.append(detail)
        assert state['retained_descriptors'] == 2*len(negatives)
        batches.append(dict(directory=str(directory.relative_to(REPO)),
            original_holder_process=process, started_utc=state['started_utc'],
            stopped_utc=state['stopped_utc'], cases=len(indices),
            status_counts=dict(Counter(r['status'] for r in records)),
            strict_negatives=len(negatives), proof_bytes=proof_total, cnf_bytes=cnf_total,
            original_RAM_handles_authenticated=bool(negatives), records=records))
    out = dict(status='BALANCED_SEM13_BOUNDED_FULL512_CERTIFICATES_FRESH_STRICT_ROOT_PASS',
        started_utc=started, stopped_utc=utc(), elapsed_s=round(time.monotonic()-tick, 6),
        batches=batches, unique_strict_negative_cases=len(unique_negative_cases),
        strict_negative_records=sum(b['strict_negatives'] for b in batches),
        retained_proof_bytes=sum(b['proof_bytes'] for b in batches),
        retained_cnf_bytes=sum(b['cnf_bytes'] for b in batches),
        proof_text_written_to_disk=False, all_formulas_rebuilt=True,
        fresh_positive_LRAT_replays_pass=True, complete_case_cover=False,
        Lean_full_encoder_and_case_cover_pending=True, global_rank_claim=None,
        auditor_sha256=sha(Path(__file__)))
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k != 'batches'}, indent=2))


if __name__ == '__main__':
    main()
