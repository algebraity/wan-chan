"""Bounded fixed-first-code queries; retain static negative histories in RAM."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import threading
import time

from ram_cdcl import REPO, utc, write_all

SPEC = REPO / 'proofs/sl3_F_2/flag_near5_twelve_first_code18'
PINS = {
    'data.json': '9da98fdb591429acd06104a90e9bf578762b63a160f70b27f328f0f1709a6b49',
    'query.py': '128462473b23aa580734af6c9fccee5130d0d21053360e0142c037b2413be0dc',
    'verify.py': '012b9345d8a03da962a35121cc3e29237772190af2bd4b71a7719b3d3b517cba',
    'independent_audit.py': '18775dedaa42b386275edf1f5e4d0859e01142e262bbe44bd6c5aa73458c5f57',
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', required=True)
    parser.add_argument('--release', required=True)
    parser.add_argument('--seconds', type=float, default=60)
    parser.add_argument('--cpus', default='26,28,29,30')
    parser.add_argument('--proof-mib', type=int, default=512)
    args = parser.parse_args()
    cpus = [int(c) for c in args.cpus.split(',')]
    assert cpus and len(cpus) == len(set(cpus)) and args.seconds > 0 and args.proof_mib > 0
    out = Path(args.out).resolve()
    out.mkdir(parents=True, exist_ok=True)
    release = Path(args.release).resolve()
    assert not release.exists()
    assert not (out / 'status.json').exists(), 'Use a fresh output directory.'
    for name, digest in PINS.items():
        assert sha(SPEC / name) == digest, name
    peer = json.loads((SPEC / 'independent_audit.json').read_text())
    assert 'PASS' in peer['status']
    query = load_module('fixed_first_query', SPEC / 'query.py')
    strict = REPO / '.work/sl3_F_2/check_positive_lrat'
    assert strict.is_file()
    state = dict(status='CHECKING_CONTROLS', started_utc=utc(), holder_pid=os.getpid(),
                 release_file=str(release), seconds_per_case=args.seconds, cpus=cpus,
                 maximum_proof_bytes_per_case=args.proof_mib * 1024**2,
                 case_count=20, completed=[], pins=PINS, driver_sha256=sha(Path(__file__)),
                 capture_source_sha256=sha(REPO / 'code/sl3_F_2/ram_capture.py'),
                 strict_checker_source_sha256=sha(REPO / 'code/sl3_F_2/check_positive_lrat.cpp'),
                 strict_checker_binary_sha256=sha(strict), proof_storage='anonymous RAM memfds',
                 formal_status='PENDING_LEAN_ENCODER_REPLAY_AND_COMPLETE_CASE_COVER',
                 scope='Fixed first-factor rank13 actual FLAG restrictions; no global rank claim',
                 global_rank_claim=None)
    lock = threading.Lock()
    held = []

    def save():
        temp = out / 'status.json.next'
        temp.write_text(json.dumps(state, indent=2) + '\n')
        os.replace(temp, out / 'status.json')

    def capture_case(encoded, directory, cpu, index):
        # A private module instance leaves the frozen capture helper and every
        # other running process unchanged. Only its proof writer gains a cap.
        capture = load_module('bounded_capture_' + str(index), REPO / 'code/sl3_F_2/ram_capture.py')
        original_write = capture.write_all

        def bounded_write(fd, data):
            if 'memfd:sl3-lrat-lean-transient' in os.readlink('/proc/self/fd/' + str(fd)):
                if os.fstat(fd).st_size + len(data) > args.proof_mib * 1024**2:
                    raise RuntimeError('static proof RAM cap exceeded')
            original_write(fd, data)

        capture.write_all = bounded_write

        def started(record):
            (directory / 'status.json').write_text(json.dumps(dict(record, case_index=index,
                 status='RUNNING', global_rank_claim=None), indent=2) + '\n')

        result = capture.solve_cnf_capture(encoded['nvars'], encoded['clauses'],
                    timeout=args.seconds, cpu=cpu, on_started=started, validate_sat=True)
        fd = result.pop('proof_fd', None)
        if fd is not None:
            with lock:
                held.append(fd)
        model = result.pop('model', None)
        result.pop('solver_output', None)
        result.update(case_index=index, global_rank_claim=None, formal_status=state['formal_status'])
        assert result['cnf_sha256'] == query.cnf_sha256(encoded)
        if result['status'] == 'SAT_CNF_VERIFIED':
            decoded = query.verify_model(encoded, model)
            (directory / 'restriction_witness.json').write_text(json.dumps(decoded, indent=2) + '\n')
            result['status'] = 'SAT_ACTUAL196_RESTRICTION_VERIFIED_NO_FULL18_CLAIM'
        elif fd is not None:
            # Retain even a strict-replay failure for inspection. The old
            # streaming checker alone never authorizes a negative conclusion.
            cnf = os.memfd_create('sl3-middle12-static-cnf')
            with lock:
                held.append(cnf)
            text = f"p cnf {encoded['nvars']} {len(encoded['clauses'])}\n"
            text += ''.join(' '.join(map(str, c)) + ' 0\n' for c in encoded['clauses'])
            write_all(cnf, text.encode())
            result['cnf_path'] = f'/proc/{os.getpid()}/fd/{cnf}'
            assert hashlib.sha256(text.encode()).hexdigest() == result['cnf_sha256']
            checked = subprocess.run([str(strict), result['cnf_path'], result['proof_path']],
                                      capture_output=True, text=True, timeout=180)
            result.update(strict_checker_exit=checked.returncode,
                          strict_checker_output=checked.stdout + checked.stderr)
            result['status'] = ('UNSAT_STATIC_STRICT_VERIFIED_PENDING_LEAN_AND_COVER'
                if checked.returncode == 0 and 'c VERIFIED_POSITIVE_LRAT' in checked.stdout
                else 'NEGATIVE_RETAINED_STRICT_REPLAY_FAILED')
        (directory / 'status.json').write_text(json.dumps(result, indent=2) + '\n')
        (directory / 'REPORT.md').write_text(
            '# Fixed first-code restriction query\n\n'
            f"Case {index}: {result['status']}. The query ran from {result['started_utc']} "
            f"to {result['stopped_utc']} with {result['variables']} variables and "
            f"{result['clauses']} clauses ({result['elapsed_s']} seconds).\n\n"
            'Every positive model is checked on all 196 actual coefficients. '
            'Negative histories remain in RAM for Lean replay and case-cover composition. '
            'The certified global rank interval remains 18–19. See [status.json](status.json).\n')
        return result

    save()
    # Genuine positive control is checked algebraically and clause by clause
    # by the frozen encoder before any solver query begins.
    control, info = query.controls()
    query.verify_model(control, control['model'])
    state.update(status='RUNNING', genuine_actual196_control_verified=True,
                 genuine_control_source_sha256=info['source_sha256'])
    save()

    def bucket(k):
        for index in range(k, 20, len(cpus)):
            directory = out / f'case_{index:02}'
            directory.mkdir()
            result = capture_case(query.encode_case(index), directory, cpus[k], index)
            summary = {key: result.get(key) for key in ('case_index', 'status', 'started_utc',
                'stopped_utc', 'variables', 'clauses', 'cnf_sha256', 'elapsed_s', 'proof_bytes')}
            with lock:
                state['completed'].append(summary)
                save()
            print(json.dumps(summary), flush=True)

    try:
        with ThreadPoolExecutor(max_workers=len(cpus)) as pool:
            list(pool.map(bucket, range(len(cpus))))
        state.update(status='CASES_FINISHED_PENDING_REVIEW', stopped_utc=utc(), retained_proofs=len(held)//2)
        save()
        (out / 'REPORT.md').write_text(
            '# Twenty middle-twelve first-code queries\n\n'
            f"The bounded batch ran from {state['started_utc']} to {state['stopped_utc']}. "
            'All twenty queries use the independently reviewed fixed-first-code encoder. '
            'Each leaves all 182 opposite factor bits free and checks 196 actual coefficients.\n\n'
            'Results, times, exact sizes, formula hashes and RAM proof handles are in '
            '[status.json](status.json) and the twenty case subdirectories. '
            'Every negative still requires Lean replay and the actual complete case cover. '
            'The global rank interval remains 18–19.\n')
        print(json.dumps(dict(status=state['status'], retained_proofs=state['retained_proofs'])), flush=True)
    except BaseException as error:
        state.update(status='DRIVER_FAILED_RETAINING_AVAILABLE_NEGATIVES', error=repr(error), stopped_utc=utc())
        save()
        raise
    finally:
        if held:
            state['proof_holder_alive'] = True
            save()
            while not release.exists():
                time.sleep(1)
            for fd in held:
                os.close(fd)
            state.update(proof_holder_alive=False, proof_released_utc=utc())
            save()


if __name__ == '__main__':
    main()
