"""Meaningful incremental, restoration, tamper and RAM-limit controls.

No bound on a tensor follows from these small wrapper controls. All proof
streams, final CNFs and normalized LRAT certificates stay in anonymous RAM.
"""
import argparse
import gzip
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import time
from datetime import datetime, timezone

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT/'code/search'))
from live_cube_runner import CHECKER as LIVE_CHECKER, clause_bytes, read_fd, write_all
from live_proof_ram import CapturedRoot, final_cnf_memfd, normalize_live_lrat

LRAT_CHECKER = ROOT/'code/sat/drat-trim/lrat-check'
STRICT_CHECKER = ROOT/'.work/sl3_F_2/check_positive_lrat'


def utc():
    return datetime.now(timezone.utc).isoformat()


def memfd(name, data):
    fd = os.memfd_create(name)
    write_all(fd, data)
    return fd


def path(fd):
    return f'/proc/{os.getpid()}/fd/{fd}'


def check_lrat(cnf, proof):
    run = subprocess.run([str(STRICT_CHECKER), path(cnf), path(proof)],
                         capture_output=True, text=True, timeout=10)
    text = run.stdout + run.stderr
    return run.returncode == 0 and 'c VERIFIED_POSITIVE_LRAT' in text


def synthetic(stream, cnf, expected, normalize_expected):
    fds = []
    try:
        fds.append(memfd('control-plain-live-proof', stream.encode()))
        fds.append(memfd('control-authenticated-originals', cnf.split(b'\n', 1)[1]))
        with open(path(fds[0]), 'rb') as source:
            run = subprocess.run([str(LIVE_CHECKER), path(fds[1])], stdin=source,
                                 capture_output=True, text=True, timeout=10)
        assert (run.returncode == 0) == expected
        fds.append(memfd('control-live-gzip', gzip.compress(stream.encode(), mtime=0)))
        fds.append(memfd('control-final-dimacs', cnf))
        fds.append(memfd('control-standard-lrat', b''))
        try:
            result = normalize_live_lrat(path(fds[2]), path(fds[3]), fds[4])
            normalized = True
        except (AssertionError, ValueError, StopIteration):
            result, normalized = None, False
        assert normalized == normalize_expected
        checked = check_lrat(fds[3], fds[4]) if normalized else False
        assert checked == expected
        legacy = subprocess.run([str(LRAT_CHECKER), path(fds[3]), path(fds[4])],
                                capture_output=True, text=True, timeout=10) if normalized else None
        return dict(live_checker_pass=run.returncode == 0,
                    normalizer_pass=normalized, strict_lrat_checker_pass=checked,
                    legacy_checker_exit=legacy.returncode if legacy else None,
                    normalization=result)
    finally:
        for fd in fds:
            os.close(fd)


def captured(cpu, kind):
    started, tick = utc(), time.monotonic()
    if kind == 'incremental_unsat':
        base = [[1, 2], [-1]]
        leaf = CapturedRoot(cpu, 2, clause_bytes(base), len(base), [1, 2],
                            start_run=False)
        leaf.add_packet(1, [[-2]], 2)
    elif kind == 'sat_control':
        leaf = CapturedRoot(cpu, 1, clause_bytes([[1]]), 1, [1])
    else:
        leaf = CapturedRoot(cpu, 1, clause_bytes([[1], [-1]]), 2, [1],
                            max_compressed_bytes=1)
    fds = []
    try:
        leaf.solver.wait(timeout=10)
        leaf.checker.wait(timeout=10)
        leaf.capture_thread.join(timeout=10)
        assert not leaf.capture_thread.is_alive()
        if kind == 'ram_limit':
            assert leaf.capture_errors and not leaf.capture_finished
            assert leaf.checker.returncode != 0
            try:
                leaf.capture_info()
            except AssertionError:
                pass
            else:
                raise AssertionError('failed capture accepted')
            return dict(kind=kind, started_utc=started, stopped_utc=utc(),
                        elapsed_s=time.monotonic()-tick,
                        failure_correctly_rejected=True,
                        capture_errors=leaf.capture_errors)
        info = leaf.capture_info()
        solved, checked = read_fd(leaf.slog), read_fd(leaf.clog)
        if kind == 'sat_control':
            assert leaf.solver.returncode == 10 and leaf.checker.returncode == 0
            assert 'CHECKED_SAT_STREAM' in checked
            model = [int(v) for line in solved.splitlines() if line.startswith('v ')
                     for v in line.split()[1:] if v != '0']
            assert 1 in model
        else:
            assert leaf.solver.returncode == 20 and leaf.checker.returncode == 0
            assert 'c VERIFIED ' in checked
            fds.append(final_cnf_memfd(leaf, 2, 3))
            fds.append(memfd('captured-normalized-lrat', b''))
            normalized = normalize_live_lrat(info['proof_path'], path(fds[0]), fds[1])
            assert check_lrat(fds[0], fds[1])
            info.update(normalized)
        # These tiny control histories are deliberately released after all
        # checks. No transient /proc handle is presented as retained evidence.
        info.pop('proof_path')
        return dict(kind=kind, started_utc=started, stopped_utc=utc(),
                    elapsed_s=time.monotonic()-tick,
                    solver_exit=leaf.solver.returncode,
                    live_checker_exit=leaf.checker.returncode, **info)
    finally:
        leaf.stop()
        leaf.close()
        for fd in fds:
            os.close(fd)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--cpu', type=int, default=min(os.sched_getaffinity(0)))
    parser.add_argument('--out', default=str(ROOT/'results/sl3_F_2/live_proof_ram/verification.json'))
    args = parser.parse_args()
    started, tick = utc(), time.monotonic()
    STRICT_CHECKER.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run(['g++','-std=c++17','-O2',
                    str(ROOT/'code/sl3_F_2/check_positive_lrat.cpp'),
                    '-o',str(STRICT_CHECKER)], check=True, timeout=30)
    cnf = b'p cnf 3 4\n1 2 0\n-1 0\n-2 0\n3 0\n'
    stream = ('o 9 1 2 0\no 20 -1 0\na 31 2 0 20 9 0\n'
              'w 31\nd 31\nr 31 2 0\nw 20\ns 20\nd 9\n'
              'a 9 2 0 31 0\nd 31\no 40 -2 0\na 55 0 9 40 0\nz 20\n')
    controls = {'interleaved_axiom_restoration_and_reused_id':
                synthetic(stream, cnf, True, True)}
    tampers = {
        'unauthorized_original': stream.replace('o 9 1 2 0', 'o 9 -1 2 0'),
        'altered_restoration': stream.replace('r 31 2 0', 'r 31 -2 0'),
        'missing_weakening': stream.replace('w 31\n', ''),
        'future_hint': stream.replace('a 31 2 0 20 9 0', 'a 31 2 0 40 9 0'),
        'negative_hint': stream.replace('a 31 2 0 20 9 0', 'a 31 2 0 -20 9 0'),
    }
    for name, changed in tampers.items():
        controls[name] = synthetic(changed, cnf, False, False)
    # Use a satisfiable input for the false-refutation control. An already
    # unit-inconsistent input can let a checker establish UNSAT independently
    # of the deliberately incomplete hints, which would not test this risk.
    controls['false_empty_clause_on_sat_input'] = synthetic(
        stream.replace('o 40 -2 0', 'o 40 2 0'),
        cnf.replace(b'-2 0', b'2 0'), False, True)
    runs = [captured(args.cpu, kind) for kind in
            ('incremental_unsat', 'sat_control', 'ram_limit')]
    sources = [Path(__file__), ROOT/'code/sl3_F_2/live_proof_ram.py',
               ROOT/'code/sl3_F_2/check_positive_lrat.cpp',
               ROOT/'code/search/live_rup_check.cpp', LIVE_CHECKER,
               LRAT_CHECKER, STRICT_CHECKER]
    result = dict(status='INCREMENTAL_RAM_CAPTURE_NORMALIZATION_AND_TAMPER_CONTROLS_PASS',
                  started_utc=started, stopped_utc=utc(),
                  elapsed_s=round(time.monotonic()-tick,6),
                  sources={str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest()
                           for p in sources},
                  synthetic_controls=controls, actual_solver_controls=runs,
                  proof_storage='anonymous RAM only; control histories released after verification',
                  active_full_searches_modified=False, global_rank_claim=None)
    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
