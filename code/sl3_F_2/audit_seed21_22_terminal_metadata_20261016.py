"""Audit both completed time budgets and retained original RAM metadata only."""
from pathlib import Path
from datetime import datetime, timezone
import hashlib
import json
import os

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT/'results/sl3_F_2/campaign_20261016'
MANIFEST = '40b4d3219fdb435531641f5e96db7571697c56f263719572fa928223ae68703b'
CNF = 'a67c0f7b559a8f4e30a4fa6fde48cf2f0aef73e2681e7ae7bbc225da48bebc03'

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def ident(pid):
    p = Path('/proc')/str(pid)/'stat'
    if not p.exists():
        return None
    f = p.read_text().rsplit(')', 1)[1].split()
    return dict(pid=pid, start_ticks=int(f[19]), state=f[0])

def main():
    launch_path = OUT/'search_evidence_keeper_launch_1254.json'
    assert sha(launch_path) == 'eca694a623cbddd6121237480776e339cc3f13d7b2c09dfc94656a180e54b931'
    launch = json.loads(launch_path.read_text())
    kp = launch['keeper_process']
    current = ident(kp['pid'])
    assert current and current['start_ticks'] == kp['start_ticks'] and current['state'] != 'Z'
    assert not Path(launch['release_marker']).exists()
    manifest_path = ROOT/'.work/sl3_F_2/admitted_tau18.json'
    assert sha(manifest_path) == MANIFEST
    manifest = json.loads(manifest_path.read_text())
    assert len(manifest) == 21 and manifest[-1]['full_cnf_sha256'] == CNF
    records = []
    for old in launch['searches']:
        p = Path(old['source_status'])
        before = p.read_bytes()
        state = json.loads(before)
        assert state['rank'] == 18 and state['seed'] == old['seed']
        assert state['status'] == 'UNKNOWN_TIMEOUT' and state['new_rank_claim'] is None
        assert state['epoch'] == 21 and state['cnf_sha256'] == CNF
        assert state['variables'] == 1282879 and state['clauses'] == 3513931
        assert state['elapsed_s'] >= 14400 and state.get('capture_errors') is None
        assert not (p.parent/'decomposition.json').exists()
        events_path = p.parent/'events.jsonl'
        events_bytes = events_path.read_bytes()
        events = [json.loads(line) for line in events_bytes.decode().splitlines()]
        terminal = [e['terminal'] for e in events if 'terminal' in e][-1]
        for key in ['rank', 'seed', 'status', 'epoch', 'cnf_sha256', 'variables', 'clauses',
                    'started_utc', 'stopped_utc', 'elapsed_s', 'new_rank_claim']:
            assert terminal[key] == state[key], key
        admitted = [e for e in events if 'admitted' in e]
        assert len(admitted) == 21 and [e['epoch'] for e in admitted] == list(range(1, 22))
        assert admitted[-1]['full_cnf_sha256'] == CNF
        original = {}
        for role, identity in old['original_processes'].items():
            assert state[role] == identity['pid']
            live = ident(identity['pid'])
            assert live is None or live['start_ticks'] != identity['start_ticks']
            original[role] = dict(expected=identity, current=live, original_identity_exited=True)
        files = {}
        for role, f in old['files'].items():
            q = Path(f['keeper_path'])
            a = q.stat()
            assert (a.st_dev, a.st_ino) == (f['device'], f['inode'])
            info = dict(line.split(':', 1) for line in (
                Path('/proc')/str(kp['pid'])/'fdinfo'/str(f['descriptor'])).read_text().splitlines())
            assert int(info['flags'].strip(), 8) & os.O_ACCMODE == os.O_RDONLY
            assert int(info['pos']) == 0 and int(info['ino']) == a.st_ino
            assert a.st_size >= f['bytes_at_launch']
            if role == 'authenticated_axioms':
                assert a.st_size == 78040933
            b = q.stat()
            assert (a.st_dev, a.st_ino, a.st_size) == (b.st_dev, b.st_ino, b.st_size)
            files[role] = dict(keeper_path=str(q), descriptor=f['descriptor'],
                device=a.st_dev, inode=a.st_ino, bytes=a.st_size,
                read_only=True, keeper_position=0, original_inode_retained=True)
        assert p.read_bytes() == before and events_path.read_bytes() == events_bytes
        records.append(dict(seed=state['seed'], status=state['status'],
            started_utc=state['started_utc'], stopped_utc=state['stopped_utc'], elapsed_s=state['elapsed_s'],
            epoch=21, variables=state['variables'], clauses=state['clauses'], cnf_sha256=CNF,
            source_status=str(p.relative_to(ROOT)), source_status_sha256=hashlib.sha256(before).hexdigest(),
            source_events_sha256=hashlib.sha256(events_bytes).hexdigest(),
            original_processes=original, original_retained_files=files,
            SAT_witness_obtained=False, complete_UNSAT_certificate_obtained=False,
            global_rank_claim=None))
    assert {r['seed'] for r in records} == {21, 22}
    assert ident(kp['pid'])['start_ticks'] == kp['start_ticks']
    assert sha(manifest_path) == MANIFEST and not Path(launch['release_marker']).exists()
    out = dict(status='SEED21_22_TERMINAL_TIMEOUTS_AND_ORIGINAL_RAM_METADATA_PASS',
        observed_utc=datetime.now(timezone.utc).isoformat(), source_sha256=sha(Path(__file__)),
        keeper_process=kp, original_keeper_launch_sha256=sha(launch_path),
        current_manifest_sha256=MANIFEST, searches=records,
        proof_axiom_and_log_bodies_read_or_hashed=False,
        proof_or_clause_bytes_written_to_disk=False,
        no_original_process_commands_signals_restarts_or_release_markers=True,
        formula_hash_inherited_from_last_authenticated_live_admission=True,
        terminal_proof_verification_performed=False,
        timeout_does_not_exclude_rank18=True, global_rank_claim=None, certified_interval=[18, 19])
    dest = OUT/'terminal_seed21_22_metadata_20261016.json'
    assert not dest.exists()
    dest.write_text(json.dumps(out, indent=2)+'\n')
    (OUT/'TERMINAL_SEED21_22_20261016.md').write_text('''# Supplementary search budgets completed

Seeds 21 and 22 both ended as UNKNOWN_TIMEOUT after their original four-hour budgets. Both completed at epoch 21 with 1,282,879 variables and 3,513,931 clauses. No decomposition or complete impossibility certificate was obtained; the global rank interval remains 18–19.

The [metadata audit](terminal_seed21_22_metadata_20261016.json) authenticates immutable terminal status/events, all 21 admission events, and the original six process identities having exited. The original keeper still holds all eight original anonymous RAM files by their unchanged device/inode pairs, including the proof histories. Its read-only descriptor positions remain zero. No proof, axiom or log body was read, hashed, copied or written, no old process was restarted, and no release marker was touched. The formula hash is inherited from the last authenticated live admission, not independently recomputed by this metadata-only audit.
''')
    print(json.dumps(dict(status=out['status'], seeds=[r['seed'] for r in records],
        keeper_pid=kp['pid'], global_rank_claim=None), indent=2))

if __name__ == '__main__':
    main()
