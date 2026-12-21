"""Bounded middle-ten completion queries; retain every available negative in RAM."""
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

SPEC = REPO / 'proofs/sl3_F_2/flag_minimal_live13_ten_completion_query18'
REPRESENTATIVES = [0, 1, 2, 3, 4, 5, 10, 14, 26, 27]
PINS = {
    'data.json': '9949d9c9d04a60d7961dae1f36388eb84bade03161f8e0ecf8ee1a7d05bf7275',
    'query.py': '2198f222fa9b5e0bba4696a0d518cf839f82f027179c03ba646929ffbc4d90af',
    'verify.py': '6ebf26b7eb475b36c03b5ead33e8288ba5bee929b8a0a212b41298c5e18475e0',
    'independent_audit.py': 'aa113654bca9a2da9462daaf12f45877213c7447c4b51d7d94d36a45e2a035b1',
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
    query = load_module('middle_ten_completion_query', SPEC / 'query.py')
    strict = REPO / '.work/sl3_F_2/check_positive_lrat'
    assert strict.is_file()
    state = dict(status='CHECKING_CONTROLS', started_utc=utc(), holder_pid=os.getpid(),
                 release_file=str(release), seconds_per_case=args.seconds, cpus=cpus,
                 maximum_proof_bytes_per_case=args.proof_mib * 1024**2,
                 case_count=len(REPRESENTATIVES), representatives=REPRESENTATIVES, completed=[], pins=PINS, driver_sha256=sha(Path(__file__)),
                 capture_source_sha256=sha(REPO / 'code/sl3_F_2/ram_capture.py'),
                 strict_checker_source_sha256=sha(REPO / 'code/sl3_F_2/check_positive_lrat.cpp'),
                 strict_checker_binary_sha256=sha(strict), proof_storage='anonymous RAM memfds',
                 formal_status='PENDING_LEAN_ENCODER_REPLAY_AND_COMPLETE_CASE_COVER',
                 scope='Necessary middle10 completion relaxation; 182 opposite bits and six common-line bits free; no global rank claim',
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
            result['status'] = 'SAT_ACTUAL196_AND_NECESSARY_COMPLETION_GUARDS_VERIFIED_NO_FULL18_CLAIM'
        elif fd is not None:
            # Retain even a strict-replay failure for inspection. The old
            # streaming checker alone never authorizes a negative conclusion.
            cnf = os.memfd_create('sl3-middle10-completion-static-cnf')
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
            '# Middle-ten necessary-completion query\n\n'
            f"Case {index}: {result['status']}. The query ran from {result['started_utc']} "
            f"to {result['stopped_utc']} with {result['variables']} variables and "
            f"{result['clauses']} clauses ({result['elapsed_s']} seconds).\n\n"
            'Every positive model is checked on all 196 actual coefficients, scalar guards and common-line bits. '
            'Negative histories remain in RAM for Lean replay and case-cover composition. '
            'The certified global rank interval remains 18–19. See [status.json](status.json).\n')
        return result

    save()
    # Synthetic controls enforce all completion guards. Genuine controls
    # validate the actual target and gadgets with completion guards DISABLED.
    for index in REPRESENTATIVES:
        control, info = query.synthetic_control(index)
        assert control['enforce_completion_guards'] is True
        query.verify_model(control, control['model'])
    genuine_info = []
    for control, info in query.genuine_controls():
        assert control['enforce_completion_guards'] is False
        assert info['completion_guards_enforced'] is False
        query.verify_model(control, control['model'])
        genuine_info.append(info)
    state.update(status='RUNNING', synthetic_full_guard_controls=len(REPRESENTATIVES),
                 genuine_actual196_gadget_controls=len(genuine_info),
                 genuine_control_completion_guards_enforced=False,
                 genuine_control_source_sha256=genuine_info[0]['source_sha256'])
    save()

    def bucket(k):
        for index in REPRESENTATIVES[k::len(cpus)]:
            directory = out / f'case_{index:02}'
            directory.mkdir()
            encoded = query.encode_case(index)
            assert encoded['enforce_completion_guards'] is True
            result = capture_case(encoded, directory, cpus[k], index)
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
            '# Ten middle-ten necessary-completion queries\n\n'
            f"The bounded batch ran from {state['started_utc']} to {state['stopped_utc']}. "
            'All ten representative queries use the independently reviewed necessary-completion encoder. '
            'Each leaves all 182 opposite factor bits and six common-line bits free, checks 196 actual coefficients and enforces every completion guard.\n\n'
            'Results, times, exact sizes, formula hashes and RAM proof handles are in '
            '[status.json](status.json) and the ten case subdirectories. '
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
