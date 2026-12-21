"""Read-only, independent live descriptor audit; never invoke keeper actions.

Only metadata and digests are persisted. Proof bytes are sampled with pread;
the two authenticated formula bodies are hashed incrementally in memory.
This audit neither signals a process nor touches any release marker.
"""
import hashlib
import json
import os
from pathlib import Path
import time
from datetime import datetime, timezone

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'results/sl3_F_2/campaign_20261016'
EXPECTED_SOURCE = 'fbaffab712f440729268f280a2c31d2d5269d9e87005c9d58845a0194bd6f0c1'
FORMULA = '8b1ad88603291b17f14b4ceb9826b10b7a3fb970d63cc52e08851573a7ca7de1'
NAMES = {'compressed_proof': 'sl3-live-proof-gzip',
         'authenticated_axioms': 'sl3-live-authenticated-axioms',
         'solver_log': 'sl3-live-solver-log', 'checker_log': 'sl3-live-checker-log'}


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def identity(pid):
    f = Path(f'/proc/{pid}/stat').read_text().rsplit(')', 1)[1].split()
    assert f[0] != 'Z'
    return {'pid': pid, 'start_ticks': int(f[19])}


def info(pid, fd):
    d = dict(line.split(':', 1) for line in Path(f'/proc/{pid}/fdinfo/{fd}').read_text().splitlines())
    return {'position': int(d['pos']), 'flags': int(d['flags'].strip(), 8),
            'inode': int(d['ino']), 'mount_id': int(d['mnt_id'])}


def main():
    start = time.monotonic()
    launch = OUT/'search_evidence_keeper_launch_0853.json'
    raw = launch.read_bytes()
    record = json.loads(raw)
    source = ROOT/'code/sl3_F_2/retain_search_memfds_next.py'
    assert digest(source) == EXPECTED_SOURCE == record['source_sha256']
    old_source = ROOT/'code/sl3_F_2/retain_search_memfds.py'
    assert digest(old_source) == 'a6f26ec4aa769b88a457bc446add2a71bbaf50ff85ad29e337fae9817b9ff40f'
    expected_fork = old_source.read_text().replace(
        '    args = parser.parse_args()\n',
        '    parser.add_argument("--seeds", type=int, nargs=2, required=True)\n'
        '    args = parser.parse_args()\n    assert len(set(args.seeds)) == 2\n').replace(
        'assert {r["seed"] for r in records} == {17, 18}',
        'assert {r["seed"] for r in records} == set(args.seeds)')
    assert source.read_text() == expected_fork
    assert b'--seeds' in Path(f"/proc/{record['keeper_process']['pid']}/cmdline").read_bytes().split(b'\0')
    baseline = Path(record['baseline'])
    baseline_bytes = baseline.read_bytes()
    assert hashlib.sha256(baseline_bytes).hexdigest() == record['baseline_sha256']
    old = json.loads(baseline_bytes)
    assert old['status'] == 'LIVE_CAPTURE_AUTHENTICATED_FORMULA_AND_CONTINUITY_PASS'
    assert record['status'] == 'READ_ONLY_SEARCH_EVIDENCE_MEMFDS_RETAINED'
    assert {r['seed'] for r in record['searches']} == {19, 20}
    keeper = record['keeper_process']
    assert keeper == {'pid': 3211092, 'start_ticks': 193278489}
    assert identity(keeper['pid']) == keeper
    release = Path(record['release_marker'])
    assert release == ROOT/'.work/sl3_F_2/release_search_evidence_keeper_20261016_0853'
    assert not release.exists()
    args = Path(f"/proc/{keeper['pid']}/cmdline").read_bytes().split(b'\0')
    assert b'code/sl3_F_2/retain_search_memfds_next.py' in args
    observations = []
    inode_set = set()
    for r in record['searches']:
        prior = next(s for s in old['searches'] if s['seed'] == r['seed'])
        state = json.loads(Path(r['source_status']).read_text())
        assert state['status'] == 'RUNNING' and state['rank'] == 18
        assert state['seed'] == r['seed'] and state['epoch'] == r['epoch_at_launch'] == 20
        assert state['variables'] == 1235953 and state['clauses'] == 3401743
        assert state['cnf_sha256'] == r['formula_sha256_at_launch'] == FORMULA
        assert r['formula_body_bytes_at_launch'] == 75343287
        for role, p in r['original_processes'].items():
            assert identity(p['pid']) == p
            assert state[role] == p['pid']
            assert p == {k: prior['original_process_identities'][role][k] for k in ('pid', 'start_ticks')}
        files = {}
        for role, entry in r['files'].items():
            assert role in NAMES
            keeper_path = Path(entry['keeper_path'])
            original_path = Path(entry['original_path'])
            expected = (entry['device'], entry['inode'])
            assert expected not in inode_set
            inode_set.add(expected)
            before = info(keeper['pid'], entry['descriptor'])
            assert before['flags'] & os.O_ACCMODE == os.O_RDONLY
            assert before['position'] == 0 and before['inode'] == entry['inode']
            assert keeper_path == Path(f"/proc/{keeper['pid']}/fd/{entry['descriptor']}")
            assert f"memfd:{NAMES[role]} " in str(keeper_path.readlink())
            a, b = keeper_path.stat(), original_path.stat()
            assert (a.st_dev, a.st_ino) == (b.st_dev, b.st_ino) == expected
            assert a.st_size >= entry['bytes_at_launch']
            # Opening /proc/pid/fd gives this auditor a separate file position.
            # All reads are pread even on that independent, read-only handle.
            fd = os.open(keeper_path, os.O_RDONLY)
            try:
                assert os.lseek(fd, 0, os.SEEK_CUR) == 0
                assert (os.fstat(fd).st_dev, os.fstat(fd).st_ino) == expected
                extra = {}
                if role == 'compressed_proof':
                    assert os.pread(fd, 2, 0) == b'\x1f\x8b'
                    extra['gzip_header_verified'] = True
                if role == 'authenticated_axioms':
                    h = hashlib.sha256(b'p cnf 1235953 3401743\n')
                    position = 0
                    while chunk := os.pread(fd, 1024*1024, position):
                        h.update(chunk)
                        position += len(chunk)
                    assert position == 75343287 and h.hexdigest() == FORMULA
                    assert os.fstat(fd).st_size == position
                    extra.update(body_bytes=position, full_cnf_sha256=h.hexdigest())
                assert os.lseek(fd, 0, os.SEEK_CUR) == 0
            finally:
                os.close(fd)
            after = info(keeper['pid'], entry['descriptor'])
            assert after == before
            files[role] = dict(device=a.st_dev, inode=a.st_ino,
                               bytes_observed=a.st_size, bytes_at_launch=entry['bytes_at_launch'],
                               read_only=True, keeper_position_unchanged=0, **extra)
        observations.append(dict(seed=r['seed'], epoch=20, original_processes=r['original_processes'], files=files))
    assert len(inode_set) == 8 and identity(keeper['pid']) == keeper
    assert launch.read_bytes() == raw and baseline.read_bytes() == baseline_bytes
    assert digest(source) == EXPECTED_SOURCE and not release.exists()
    pins = {str(p.relative_to(ROOT)): digest(p) for p in
            (Path(__file__), source, old_source, baseline, launch,
             ROOT/'code/sl3_F_2/ram_cdcl.py',
             ROOT/'code/sl3_F_2/tensor_rank_search_cached_ram.py',
             ROOT/'code/sl3_F_2/live_proof_ram.py')}
    result = dict(status='INDEPENDENT_READ_ONLY_KEEPER_AUDIT_PASS',
                  observed_utc=datetime.now(timezone.utc).isoformat(),
                  elapsed_s=round(time.monotonic()-start, 6), immutable_pins=pins,
                  keeper_process=keeper, searches=observations,
                  keeper_code_read_semantically=True, minimal_source_fork_exactly_verified=True, eight_distinct_original_inodes=True,
                  formula_bodies_hashed_without_persistence=True,
                  release_markers_touched=False, signals_or_solver_commands_sent=0,
                  proof_or_clause_bytes_written_to_disk=False,
                  terminal_proof_validation_performed=False, global_rank_claim=None)
    path = OUT/'independent_search_evidence_keeper_0853_audit.json'
    assert not path.exists(), 'Preserve the previous observation; use a new audit revision.'
    path.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(dict(status=result['status'], elapsed_s=result['elapsed_s'],
                          source_sha256=digest(__file__), receipt_sha256=digest(path)), indent=2))


if __name__ == '__main__':
    main()
