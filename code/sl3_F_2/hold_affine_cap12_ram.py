"""Verify the affine-cap control and retain the classification refutation in RAM."""
import argparse
import hashlib
import itertools
import json
import os
import time
from pathlib import Path
import affine_cap12_query as query
from ram_capture import solve_cnf_capture
from ram_cdcl import REPO, utc


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--out',required=True)
    parser.add_argument('--release',required=True)
    parser.add_argument('--seconds',type=float,default=600)
    args=parser.parse_args();out=Path(args.out);out.mkdir(parents=True,exist_ok=True)
    release=Path(args.release);assert not release.exists()
    spec=REPO/'proofs/sl3_F_2/affine_cap12_query';inputs=json.loads((spec/'input.json').read_text())
    for rel,digest in inputs['source_sha256'].items():assert sha(REPO/rel)==digest,rel
    assert [tuple(x) for x in inputs['triples']]==[x for x in itertools.combinations(range(1,32),3) if x[0]^x[1]^x[2]==0]
    assert inputs['kernels']==[[x for x in range(1,32) if (a&x).bit_count()%2==0] for a in range(1,32)]
    intended=query.intended_control();assert intended==inputs['control']
    state=dict(status='CHECKING_CONTROL',started_utc=utc(),holder_pid=os.getpid(),input_sha256=sha(spec/'input.json'),encoder_sha256=sha(Path(query.__file__)),driver_sha256=sha(Path(__file__)),release_file=str(release),proof_storage='anonymous RAM pipes and retained memfd; no disk histories',scope='Finite12-cap affine classification leaf, no tensor equations',formal_semantics='PENDING',global_rank_claim=None)
    def save():
        tmp=out/'status.json.next';tmp.write_text(json.dumps(state,indent=2)+'\n');os.replace(tmp,out/'status.json')
    save()
    positive,_=query.build(False,True)
    assert sha(Path(query.__file__))==inputs['source_sha256'][str(Path(query.__file__).relative_to(REPO))]
    assert hashlib.sha256(query.cnf_bytes(positive)).hexdigest()==inputs['control_cnf_sha256']
    answer=solve_cnf_capture(positive.n,positive.clauses,timeout=30,cpu=18,validate_sat=True)
    assert answer['status']=='SAT_CNF_VERIFIED',answer
    model=answer.pop('model');answer.pop('solver_output',None)
    selected=[x for x in range(1,32) if model[x]]
    assert selected==query.CONTROL and len(selected)==12 and all(x&1 for x in selected)
    assert not any(x in selected and y in selected and z in selected for x,y,z in query.TRIPLES)
    answer.update(status='SAT_AFFINE12_CAP_CONTROL_VERIFIED',selected=selected,decoded_sum_free=True,intended_counter_model_verified=True,global_rank_claim=None)
    (out/'control.json').write_text(json.dumps(answer,indent=2)+'\n')
    full,_=query.build()
    assert (full.n,len(full.clauses))==(inputs['variables'],inputs['clauses'])==(337,768)
    assert hashlib.sha256(query.cnf_bytes(full)).hexdigest()==inputs['cnf_sha256']
    state.update(status='RUNNING',positive_control_verified=True);save();print(json.dumps(state),flush=True)
    def started(details):
        state['query']=details;save()
    answer=solve_cnf_capture(full.n,full.clauses,timeout=args.seconds,cpu=18,on_started=started,validate_sat=True)
    model=answer.pop('model',None);answer.pop('solver_output',None)
    fd=answer.pop('proof_fd',None)
    assert answer['cnf_sha256']==inputs['cnf_sha256']
    if answer['status']=='SAT_CNF_VERIFIED':
        selected=[x for x in range(1,32) if model[x]]
        assert len(selected)>=12
        assert not any(x in selected and y in selected and z in selected for x,y,z in query.TRIPLES)
        assert all(any((a&x).bit_count()%2==0 for x in selected) for a in range(1,32))
        answer.update(status='SAT_NONAFFINE12_CAP_VERIFIED',selected=selected)
    if answer['status']=='UNSAT_VERIFIED':assert fd is not None
    state.update(status='AFFINE12_CAP_REFUTED_PENDING_FORMAL_SEMANTICS' if answer['status']=='UNSAT_VERIFIED' else 'QUERY_FINISHED_WITH_POSITIVE_OR_UNRESOLVED_RESULT',stopped_utc=utc(),query=answer,retained_proofs=int(fd is not None),proof_bytes=answer.get('proof_bytes',0));save()
    (out/'query.json').write_text(json.dumps(answer,indent=2)+'\n')
    (out/'REPORT.md').write_text(f'''# Finite affine twelve-cap classification query

The certified ordinary tensor rank remains **18–19**. This query has no
tensor or physical orientation equations. It tests only a finite
classification lemma: every subset of at least twelve nonzero vectors of
F2^5 without a zero-sum triple lies in a functional-one affine hyperplane.
The full Lean semantic model and refutation replay remain pending.

The [frozen specification](../../../../proofs/sl3_F_2/affine_cap12_query/README.md)
and exact source/triple/kernel tables were checked before solving.
The [positive control](control.json) passed every CNF clause and the decoded
cardinality, sum-free and affine conditions. The main query ran from
{answer['started_utc']} to {answer['stopped_utc']} with {answer['variables']}
variables and {answer['clauses']} clauses. Its outcome is {answer['status']},
elapsed {answer['elapsed_s']} seconds. Exact formula and proof hashes and
RAM handles are in [query.json](query.json) and [status.json](status.json).

The [driver](../../../../code/sl3_F_2/hold_affine_cap12_ram.py) streams
independent proof checking and retains a verified negative history in RAM
for Lean replay. No proof history is written to disk. No global rank bound
or production tensor constraint follows from this classification leaf alone.
''')
    print(json.dumps(state),flush=True)
    try:
        if fd is not None:
            while not release.exists():time.sleep(1)
            state.update(status='RELEASED_AFTER_REVIEW',released_utc=utc());save()
    finally:
        if fd is not None:os.close(fd)


if __name__=='__main__':
    main()
