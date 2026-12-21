"""Bounded stage0/1 geometry checks; these never imply a tensor witness."""
import argparse
import hashlib
import json
import os
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import triangle_free_code_orientation18 as query
from ram_capture import solve_cnf_capture
from ram_cdcl import REPO, utc


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', required=True)
    parser.add_argument('--release', required=True)
    parser.add_argument('--seconds', type=float, default=30)
    args = parser.parse_args()
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    release = Path(args.release)
    assert not release.exists()
    proof = REPO/'proofs/sl3_F_2/triangle_free_code_orientation18'
    inputs = json.loads((proof/'input.json').read_text())
    review = json.loads((proof/'independent_audit.json').read_text())
    assert review['status'] == 'PASS'
    assert sha(Path(query.__file__)) == inputs['source_sha256'] == review['source_sha256']
    assert sha(proof/'input.json') == review['input_sha256']
    for rel, digest in inputs['dependency_sha256'].items():
        assert sha(REPO/rel) == digest, rel
    expected = {(r['case_index'], r['stage']):r for r in inputs['cases']}
    controls = {(r['case_index'], r['stage']):r for r in inputs['positive_controls']}
    state = dict(status='CHECKING_CONTROLS', started_utc=utc(), holder_pid=os.getpid(),
                 source_sha256=sha(Path(query.__file__)), input_sha256=sha(proof/'input.json'),
                 review_sha256=sha(proof/'independent_audit.json'),
                 driver_sha256=sha(Path(__file__)), stages=[0,1],
                 formal_coverage_status='PENDING', global_rank_claim=None,
                 scope='Only selected-family code19 anchors0/1; pure orientation, no tensor equations',
                 release_file=str(release), proof_storage='RAM only', records=[])
    lock = threading.Lock()
    held = []
    def save():
        (out/'status.json').write_text(json.dumps(state, indent=2)+'\n')
    save()
    for case in range(2,12):
        e, M, N, meta, _ = query.positive_control(case,1)
        assert meta['cnf_sha256'] == controls[case,1]['cnf_sha256']
        answer = solve_cnf_capture(e.n,e.clauses,timeout=15,cpu=18,validate_sat=True)
        assert answer['cnf_sha256'] == meta['cnf_sha256']
        assert answer['status'] == 'SAT_CNF_VERIFIED', answer
        model = answer.pop('model')
        answer.pop('solver_output',None)
        I,J = query.decode(model,M,N)
        placement = query.verify(I,J,case,1)
        record = dict(meta, **answer)
        record.update(status='SAT_ACTUAL_GEOMETRY_CONTROL_VERIFIED', placement=placement,
                      actual_tensor_decomposition=False, global_rank_claim=None)
        (out/f'control{case:02}.json').write_text(json.dumps(record,indent=2)+'\n')
    jobs = []
    for case in (0,1):
        for stage in (0,1):
            e,M,N,meta = query.build(case,stage)
            assert meta['cnf_sha256'] == expected[case,stage]['cnf_sha256']
            jobs.append((case,stage,e,M,N,meta))
    state.update(status='RUNNING', controls_verified=10)
    save()
    def work(job):
        case,stage,e,M,N,meta = job
        path=out/f'case{case:02}_stage{stage}.json'
        record=dict(meta,status='RUNNING',global_rank_claim=None,
                    actual_tensor_decomposition=False)
        def started(details):
            record.update(details)
            path.write_text(json.dumps(record,indent=2)+'\n')
        answer=solve_cnf_capture(e.n,e.clauses,timeout=args.seconds,
                                 cpu=18+2*case+stage,on_started=started,validate_sat=True)
        assert answer['cnf_sha256']==meta['cnf_sha256']
        model=answer.pop('model',None)
        answer.pop('solver_output',None)
        if answer['status']=='SAT_CNF_VERIFIED':
            I,J=query.decode(model,M,N)
            placement=query.verify(I,J,case,stage)
            weights=placement['physical_weights']
            pencils=json.loads((REPO/'proofs/sl3_F_2/pencil_capacity18/data.json').read_text())['pencils']
            assert all(sum(weights[x] for x in p['points'])>=2*p['rank'] for p in pencils)
            answer.update(status='SAT_FEASIBLE_ORIENTATION_VERIFIED',placement=placement,
                          intrinsic_pencils_checked=len(pencils))
        record.update(answer)
        path.write_text(json.dumps(record,indent=2)+'\n')
        with lock:
            if 'proof_fd' in answer:held.append(answer['proof_fd'])
            state['records'].append({k:record.get(k) for k in
                                     ('case_index','stage','status','variables','clauses',
                                      'started_utc','stopped_utc','elapsed_s','proof_bytes')})
            save()
        print(json.dumps(state['records'][-1]),flush=True)
        return record
    with ThreadPoolExecutor(max_workers=4) as pool:
        records=list(pool.map(work,jobs))
    state.update(status='COMPLETE_PENDING_FORMAL_COVERAGE',stopped_utc=utc(),
                 retained_proofs=len(held))
    save()
    rows='\n'.join(f"| [{r['case_index']}/{r['stage']}](case{r['case_index']:02}_stage{r['stage']}.json) | {r['started_utc']} | {r['stopped_utc']} | {r['variables']:,} | {r['clauses']:,} | {r['status']} |" for r in records)
    (out/'REPORT.md').write_text(f'''# Bounded compact geometry cases

The certified ordinary rank remains 18–19. These four cases concern only
the selected-family code19 branch with anchors 0/1, at point-placement
stage 0 and admitted-own-plane-13 stage 1. There are no opposite factors
or tensor coefficient equations. SAT is only a feasible placement; verified
UNSAT remains a conditional geometry result pending formal coverage.

The [specification](../../../../proofs/sl3_F_2/triangle_free_code_orientation18/README.md)
and independent review were frozen before execution. Root checked ten
genuine actual-geometry positive controls, cases 2..11 at stage 1; every
full clause, inverse/code identity and physical condition passed. Their
individual timings, counts and decoded placements are in control02..11.json.
These controls do not give tensor decompositions.

The batch began at {state['started_utc']} and stopped at {state['stopped_utc']}.
Each actual case had a {args.seconds}-second limit. Exact outcomes:

| Case/stage | Started UTC | Stopped UTC | Variables | Clauses | Outcome |
|---|---|---|---|---|---|
{rows}

The [driver](../../../../code/sl3_F_2/hold_triangle_free_orientation_ram.py)
authenticates all case hashes, independently checks each SAT placement and
all 10,795 intrinsic pencil floors, and retains verified negative histories
in RAM only. Complete metadata is in [status.json](status.json).
No new global rank claim is made.
''')
    if held:
        try:
            while not release.exists():time.sleep(1)
        finally:
            for fd in held:os.close(fd)


if __name__=='__main__':
    main()
