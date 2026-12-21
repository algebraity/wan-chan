"""Actual SEM radical intersections for the generic slice-union inequality."""
from pathlib import Path
from itertools import product
from functools import cache
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
DATA="017503a899075737ad8e5a82e1ff51731a083cfcddc1477be0529f87990579cd"

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b): return (a&b).bit_count()%2
def lin(bs,v):
    z=0
    for i,b in enumerate(bs):
        if v>>i&1: z^=b
    return z
def span(bs): return {lin(bs,v) for v in range(1<<len(bs))}
def basis(vs):
    bs=[];ss={0}
    for v in sorted(vs):
        if v not in ss: bs.append(v);ss=span(bs)
    return bs
def dim(vs):
    n=len(vs);assert n and n&(n-1)==0
    return n.bit_length()-1
def mat(x):
    return [x>>6&1,x&1,x>>1&1,x>>2&1,(x>>6^x>>7)&1,x>>3&1,x>>4&1,x>>5&1,x>>7&1]
def mul(a,b):
    return [sum(a[3*i+k]*b[3*k+j] for k in range(3))%2 for i,j in product(range(3),repeat=2)]
@cache
def tau(x,y,z):
    a,b,c=mat(x),mat(y),mat(z);ab,ba=mul(a,b),mul(b,a)
    r=mul([u^v for u,v in zip(ab,ba)],c)
    return r[0]^r[4]^r[8]
T=[[[tau(1<<i,1<<j,1<<k) for k in range(8)] for j in range(8)] for i in range(8)]
@cache
def rows(x):
    return tuple(sum((sum(T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8))
@cache
def rad(x): return frozenset(v for v in range(256) if all(not dot(v,r) for r in rows(x)))

def compute():
    sem=[x for x in range(1,256) if mul(mat(x),mat(x))==mat(x)]
    assert len(sem)==28
    ranks={v:dim(span(rows(v))) for v in range(1,256)}
    assert sum(r==4 for r in ranks.values())==49 and sum(r==6 for r in ranks.values())==206
    for v in range(1,256):
        assert dim(rad(v))+ranks[v]==8 and v in rad(v)
        assert all(dot(r,w)==0 for r in rows(v) for w in rad(v))
    records=[]
    expected={(4,2):12,(4,1):27,(6,0):156,(6,1):45}
    for x in sem:
        W=rad(x);assert dim(W)==4 and x in W
        groups={key:[] for key in expected}
        for v in range(1,256):
            if v in W: continue
            e=dim(W&rad(v));key=(ranks[v],e)
            assert key in groups
            groups[key].append(v)
            # Check the dual-space identity in the actual eight-dimensional spaces.
            image_sum=span(basis(span(rows(x))|span(rows(v))))
            assert dim(image_sum)==8-e
        assert {key:len(vs) for key,vs in groups.items()}==expected
        inside=[{"v":v,"matrix_floor":ranks[v]} for v in sorted(W-{0})]
        assert len(inside)==15 and min(r["matrix_floor"] for r in inside)>=4
        out=[{"matrix_rank":r,"intersection_dimension":e,"inputs":groups[r,e],
              "inside_point_floor_s5":3-e,"inside_point_floor_s4":4-e}
             for r,e in expected]
        assert all(g["inside_point_floor_s5"]>=1 for g in out)
        assert set().union(*(set(g["inputs"]) for g in out))|set(W-{0})==set(range(1,256))
        records.append({"sem_input":x,"W_basis":basis(W),"inside_W":inside,"outside_W_groups":out})
    assert len(records)==28

    # All subspaces of F2^4, built by complete closure from the zero space.
    spaces={frozenset({0})};todo=list(spaces)
    while todo:
        U=todo.pop()
        for v in range(1,16):
            if v not in U:
                V=frozenset(set(U)|{u^v for u in U})
                if V not in spaces: spaces.add(V);todo.append(V)
    assert len(spaces)==67
    calibration=0
    for U,V in product(spaces,repeat=2):
        annU={q for q in range(16) if all(not dot(q,u) for u in U)}
        annV={q for q in range(16) if all(not dot(q,v) for v in V)}
        annsum={a^b for a in annU for b in annV}
        assert dim(annsum)==4-dim(U&V)
        calibration+=1
    assert calibration==4489
    return {"scope":"SEM near5 selected13 forces full selected inside rank8; necessary, not an exclusion",
            "generic_slice_union_inequality":"inside_weight(v)>=n-dim(rad_x_intersect_rad_v)-rank(outside_opposite_columns)",
            "selected_inside_full_rank":8,"all28_actual_SEM_records":records,
            "outside_inputs_per_SEM":240,"actual_intersections_checked":28*240,
            "F2_4_subspace_calibration_pairs":calibration,
            "thirteen_restriction_minimality_used":False,"global_rank_lower18_used":False,
            "noFLAG5_used":False,"global_min6_used":False,"solver_used":False,
            "extension_field_classification_claim":False,"global_rank19_claim":False}

def main():
    start=time.monotonic();assert sha(HERE/'data.json')==DATA
    assert compute()==json.loads((HERE/'data.json').read_text())
    out={"status":"SEM13_NEAR5_INSIDE_FULLSPAN_PASS","data_sha256":DATA,
         "verifier_sha256":sha(Path(__file__)),"actual_contractions":255,
         "SEM_inputs":28,"outside_radical_intersections":6720,
         "inside_W_point_records":420,"subspace_calibration_pairs":4489,
         "selected_full_inside_rank":8,"solver_calls":0,"formal_pending":True,
         "SEM13_excluded":False,"global_rank19_claim":False,"seconds":time.monotonic()-start}
    (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))
if __name__=='__main__':main()
