"""Check two controls and retain two normalized lift LRAT histories in RAM."""
import argparse
import hashlib
import json
import os
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import triangle_free_min6_blocked_lifts18 as query
from ram_capture import solve_cnf_capture
from ram_cdcl import REPO, utc


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', required=True)
    parser.add_argument('--release', required=True)
    parser.add_argument('--seconds', type=float, default=600)
    args = parser.parse_args()
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    release = Path(args.release)
    assert not release.exists()
    proof = REPO/'proofs/sl3_F_2/triangle_free_min6_blocked_lifts18'
    inputs = json.loads((proof/'input.json').read_text())
    review = json.loads((proof/'independent_audit.json').read_text())
    assert review['status'] == 'PASS'
    assert sha(Path(query.__file__)) == inputs['source_sha256'] == review['source_sha256']
    assert sha(proof/'input.json') == review['input_sha256']
    for rel, digest in inputs['dependency_sha256'].items():
        assert sha(REPO/rel) == digest, rel
    expected = {r['residual_type']:r for r in inputs['queries']}
    controls = {r['residual_type']:r for r in inputs['positive_controls']}
    state = dict(status='CHECKING_CONTROLS', started_utc=utc(), holder_pid=os.getpid(),
                 encoder_sha256=sha(Path(query.__file__)), input_sha256=sha(proof/'input.json'),
                 review_sha256=sha(proof/'independent_audit.json'), driver_sha256=sha(Path(__file__)),
                 formal_coverage_status='PENDING', global_rank_claim=None,
                 release_file=str(release), proof_storage='anonymous RAM pipes and retained memfds',
                 scope='Normalized odd projective min6 triangle-free lift completeness; no tensor orientation',
                 seconds_per_query=args.seconds, records=[])
    lock = threading.Lock()
    held = []
    def save():
        tmp = out/'status.json.next'
        tmp.write_text(json.dumps(state, indent=2)+'\n')
        os.replace(tmp, out/'status.json')
    save()
    for residual in (0,1):
        e, forms, meta = query.build(residual,False,0)
        assert meta['cnf_sha256'] == controls[residual]['cnf_sha256']
        answer = solve_cnf_capture(e.n,e.clauses,timeout=30,cpu=18+residual,validate_sat=True)
        assert answer['cnf_sha256'] == meta['cnf_sha256']
        assert answer['status'] == 'SAT_CNF_VERIFIED', answer
        model = answer.pop('model')
        answer.pop('solver_output',None)
        values = query.decode(model,forms)
        actual = query.verify(values,residual)
        record = dict(meta,**answer)
        record.update(status='SAT_NORMALIZED_LIFT_CONTROL_VERIFIED',lift=actual,global_rank_claim=None)
        (out/f'control{residual}.json').write_text(json.dumps(record,indent=2)+'\n')
    jobs = []
    for residual in (0,1):
        e,forms,meta = query.build(residual,True)
        assert meta['cnf_sha256'] == expected[residual]['cnf_sha256']
        jobs.append((residual,e,forms,meta))
    state.update(status='RUNNING',controls_verified=2)
    save()
    print(json.dumps(state),flush=True)
    def work(job):
        residual,e,forms,meta = job
        path = out/f'query{residual}.json'
        record = dict(meta,status='RUNNING',global_rank_claim=None)
        def started(details):
            record.update(details)
            path.write_text(json.dumps(record,indent=2)+'\n')
        answer = solve_cnf_capture(e.n,e.clauses,timeout=args.seconds,
                                   cpu=18+residual,on_started=started,validate_sat=True)
        assert answer['cnf_sha256'] == meta['cnf_sha256']
        model = answer.pop('model',None)
        answer.pop('solver_output',None)
        if answer['status'] == 'SAT_CNF_VERIFIED':
            values = query.decode(model,forms)
            actual = query.verify(values,residual)
            listed = [r['ordered_forms'] for r in query.LIFTS if r['residual_type']==residual]
            assert values not in listed
            answer.update(status='SAT_NEW_UNLISTED_NORMALIZED_LIFT_VERIFIED',lift=actual)
        record.update(answer)
        path.write_text(json.dumps(record,indent=2)+'\n')
        small = {k:record.get(k) for k in ('residual_type','status','variables','clauses',
                                         'started_utc','stopped_utc','elapsed_s','proof_bytes',
                                         'proof_sha256','proof_path')}
        with lock:
            if 'proof_fd' in answer:held.append(answer['proof_fd'])
            state['records'].append(small)
            save()
        print(json.dumps(small),flush=True)
        return record
    try:
        with ThreadPoolExecutor(max_workers=2) as pool:
            records = list(pool.map(work,jobs))
        all_negative = all(r['status']=='UNSAT_VERIFIED' for r in records)
        state.update(status='BOTH_LIFT_COVERS_REFUTED_PENDING_FORMAL_SEMANTICS' if all_negative
                     else 'QUERIES_FINISHED_WITH_UNRESOLVED_OR_POSITIVE_CASE',
                     stopped_utc=utc(),retained_proofs=len(held),
                     proof_bytes=sum(r.get('proof_bytes',0) or 0 for r in records))
        save()
        rows='\n'.join(f"| [type{r['residual_type']}](query{r['residual_type']}.json) | {r['started_utc']} | {r['stopped_utc']} | {r['variables']:,} | {r['clauses']:,} | {r['status']} |" for r in records)
        (out/'REPORT.md').write_text(f'''# Normalized lift completeness searches

The certified ordinary tensor rank remains **18–19**. These two formulas
check only the finite normalized lift-classification leaf. No physical
orientation or tensor coefficient equations are present. Every global
normalization and residual premise still needs complete Lean composition.

The [proof specification](../../../../proofs/sl3_F_2/triangle_free_min6_blocked_lifts18/README.md)
and independent review were frozen before solving. Root verified two
positive controls, one per residual type, on every CNF clause and all 256
codewords. Their exact timings, counts and decoded lifts are in
[control0.json](control0.json) and [control1.json](control1.json).

The batch began at {state['started_utc']} and stopped at {state['stopped_utc']}.
Each query blocks all 168 listed normalized lifts of its residual type.

| Query | Started UTC | Stopped UTC | Variables | Clauses | Outcome |
|---|---|---|---|---|---|
{rows}

The [driver](../../../../code/sl3_F_2/hold_blocked_lifts18_ram.py) authenticates
every formula hash and streams proof verification in RAM. Verified histories
remain in anonymous memfds for Lean replay. Formula hashes, proof hashes,
sizes and process handles are in [status.json](status.json). No histories
are written to disk. No global rank result is claimed from these queries.
''')
        print(json.dumps(state),flush=True)
        if held:
            while not release.exists():time.sleep(1)
            state.update(released_utc=utc(),status='RELEASED_AFTER_REVIEW')
            save()
    finally:
        for fd in held:os.close(fd)


if __name__=='__main__':
    main()
