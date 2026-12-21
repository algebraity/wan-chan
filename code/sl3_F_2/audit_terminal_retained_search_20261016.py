"""Authenticate terminal timeout metadata and the keeper's original RAM evidence.

Hashes compressed bytes without decompressing or copying proof history to disk.
This is an evidence-retention audit, never a negative proof verification.
"""
import hashlib
import json
import os
from pathlib import Path
import time

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'results/sl3_F_2/campaign_20261016'
LAUNCH_SHA = 'c617d631fad1bf39084999b1c271ac4039cc9d60fad94cad319a0db557f32d14'
BASELINE_SHA = 'd9e73b8b7344fbca5eae8caf088fb17dbed7034f7d130d179e6907581455a228'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def utc():
    from datetime import datetime, timezone
    return datetime.now(timezone.utc).isoformat()


def identity(pid):
    try:
        fields = Path(f'/proc/{pid}/stat').read_text().rsplit(')', 1)[1].split()
        return dict(start_ticks=int(fields[19]), state=fields[0])
    except FileNotFoundError:
        return None


def hash_retained(entry, prefix=b''):
    path = Path(entry['keeper_path'])
    before = path.stat()
    assert (before.st_dev, before.st_ino) == (entry['device'], entry['inode'])
    descriptor = os.open(path, os.O_RDONLY)
    try:
        digest = hashlib.sha256(prefix)
        body_digest = hashlib.sha256()
        offset = 0
        while offset < before.st_size:
            chunk = os.pread(descriptor, min(4*1024*1024, before.st_size-offset), offset)
            assert chunk
            offset += len(chunk)
            digest.update(chunk)
            body_digest.update(chunk)
        after = os.fstat(descriptor)
        assert (after.st_dev, after.st_ino, after.st_size) == (before.st_dev, before.st_ino, before.st_size)
        return dict(path=str(path), device=before.st_dev, inode=before.st_ino,
                    bytes=offset, sha256=body_digest.hexdigest(), prefixed_sha256=digest.hexdigest())
    finally:
        os.close(descriptor)


def main():
    started = utc()
    tick = time.monotonic()
    launch_path = OUT / 'search_evidence_keeper_launch.json'
    assert sha(launch_path) == LAUNCH_SHA
    launch = json.loads(launch_path.read_text())
    assert sha(Path(launch['baseline'])) == BASELINE_SHA
    keeper = launch['keeper_process']
    observed = identity(keeper['pid'])
    assert observed and observed['start_ticks'] == keeper['start_ticks'] and observed['state'] != 'Z'
    assert not Path(launch['release_marker']).exists()
    manifest_path = ROOT / '.work/sl3_F_2/admitted_tau18.json'
    manifest_bytes = manifest_path.read_bytes()
    manifest = json.loads(manifest_bytes)
    results = []
    for record in launch['searches']:
        status_path = Path(record['source_status'])
        status_bytes = status_path.read_bytes()
        status = json.loads(status_bytes)
        assert status['status'] == 'UNKNOWN_TIMEOUT' and status['rank'] == 18
        assert status['new_rank_claim'] is None and status.get('capture_errors') is None
        assert status['epoch'] == record['epoch_at_launch'] == 20
        assert status['cnf_sha256'] == record['formula_sha256_at_launch'] == manifest[19]['full_cnf_sha256']
        events = [json.loads(line) for line in (status_path.parent / 'events.jsonl').read_text().splitlines()]
        terminal = events[-1]['terminal']
        assert terminal['status'] == status['status'] and terminal['stopped_utc'] == status['stopped_utc']
        assert not (status_path.parent / 'decomposition.json').exists()
        for role, old in record['original_processes'].items():
            assert status[role] == old['pid']
            current = identity(old['pid'])
            assert current is None or current['start_ticks'] != old['start_ticks']
        files = record['files']
        header = f"p cnf {status['variables']} {status['clauses']}\n".encode()
        evidence = {}
        for label, entry in files.items():
            evidence[label] = hash_retained(entry, header if label == 'authenticated_axioms' else b'')
        assert evidence['authenticated_axioms']['bytes'] == record['formula_body_bytes_at_launch']
        assert evidence['authenticated_axioms']['prefixed_sha256'] == status['cnf_sha256']
        with open(files['compressed_proof']['keeper_path'], 'rb', buffering=0) as stream:
            assert stream.read(2) == b'\x1f\x8b'
        assert status_path.read_bytes() == status_bytes
        results.append(dict(seed=status['seed'], terminal_status=status['status'],
            started_utc=status['started_utc'], stopped_utc=status['stopped_utc'], elapsed_s=status['elapsed_s'],
            epoch=status['epoch'], variables=status['variables'], clauses=status['clauses'],
            cnf_sha256=status['cnf_sha256'], source_status=str(status_path.relative_to(ROOT)),
            source_status_sha256=hashlib.sha256(status_bytes).hexdigest(), retained_files=evidence,
            original_processes_have_exited=True, completed_unsat_certificate=False,
            tensor_decomposition_obtained=False, global_rank_claim=None))
    assert manifest_path.read_bytes() == manifest_bytes
    result = dict(status='TERMINAL_TIMEOUTS_AND_ORIGINAL_RAM_EVIDENCE_AUTHENTICATED_PASS',
        started_utc=started, stopped_utc=utc(), elapsed_s=time.monotonic()-tick,
        keeper_process=keeper, launch_sha256=LAUNCH_SHA, baseline_sha256=BASELINE_SHA,
        manifest_sha256=hashlib.sha256(manifest_bytes).hexdigest(), searches=results,
        auditor_sha256=sha(Path(__file__)), proof_or_CNF_bytes_written_to_disk=False,
        decompression_or_LRAT_validation_performed=False, timeout_does_not_prove_rank18_impossible=True,
        release_markers_touched=False, global_rank_claim=None, certified_interval=[18,19])
    destination = OUT / 'terminal_retained_searches_0850.json'
    assert not destination.exists()
    destination.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(dict(status=result['status'], seconds=result['elapsed_s'],
        seeds=[dict(seed=r['seed'], status=r['terminal_status'], proof_bytes=r['retained_files']['compressed_proof']['bytes']) for r in results])))


if __name__ == '__main__':
    main()
