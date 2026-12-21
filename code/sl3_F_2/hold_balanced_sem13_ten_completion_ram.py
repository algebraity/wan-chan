"""Bounded full balanced SEM13 point-ten queries with retained RAM-only certificates.

This diagnostic runner requires a root-reviewed frozen encoder. A strict
negative still needs the complete Lean encoding and case-cover implication.
"""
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

SPEC = REPO / 'proofs/sl3_F_2/semisimple_near5_thirteen_ten_completion_query18'
STRICT_SHA = '3ab378b24de5f68200f4d1ae413c0bac200f1b7850523fbeb0af7a258d5ea04d'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    value = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(value)
    return value


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--review', type=Path, required=True)
    parser.add_argument('--cases', type=Path, required=True)
    parser.add_argument('--out', type=Path, required=True)
    parser.add_argument('--release', type=Path, required=True)
    parser.add_argument('--seconds', type=float, default=30)
    parser.add_argument('--proof-mib', type=int, default=256)
    parser.add_argument('--cpus', default='26,28,29,30')
    args = parser.parse_args()
    cpus = [int(c) for c in args.cpus.split(',')]
    assert cpus and len(set(cpus)) == len(cpus)
    assert args.seconds > 0 and args.proof_mib > 0
    review = json.loads(args.review.read_text())
    assert review['status'] == 'FULL512_BALANCED_SEM13_ENCODER_INDEPENDENT_AND_ROOT_REPLAY_PASS_LEAN_PENDING'
    assert review['all_original_full_factor_lifts_retained'] is True
    for filename, digest in review['pins'].items():
        assert Path(filename).name == filename and sha(SPEC / filename) == digest, filename
    assert {'query.py', 'input.json'} <= set(review['pins'])
    jobs = json.loads(args.cases.read_text())
    fields = {'profile', 'frame', 'inside_nine'}
    assert jobs and all(set(job) == fields for job in jobs)
    assert len({tuple(sorted(job.items())) for job in jobs}) == len(jobs)
    query = module('balanced_sem13_ten_full_query', SPEC / 'query.py')
    # Validate every case before creating a solver or mutating runtime state.
    for job in jobs:
        query.factor_expressions(job['profile'], job['frame'])
        assert type(job['inside_nine']) is bool
    assert sha(REPO/'code/sl3_F_2/ram_capture.py') == '2f59623f01976fc6cbae8e42494a298029b9dc58863f130f54e5def94a16eda5'
    strict = REPO / '.work/sl3_F_2/check_positive_lrat'
    assert sha(strict) == STRICT_SHA
    out, release = args.out.resolve(), args.release.resolve()
    assert not release.exists() and not (out / 'status.json').exists()
    out.mkdir(parents=True, exist_ok=True)
    state = dict(status='CHECKING_CONTROLS', started_utc=utc(), holder_pid=os.getpid(),
        release_file=str(release), case_count=len(jobs), cases=jobs, completed=[],
        seconds_per_case=args.seconds, maximum_proof_bytes_per_case=args.proof_mib * 1024**2,
        cpus=cpus, encoder_pins=review['pins'], root_review=str(args.review),
        root_review_sha256=sha(args.review), cases_sha256=sha(args.cases),
        driver_sha256=sha(Path(__file__)), capture_source_sha256=sha(REPO/'code/sl3_F_2/ram_capture.py'),
        strict_checker_binary_sha256=STRICT_SHA, proof_storage='anonymous RAM memfds',
        actual_equations=512, original_factor_coordinates=248,
        formal_status='PENDING_LEAN_FULL_ENCODER_AND_COMPLETE_CASE_COVER',
        global_rank_claim=None)
    lock, held = threading.Lock(), []

    def save():
        temporary = out / 'status.json.next'
        temporary.write_text(json.dumps(state, indent=2)+'\n')
        os.replace(temporary, out / 'status.json')

    def run_one(index, cpu):
        job = jobs[index]
        q = query.encode_case(**job)
        assert q.target_is_actual and len(q.coefficient_variables) == 248
        directory = out / f'case_{index:04d}'
        directory.mkdir()
        capture = module('balanced_sem13_capture_'+str(index), REPO/'code/sl3_F_2/ram_capture.py')
        original_write = capture.write_all

        def bounded_write(fd, data):
            if 'memfd:sl3-lrat-lean-transient' in os.readlink('/proc/self/fd/'+str(fd)):
                if os.fstat(fd).st_size + len(data) > args.proof_mib * 1024**2:
                    raise RuntimeError('static proof RAM cap exceeded')
            original_write(fd, data)

        capture.write_all = bounded_write

        def started(record):
            (directory/'status.json').write_text(json.dumps(dict(record,
                case_index=index, parameters=job, status='RUNNING', global_rank_claim=None), indent=2)+'\n')

        result = capture.solve_cnf_capture(q.nvars, q.clauses, timeout=args.seconds,
            cpu=cpu, on_started=started, validate_sat=True)
        fd = result.pop('proof_fd', None)
        if fd is not None:
            with lock:
                held.append(fd)
        model = result.pop('model', None)
        result.pop('solver_output', None)
        result.update(case_index=index, parameters=job, global_rank_claim=None,
            formal_status=state['formal_status'])
        assert result['cnf_sha256'] == q.cnf_hash()
        if result['status'] == 'SAT_CNF_VERIFIED':
            decoded = query.verify_model(q, model)
            assert decoded['target_is_actual'] is True
            assert len(decoded['terms']) == 18
            (directory/'full_tensor_witness.json').write_text(json.dumps(decoded, indent=2)+'\n')
            result['status'] = 'SAT_ACTUAL_FULL512_EIGHTEEN_TERMS_RECHECK_REQUIRED'
        elif fd is not None:
            cnf = os.memfd_create('sl3-balanced-sem13-ten-full-original-cnf')
            with lock:
                held.append(cnf)
            body = ''.join(q.dimacs_lines()).encode()
            assert hashlib.sha256(body).hexdigest() == result['cnf_sha256']
            write_all(cnf, body)
            result['cnf_path'] = f'/proc/{os.getpid()}/fd/{cnf}'
            checked = subprocess.run([str(strict), result['cnf_path'], result['proof_path']],
                capture_output=True, text=True, timeout=180)
            result.update(strict_checker_exit=checked.returncode,
                strict_checker_output=checked.stdout+checked.stderr)
            result['status'] = ('UNSAT_STATIC_STRICT_VERIFIED_PENDING_LEAN_AND_COVER'
                if checked.returncode == 0 and 'c VERIFIED_POSITIVE_LRAT' in checked.stdout
                else 'NEGATIVE_RETAINED_STRICT_REPLAY_FAILED')
        (directory/'status.json').write_text(json.dumps(result, indent=2)+'\n')
        (directory/'REPORT.md').write_text('# Full balanced SEM13 point-ten completion query\n\n'
            f"Case {index}: {result['status']}. Started {result['started_utc']}, stopped "
            f"{result['stopped_utc']}; {result['variables']} variables and {result['clauses']} clauses.\n\n"
            'All512 actual coefficients and all original factor lifts are encoded. '
            'A negative still needs Lean encoding replay and the complete cover; a positive '
            'must receive an independent physical tensor recheck. See [status.json](status.json). '
            'The certified global interval remains18–19.\n')
        return {key: result.get(key) for key in ('case_index', 'parameters', 'status',
            'started_utc', 'stopped_utc', 'variables', 'clauses', 'cnf_sha256', 'elapsed_s', 'proof_bytes')}

    save()
    control, model = query.G.generic_tau19_control()
    checked = query.G.verify_model(control, model)
    assert checked['target_is_actual'] and len(checked['terms']) == 19
    state.update(status='RUNNING', actual19_generic_gadget_control_pass=True,
        actual18_branch_positive_control_claim=False)
    save()

    def bucket(k):
        for index in range(k, len(jobs), len(cpus)):
            result = run_one(index, cpus[k])
            with lock:
                state['completed'].append(result)
                save()
            print(json.dumps(result), flush=True)

    try:
        with ThreadPoolExecutor(max_workers=len(cpus)) as pool:
            list(pool.map(bucket, range(len(cpus))))
        state.update(status='BOUNDED_CASES_FINISHED_PENDING_REVIEW', stopped_utc=utc(),
            retained_descriptors=len(held), completed_case_cover=False)
        save()
        (out/'REPORT.md').write_text('# Bounded full balanced SEM13 point-ten queries\n\n'
            f"The batch ran from {state['started_utc']} to {state['stopped_utc']}. "
            f"It examined {len(jobs)} necessary full18-term branches, retaining every original lift "
            'and all512 actual tensor equations. This bounded selection is not a complete cover.\n\n'
            'Each negative requires Lean replay and actual cover composition. '
            'RAM handles, exact sizes, hashes and outcomes appear in [status.json](status.json). '
            'No global rank change is claimed.\n')
        print(json.dumps(dict(status=state['status'], retained_descriptors=len(held))), flush=True)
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
