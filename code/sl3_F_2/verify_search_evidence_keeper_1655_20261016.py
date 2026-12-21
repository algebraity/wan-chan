"""Separate metadata-only supplementary seeds23/24 and eight-RO-FD audit.

Never opens a proof, clause/axiom body or solver/checker log body. Reads
source code, JSON/event metadata, proc identities/CLI/fdinfo and stat only.
"""
from pathlib import Path
from datetime import datetime, timezone
import hashlib
import json
import os
import time

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'results/sl3_F_2/campaign_20261016'
MANIFEST = '40b4d3219fdb435531641f5e96db7571697c56f263719572fa928223ae68703b'
CNF = 'a67c0f7b559a8f4e30a4fa6fde48cf2f0aef73e2681e7ae7bbc225da48bebc03'
KEEPER = 'fbaffab712f440729268f280a2c31d2d5269d9e87005c9d58845a0194bd6f0c1'
LAUNCHER = '3b716d7e8e13706e31f6cfa9dcfb708aa630b7e5b2613dc0a09528ba9773975e'
BASELINE = 'd980f640a0c6515fce7f5c3c3683e605c352c3f98ad0b3c8ef6a746e25c78b99'
LAUNCH = '4fe37759ed0b7f0b58dd30cc9e7ce5691d11a4408171203b852947707e6f02ef'
TERMINAL = 'f8e3b5540d8ccb8ff4fee0fcdcf80493179a79c559a736b81ee2861e7e7454bf'
NAMES = {'compressed_proof': 'sl3-live-proof-gzip', 'authenticated_axioms': 'sl3-live-authenticated-axioms',
         'solver_log': 'sl3-live-solver-log', 'checker_log': 'sl3-live-checker-log'}


def digest(path):
    path = Path(path)
    assert '/proc/' not in str(path), 'Never hash a protected anonymous body.'
    return hashlib.sha256(path.read_bytes()).hexdigest()


def ident(pid):
    p = Path('/proc') / str(pid) / 'stat'
    if not p.exists():
        return None
    f = p.read_text().rsplit(')', 1)[1].split()
    return dict(pid=pid, start_ticks=int(f[19]), state=f[0])


def same_identity(expected):
    current = ident(expected['pid'])
    assert current and current['state'] != 'Z' and current['start_ticks'] == expected['start_ticks']
    return current


def fdinfo(pid, fd):
    lines = Path(f'/proc/{pid}/fdinfo/{fd}').read_text().splitlines()
    d = dict(line.split(':', 1) for line in lines)
    return dict(position=int(d['pos']), flags=int(d['flags'].strip(), 8),
                inode=int(d['ino']), mount_id=int(d['mnt_id']))


def main():
    start, own = time.monotonic(), digest(__file__)
    pins = {}
    def pin(path, wanted):
        path = Path(path)
        assert digest(path) == wanted, str(path)
        pins[str(path.relative_to(ROOT))] = wanted
    launch_path = OUT / 'search_evidence_keeper_launch_1655.json'
    baseline_path = OUT / 'live_seed23_24_authenticated_baseline_20261016.json'
    terminal_path = OUT / 'terminal_seed21_22_metadata_20261016.json'
    for p, h in [(launch_path, LAUNCH), (baseline_path, BASELINE), (terminal_path, TERMINAL),
                 (ROOT / '.work/sl3_F_2/admitted_tau18.json', MANIFEST),
                 (ROOT / '.work/sl3_F_2/launch_retained_epoch21_next_20261016.py', LAUNCHER),
                 (ROOT / 'code/sl3_F_2/retain_search_memfds_next.py', KEEPER),
                 (ROOT / 'code/sl3_F_2/audit_seed21_22_terminal_metadata_20261016.py', 'a6e3b2f1bbf6214760465d8586d95ab21572e4eba98c7ca40d4b29b302b9047b'),
                 (ROOT / 'code/sl3_F_2/audit_retained_full_search.py', '010bd3404f7541174b6d765f31491058c01fec83accda5ff1334a6f9bb0edd98')]:
        pin(p, h)
    launch, baseline, terminal = [json.loads(p.read_text()) for p in [launch_path, baseline_path, terminal_path]]
    assert launch['status'] == 'READ_ONLY_SEARCH_EVIDENCE_MEMFDS_RETAINED'
    assert launch['source_sha256'] == KEEPER and launch['baseline_sha256'] == BASELINE
    assert Path(launch['baseline']) == baseline_path
    assert baseline['status'] == 'LIVE_CAPTURE_AUTHENTICATED_FORMULA_AND_CONTINUITY_PASS'
    assert baseline['manifest_sha256'] == MANIFEST and baseline['auditor_sha256'] == pins['code/sl3_F_2/audit_retained_full_search.py']
    assert terminal['status'] == 'SEED21_22_TERMINAL_TIMEOUTS_AND_ORIGINAL_RAM_METADATA_PASS'
    assert terminal['current_manifest_sha256'] == MANIFEST
    assert {s['seed'] for s in terminal['searches']} == {21, 22}
    old_processes = []
    for r in terminal['searches']:
        sp = ROOT / r['source_status']
        pin(sp, r['source_status_sha256'])
        state = json.loads(sp.read_text())
        ep = sp.parent / 'events.jsonl'
        pin(ep, r['source_events_sha256'])
        events = [json.loads(line) for line in ep.read_text().splitlines()]
        end = [e['terminal'] for e in events if 'terminal' in e][-1]
        assert state['status'] == end['status'] == 'UNKNOWN_TIMEOUT'
        assert state['epoch'] == end['epoch'] == 21 and state['cnf_sha256'] == end['cnf_sha256'] == CNF
        assert state['variables'] == 1282879 and state['clauses'] == 3513931 and state['elapsed_s'] >= 14400
        assert state['new_rank_claim'] is None and not state.get('capture_errors')
        assert not (sp.parent / 'decomposition.json').exists()
        assert [e['epoch'] for e in events if 'admitted' in e] == list(range(1, 22))
        for role, p in r['original_processes'].items():
            expected = p['expected']
            current = ident(expected['pid'])
            assert state[role] == expected['pid'] and p['original_identity_exited']
            assert current is None or current['start_ticks'] != expected['start_ticks']
            old_processes.append(dict(seed=r['seed'], role=role, expected=expected,
                                      original_identity_exited=True, current=current))
    assert len(old_processes) == 6

    # All three older evidence keepers and their original inodes are retained.
    old_keepers = []
    for name in ['search_evidence_keeper_launch.json', 'search_evidence_keeper_launch_0853.json',
                 'search_evidence_keeper_launch_1254.json']:
        p = OUT / name
        pin(p, digest(p))
        old = json.loads(p.read_text())
        keeper = old['keeper_process']
        current = same_identity(keeper)
        assert not Path(old['release_marker']).exists()
        fds = []
        for search in old['searches']:
            for role, e in search['files'].items():
                path = Path(e['keeper_path'])
                st, info = path.stat(), fdinfo(keeper['pid'], e['descriptor'])
                assert (st.st_dev, st.st_ino) == (e['device'], e['inode'])
                assert info['inode'] == e['inode'] and info['position'] == 0
                assert info['flags'] & os.O_ACCMODE == os.O_RDONLY and st.st_size >= e['bytes_at_launch']
                assert f'memfd:{NAMES[role]} ' in str(path.readlink())
                fds.append(dict(role=role, device=st.st_dev, inode=st.st_ino,
                                read_only=True, position=0, original_inode_retained=True))
        assert len(fds) == 8
        old_keepers.append(dict(process=current, release_marker_absent=True, retained_descriptors=fds))
    manifest = json.loads((ROOT / '.work/sl3_F_2/admitted_tau18.json').read_text())
    assert len(manifest) == 21 and manifest[-1]['full_cnf_sha256'] == CNF
    ram_holders = []
    for entry in manifest:
        p = Path(entry['clauses_file'])
        assert p.is_file()
        if str(p).startswith('/proc/'):
            pid = int(p.parts[2])
            current = ident(pid)
            assert current and current['state'] != 'Z'
            st = p.stat()
            ram_holders.append(dict(process=current, descriptor=int(p.name), device=st.st_dev,
                                    inode=st.st_ino, bytes=st.st_size,
                                    anonymous_ram_reference_present='memfd:' in str(p.readlink())))
            assert ram_holders[-1]['anonymous_ram_reference_present']
    assert {r['process']['pid'] for r in ram_holders} == {2606401, 3019015, 298599}

    keeper = launch['keeper_process']
    assert keeper == dict(pid=476313, start_ticks=196194329)
    same_identity(keeper)
    release = ROOT / '.work/sl3_F_2/release_search_evidence_keeper_20261016_1655'
    assert Path(launch['release_marker']) == release and not release.exists()
    command = Path(f"/proc/{keeper['pid']}/cmdline").read_bytes().rstrip(b'\0').decode().split('\0')
    assert 'code/sl3_F_2/retain_search_memfds_next.py' in command
    for option, expected in [('--baseline', str(baseline_path.relative_to(ROOT))),
                             ('--out', str(launch_path.relative_to(ROOT))),
                             ('--status', 'results/sl3_F_2/campaign_20261016/search_evidence_keeper_status_1655.json'),
                             ('--release', str(release.relative_to(ROOT)))]:
        assert command[command.index(option)+1] == expected
    assert command[command.index('--seeds')+1:command.index('--seeds')+3] == ['23', '24']
    assert {r['seed'] for r in launch['searches']} == {23, 24}
    observed, pairs = [], set()
    driver_pins = None
    for search in launch['searches']:
        seed = search['seed']
        prior = next(r for r in baseline['searches'] if r['seed'] == seed)
        sp = Path(search['source_status'])
        state = json.loads(sp.read_text())
        assert state['status'] == 'RUNNING' and state['seed'] == seed and state['rank'] == 18
        assert state['epoch'] == search['epoch_at_launch'] == prior['epoch'] == 21
        assert state['cnf_sha256'] == search['formula_sha256_at_launch'] == prior['authenticated_full_cnf_sha256'] == CNF
        assert state['variables'] == prior['variables'] == 1282879 and state['clauses'] == prior['clauses'] == 3513931
        assert search['formula_body_bytes_at_launch'] == prior['authenticated_body_bytes'] == 78040933
        lp = sp.parent / 'launch.json'
        pin(lp, digest(lp))
        lr = json.loads(lp.read_text())
        assert lr['launcher_sha256'] == LAUNCHER and lr['seed'] == seed and lr['manifest_sha256'] == MANIFEST
        assert lr['budget_seconds'] == 14400 and lr['memory_available_kib'] >= 26*1024**2
        assert lr['old_strict_checker_executable_untouched'] and lr['previous_searches_not_restarted']
        assert not Path(lr['release_marker']).exists()
        strict = ROOT / f'.work/sl3_F_2/strict_seed{seed}_retained_20261016_1655/check_positive_lrat'
        assert Path(lr['strict_checker_executable']) == strict and strict.is_file() and os.access(strict, os.X_OK)
        assert strict != ROOT / '.work/sl3_F_2/check_positive_lrat'
        if driver_pins is None:
            driver_pins = lr['unchanged_driver_source_pins']
            for name, h in driver_pins.items():
                pin(ROOT / 'code/sl3_F_2' / name, h)
        else:
            assert driver_pins == lr['unchanged_driver_source_pins']
        ids = {}
        for role, p in search['original_processes'].items():
            assert p == {k: prior['original_process_identities'][role][k] for k in ('pid', 'start_ticks')}
            assert state[role] == p['pid']
            ids[role] = same_identity(p)
            cmd = Path(f"/proc/{p['pid']}/cmdline").read_bytes().rstrip(b'\0').decode().split('\0')
            if role == 'controller_pid':
                assert '.work/sl3_F_2/launch_retained_epoch21_next_20261016.py' in cmd and cmd[-2:] == ['--seed', str(seed)]
                assert lr['controller_pid'] == p['pid'] and lr['controller_start_ticks'] == p['start_ticks']
            elif role == 'solver_pid':
                assert cmd[0].endswith('/live_cadical') and cmd[-1] == str(seed)
                assert os.sched_getaffinity(p['pid']) == {lr['solver_cpu']}
            else:
                assert cmd[0].endswith('/live_rup_check')
                assert os.sched_getaffinity(p['pid']) == {lr['checker_cpu']}
            ids[role]['command'] = cmd
        assert (lr['solver_cpu'], lr['checker_cpu']) == ({23: (24, 25), 24: (16, 17)}[seed])
        files = {}
        assert set(search['files']) == set(NAMES)
        for role, e in search['files'].items():
            kp, op = Path(e['keeper_path']), Path(e['original_path'])
            pair = e['device'], e['inode']
            assert pair not in pairs
            pairs.add(pair)
            before = fdinfo(keeper['pid'], e['descriptor'])
            a, b = kp.stat(), op.stat()
            assert kp == Path(f"/proc/{keeper['pid']}/fd/{e['descriptor']}")
            assert f'memfd:{NAMES[role]} ' in str(kp.readlink())
            assert (a.st_dev, a.st_ino) == (b.st_dev, b.st_ino) == pair
            assert before['inode'] == e['inode'] and before['position'] == 0
            assert before['flags'] & os.O_ACCMODE == os.O_RDONLY and a.st_size >= e['bytes_at_launch']
            if role == 'authenticated_axioms':
                assert a.st_size == 78040933
            assert fdinfo(keeper['pid'], e['descriptor']) == before
            files[role] = dict(device=a.st_dev, inode=a.st_ino, bytes_at_launch=e['bytes_at_launch'],
                               bytes_observed=a.st_size, read_only=True, keeper_position=0,
                               unchanged_original_inode=True)
        observed.append(dict(seed=seed, observed_status_utc=state['observed_utc'], status=state['status'],
                             epoch=21, original_processes=ids, retained_files=files))
    assert len(pairs) == 8 and same_identity(keeper)
    assert not release.exists()
    for p, h in pins.items():
        assert digest(ROOT / p) == h, p
    assert digest(__file__) == own
    out = dict(status='INDEPENDENT_SUPPLEMENTARY_SEEDS23_24_AND_KEEPER_METADATA_ONLY_PASS',
               observed_utc=datetime.now(timezone.utc).isoformat(), audit_source_sha256=own,
               authenticated_source_and_metadata_pins=pins, old_seed21_22_original_processes=old_processes,
               old_seed21_22_status='UNKNOWN_TIMEOUT', all3_older_evidence_keepers=old_keepers,
               all3_admitted_guard_RAM_holders=ram_holders, new_keeper_process=keeper,
               new_keeper_unchanged_source_sha256=KEEPER, keeper_command=command, searches=observed,
               current_manifest_sha256=MANIFEST, epoch=21, variables=1282879, clauses=3513931,
               formula_sha256_inherited_from_authenticated_baseline=CNF,
               full_formula_or_axioms_not_rehashed_by_this_metadata_audit=True,
               all8_new_retained_descriptors_read_only_and_position_zero=True,
               distinct_new_strict_executable_paths_and_unchanged_cached_driver_sources=True,
               fresh_supplementary_searches_not_restarts_of_old_original_identities=True,
               no_proof_axiom_clause_or_solver_checker_log_body_opened_read_hashed_copied_or_written=True,
               no_compile_process_signal_command_restart_release_or_descriptor_mutation=True,
               terminal_UNSAT_proof_validation_performed=False, global_rank_claim=None,
               certified_interval=[18, 19], seconds=time.monotonic()-start)
    destination = OUT / 'independent_search_evidence_keeper_1655_audit.json'
    assert not destination.exists()
    destination.write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
