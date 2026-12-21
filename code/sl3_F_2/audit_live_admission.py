"""Read-only audit of authenticated formula admission into existing searches.

This checks process identity, formula bytes and observed solver epochs. It does
not certify a completed refutation. Proof histories remain in anonymous RAM.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re

from ram_cdcl import REPO, utc


def read_memfd(pid, fd):
    handle = os.open(f'/proc/{pid}/fd/{fd}', os.O_RDONLY)
    try:
        size = os.fstat(handle).st_size
        chunks = []
        offset = 0
        while offset < size:
            chunk = os.pread(handle, min(1048576, size - offset), offset)
            assert chunk
            chunks.append(chunk)
            offset += len(chunk)
        return b''.join(chunks), os.fstat(handle)
    finally:
        os.close(handle)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--stage', required=True)
    args = parser.parse_args()
    admission_path = REPO / f'results/sl3_F_2/{args.stage}/parent_admission.json'
    admission = json.loads(admission_path.read_text())
    assert admission['production_admitted']
    manifest_path = REPO / '.work/sl3_F_2/admitted_tau18.json'
    manifest_bytes = manifest_path.read_bytes()
    manifest = json.loads(manifest_bytes)
    assert manifest[-1]['name'] == args.stage
    expected_epoch = len(manifest)
    for entry in manifest:
        packet = Path(entry['clauses_file']).read_bytes()
        assert hashlib.sha256(packet).hexdigest() == entry['clauses_sha256']
    report = dict(started_utc=utc(), status='RUNNING', global_rank_claim=None,
                  stage=args.stage, expected_epoch=expected_epoch,
                  source_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                  manifest_sha256=hashlib.sha256(manifest_bytes).hexdigest(), searches=[])
    identities = {7: (714619, 714712, 714711), 8: (714710, 714721, 714720)}
    for seed, expected in identities.items():
        status_path = REPO / f'results/sl3_F_2/tensor_cnf_tau/rank18_seed{seed}_20261014/status.json'
        state = json.loads(status_path.read_text())
        pids = tuple(state[key] for key in ('controller_pid', 'solver_pid', 'checker_pid'))
        assert pids == expected
        assert state['status'] == 'RUNNING' and state['epoch'] == expected_epoch
        assert (state['variables'], state['clauses']) == (admission['variables'], admission['clauses'])
        assert state['cnf_sha256'] == admission['full_cnf_sha256']
        processes = {}
        for role, pid in zip(('controller', 'solver', 'checker'), pids):
            proc = Path(f'/proc/{pid}')
            stat = (proc / 'stat').read_text().rsplit(')', 1)[1].split()
            assert stat[0] != 'Z'
            processes[role] = dict(pid=pid, state=stat[0], start_ticks=int(stat[19]))
        body, authorized_stat = read_memfd(pids[0], 3)
        header = f"p cnf {state['variables']} {state['clauses']}\n".encode()
        full_hash = hashlib.sha256(header + body).hexdigest()
        assert full_hash == state['cnf_sha256']
        reader = Path(f'/proc/{pids[2]}/fd/3')
        reader_stat = reader.stat()
        assert (reader_stat.st_dev, reader_stat.st_ino) == (authorized_stat.st_dev, authorized_stat.st_ino)
        reader_info = Path(f'/proc/{pids[2]}/fdinfo/3').read_text()
        cursor = int(re.search(r'^pos:\s*(\d+)', reader_info, re.M)[1])
        assert cursor == len(body), 'authenticated reader has not yet fetched all appended bytes'
        solver_log, _ = read_memfd(pids[0], 6)
        checker_log, _ = read_memfd(pids[0], 7)
        lines = solver_log.decode().splitlines()
        stats = [line for line in lines if line.startswith(f'stats {expected_epoch} ')]
        assert stats, 'solver has not yet reported statistics at the new epoch'
        assert 'REJECTED' not in checker_log.decode()
        report['searches'].append(dict(seed=seed, status_file=str(status_path.relative_to(REPO)),
            status_observed_utc=state['observed_utc'], original_process_identities=processes,
            same_process_ids_as_search_start=True, variables=state['variables'], clauses=state['clauses'],
            authenticated_full_cnf_sha256=full_hash, authenticated_body_bytes=len(body),
            checker_reader_position=cursor, checker_reader_fetched_complete_body=True,
            checker_log_bytes=len(checker_log), checker_active_without_observed_rejection=True,
            latest_solver_statistics=stats[-1], solver_has_resumed_at_expected_epoch=True))
    assert manifest_path.read_bytes() == manifest_bytes
    report.update(status='LIVE_AUTHENTICATED_FORMULA_AND_ORIGINAL_PROCESS_CONTINUITY_PASS',
        stopped_utc=utc(), completed_unsat_certificate=False,
        checker_observation_scope='Reader fetched authenticated bytes; checker is alive without rejection. Its terminal verification message is still pending.')
    output = admission_path.with_name('live_admission_audit.json')
    output.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
