"""Run all thirty conditional fixed-P branches, with independent RAM checks."""
import argparse
import hashlib
import json
import subprocess
import sys
import threading
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from ram_cdcl import utc


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--out', required=True)
    p.add_argument('--cpus', default='22,23,26,28,29,30')
    p.add_argument('--seconds', type=float, default=120)
    a = p.parse_args()
    cpus = [int(c) for c in a.cpus.split(',')]
    assert cpus and len(set(cpus)) == len(cpus)
    root = Path(__file__).resolve().parents[2]
    controls = json.loads((root/'results/sl3_F_2/centralizer13_fixed_p/all_controls.json').read_text())
    source = root/'code/sl3_F_2/centralizer13_fixed_p.py'
    assert controls['status'] == 'ALL30_FIXED_P_CIRCUIT_CONTROLS_PASSED'
    assert controls['encoder_sha256'] == hashlib.sha256(source.read_bytes()).hexdigest()
    out = Path(a.out).resolve()
    out.mkdir(parents=True, exist_ok=True)
    state = dict(status='RUNNING', started_utc=utc(), case_count=30,
                 seconds_per_case=a.seconds, cpus=cpus, completed=[],
                 scope='Complete30-frame flag partition; universal coverage awaits Lean',
                 global_rank_claim=None)
    lock = threading.Lock()

    def record():
        (out/'batch.json').write_text(json.dumps(state, indent=2)+'\n')

    record()

    def bucket(k):
        for frame in range(k, 30, len(cpus)):
            run = subprocess.run([sys.executable, str(root/'code/sl3_F_2/run_centralizer13_fixed_p.py'),
                                  '--frame', str(frame), '--seconds', str(a.seconds),
                                  '--cpu', str(cpus[k]), '--out', str(out/f'frame_{frame:02}')],
                                 cwd=root, capture_output=True, text=True)
            assert run.returncode == 0, run.stdout+run.stderr
            result = json.loads((out/f'frame_{frame:02}'/'status.json').read_text())
            with lock:
                state['completed'].append({key: result.get(key) for key in
                    ('frame_index', 'status', 'variables', 'clauses', 'elapsed_s',
                     'started_utc', 'stopped_utc', 'cnf_sha256')})
                record()
            print(json.dumps(state['completed'][-1]), flush=True)

    with ThreadPoolExecutor(max_workers=len(cpus)) as pool:
        list(pool.map(bucket, range(len(cpus))))
    outcomes = [row['status'] for row in state['completed']]
    if 'SAT_BRACKET_VERIFIED' in outcomes:
        status = 'COMPLETE_WITH_BRACKET_WITNESS'
    elif all(s == 'FIXED_P_BRANCH_UNSAT_LRAT_VERIFIED_PENDING_COVERAGE_SEMANTICS' for s in outcomes):
        status = 'COMPLETE_ALL_BRANCHES_UNSAT_PENDING_COVERAGE'
    else:
        status = 'COMPLETE_WITH_UNRESOLVED_CASES'
    state.update(status=status, stopped_utc=utc())
    record()
    print(json.dumps({'status': state['status'], 'completed': len(state['completed'])}), flush=True)


if __name__ == '__main__':
    main()
