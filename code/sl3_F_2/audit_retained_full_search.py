"""Audit live captured searches without reading or storing their proof text."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re

from audit_live_admission import read_memfd
from ram_cdcl import REPO, utc


def find_fd(pid, name):
    matches = [int(p.name) for p in Path(f'/proc/{pid}/fd').iterdir()
               if f'memfd:{name} ' in str(p.readlink())]
    assert matches, (pid, name)
    return min(matches)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--search', type=Path, action='append', required=True)
    parser.add_argument('--out', type=Path, required=True)
    args = parser.parse_args()
    manifest_path = REPO / '.work/sl3_F_2/admitted_tau18.json'
    manifest_bytes = manifest_path.read_bytes()
    manifest = json.loads(manifest_bytes)
    for spec in manifest:
        assert hashlib.sha256(Path(spec['clauses_file']).read_bytes()).hexdigest() == spec['clauses_sha256']
    report = dict(status='RUNNING', started_utc=utc(), global_rank_claim=None,
                  manifest_sha256=hashlib.sha256(manifest_bytes).hexdigest(), searches=[],
                  auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
    for directory in args.search:
        directory = directory.resolve()
        state = json.loads((directory / 'status.json').read_text())
        assert state['status'] == 'RUNNING' and state['rank'] == 18
        assert 1 <= state['epoch'] <= len(manifest)
        with (directory / 'events.jsonl').open() as stream:
            original = json.loads(next(stream))['start']
        pids = {k: state[k] for k in ('controller_pid', 'solver_pid', 'checker_pid')}
        assert all(original[k] == pid for k, pid in pids.items())
        starts = {}
        for role, pid in pids.items():
            proc = Path(f'/proc/{pid}')
            fields = (proc / 'stat').read_text().rsplit(')', 1)[1].split()
            assert fields[0] != 'Z'
            starts[role] = dict(pid=pid, state=fields[0], start_ticks=int(fields[19]))
        controller, checker = pids['controller_pid'], pids['checker_pid']
        auth_fd = find_fd(controller, 'sl3-live-authenticated-axioms')
        proof_fd = find_fd(controller, 'sl3-live-proof-gzip')
        solver_fd = find_fd(controller, 'sl3-live-solver-log')
        checker_fd = find_fd(controller, 'sl3-live-checker-log')
        body, body_stat = read_memfd(controller, auth_fd)
        digest = hashlib.sha256(f"p cnf {state['variables']} {state['clauses']}\n".encode() + body).hexdigest()
        assert digest == state['cnf_sha256'] == manifest[state['epoch'] - 1]['full_cnf_sha256']
        reader_fd = find_fd(checker, 'sl3-live-authenticated-axioms')
        reader_stat = Path(f'/proc/{checker}/fd/{reader_fd}').stat()
        assert (reader_stat.st_dev, reader_stat.st_ino) == (body_stat.st_dev, body_stat.st_ino)
        cursor = int(re.search(r'^pos:\s*(\d+)', Path(f'/proc/{checker}/fdinfo/{reader_fd}').read_text(), re.M)[1])
        assert cursor == len(body)
        solver_log, _ = read_memfd(controller, solver_fd)
        checker_log, _ = read_memfd(controller, checker_fd)
        statistics = [line for line in solver_log.decode().splitlines()
                      if line.startswith(f"stats {state['epoch']} ")]
        assert statistics and b'REJECTED' not in checker_log
        proof_path = f'/proc/{controller}/fd/{proof_fd}'
        handle = os.open(proof_path, os.O_RDONLY)
        try:
            captured_bytes = os.fstat(handle).st_size
            assert captured_bytes >= 10 and os.pread(handle, 2, 0) == b'\x1f\x8b'
        finally:
            os.close(handle)
        report['searches'].append(dict(seed=state['seed'], started_utc=state['started_utc'],
            status_observed_utc=state['observed_utc'], epoch=state['epoch'],
            variables=state['variables'], clauses=state['clauses'],
            authenticated_full_cnf_sha256=digest, authenticated_body_bytes=len(body),
            checker_reader_fetched_complete_body=True, checker_reader_position=cursor,
            original_process_identities=starts, latest_solver_statistics=statistics[-1],
            checker_log_bytes=len(checker_log), checker_active_without_observed_rejection=True,
            proof_storage='compressed anonymous RAM memfd', proof_path=proof_path,
            compressed_bytes_at_observation=captured_bytes, gzip_header_verified=True,
            status_file=str((directory / 'status.json').relative_to(REPO)),
            terminal_proof_capture_validation_pending=True, completed_unsat_certificate=False))
    assert manifest_path.read_bytes() == manifest_bytes
    report.update(status='LIVE_CAPTURE_AUTHENTICATED_FORMULA_AND_CONTINUITY_PASS', stopped_utc=utc(),
                  observation_scope='Authenticated bytes and active capture are checked; no terminal UNSAT, compressed-stream replay, or Lean certificate verification is claimed.')
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
