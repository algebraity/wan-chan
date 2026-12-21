"""Read-only independent actual geometry and genuine-control replay."""
from collections import Counter
import hashlib
import importlib.util
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
P=ROOT/'proofs/sl3_F_2/orbit14_two_tight_rank_obstruction/independent_audit.py'
spec=importlib.util.spec_from_file_location('independent_trace_arithmetic',P)
A=importlib.util.module_from_spec(spec)
spec.loader.exec_module(A)


def matrix(x):
    m=[0]*9
    for j,(r,c) in enumerate([(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)]):
        m[3*r+c]=(x>>j)&1
    m[0]=(x>>6)&1
    m[8]=(x>>7)&1
    m[4]=m[0]^m[8]
    return m


def pack(v):
    return sum(int(q)<<i for i,q in enumerate(v))


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    data=json.loads((HERE/'data.json').read_text())
    pencil_path=ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json'
    pencils={tuple(q['points']):q for q in json.loads(pencil_path.read_text())['pencils']}
    assert sha(pencil_path)==data['inherited_pencil_source_sha256']
    directions=[]
    for x in range(1,256):
        M=A.contraction(x)
        W=[z for z in range(256) if A.apply(M,z)==0]
        d=A.rank(M)
        assert x in W and d in (4,6) and len(W)==1<<(8-d)
        if d==4:
            flag=A.matrix_product(matrix(x),matrix(x))==[0]*9
            rho,kind=(13,'flag') if flag else (12,'semisimple_rank_four')
        else:
            points=tuple(z for z in W if z)
            rho=pencils[points]['rank']
            assert rho in (8,9)
            kind='plane65' if rho==9 else 'other_rank_six'
        q=data['directions'][x-1]
        assert q['x']==x and q['slice_rank']==d
        assert A.span(q['radical_basis'])==set(W)
        assert q['type']==kind and q['restriction_rank_lower']==rho
        assert q['opposite_live_if_tight']==rho+1 and 19<rho+2*d
        directions.append((x,d,W,rho,kind))
    types=Counter(kind for x,d,W,rho,kind in directions)
    assert types=={'flag':21,'semisimple_rank_four':28,'other_rank_six':182,'plane65':24}

    gram=[]
    for i in range(8):
        row=0
        for j in range(8):
            product=A.matrix_product(matrix(1<<i),matrix(1<<j))
            row|=(product[0]^product[4]^product[8])<<j
        gram.append(row)
    assert A.rank(gram)==8
    paths=[ROOT/'data/D19_F2.json']+sorted((ROOT/'results/sl3_F_2/upper_neighborhood_20261013/witnesses').glob('walk_r19_job*.json'))
    reports=[]
    triggers=Counter()
    observations=Counter()
    for path in paths:
        terms=[]
        for t in json.loads(path.read_text())['terms']:
            a,b,c=[pack(t[key]) for key in ('a','b','c')]
            terms.append((a,b,sum(A.dot(g,c)<<i for i,g in enumerate(gram))))
        assert len(terms)==19
        for i in range(8):
            for j in range(8):
                for k in range(8):
                    assert sum(((a>>i)&1)*((b>>j)&1)*((c>>k)&1) for a,b,c in terms)%2==A.TAU[i][j][k]
        local=0
        for x,d,W,rho,kind in directions:
            weights=[sum(A.dot(t[m],x) for t in terms) for m in range(3)]
            live=[sum(any(A.dot(t[m],w) for w in W) for t in terms) for m in range(3)]
            assert min(weights)>=d and min(live)>=rho
            for m in range(3):
                other=[z for z in range(3) if z!=m]
                if weights[m]==d:
                    assert all(live[z]>=rho+1 for z in other)
                    active=[t for t in terms if A.dot(t[m],x)]
                    assert all(not A.dot(t[z],w) for t in active for z in other for w in W)
                    local+=1
                    triggers[kind]+=1
                if kind=='flag' and weights[m] in (6,7):
                    # Observations only: controls have19 terms, whereas this
                    # implication is proved for at most18.
                    holds=(all(live[z]>=14 for z in other) if weights[m]==6
                           else any(live[z]>=14 for z in other))
                    observations[(weights[m],holds)]+=1
        reports.append(dict(path=str(path.relative_to(ROOT)),sha256=sha(path),
                            actual512cells_passed=True,tight_triggers=local))
    authored=json.loads((HERE/'verification.json').read_text())
    assert dict(triggers)==authored['tight_triggers_by_type']
    assert {str(k):v for k,v in observations.items()}==authored['longer_flag_slack_observations']
    out=dict(status='PASS',scope='Independent conditional theorem review and finite geometry/control check; Lean pending',
             source_hashes={str(p.relative_to(ROOT)):sha(p) for p in [HERE/'README.md',HERE/'data.json',pencil_path,P]},
             directions_checked=255,direction_types=dict(types),
             tight_triggers_by_type=dict(triggers),tight_triggers_total=sum(triggers.values()),
             actual19_controls=reports,
             longer_control_observations={str(k):v for k,v in observations.items()},
             no_global_rank_claim=True)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':
    main()
