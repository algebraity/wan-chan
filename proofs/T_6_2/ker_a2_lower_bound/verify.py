"""Check the 48 literal ordinary subspace transports; no external rank facts."""
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parent


def mul(a,b):
    out=0
    for i in range(6):
        if a&(1<<i):out ^= (b<<i)&63
    return out


def apply(cols,a):
    out=0
    for i,c in enumerate(cols):
        if a&(1<<i):out ^= c
    return out


def transpose(cols,a):
    return sum(((a&c).bit_count()%2)<<i for i,c in enumerate(cols))


def annihilates(cs,a):
    return all((a&c).bit_count()%2==0 for c in cs)


def main():
    p=ROOT/'injectivity_witnesses.json'
    data=json.loads(p.read_text())
    fixed={53:[4,16,32],54:[4,24,32],69:[4,16],70:[4,24],71:[4,32],79:[4]}
    seen={i:set() for i in [69,70,71,79]}
    for row in data['rows']:
        base=row['base_index'];target=row['target_index'];h=row['extra_form']
        assert row['base_constraints']==fixed[base]
        assert row['target_constraints']==fixed[target]
        assert (base==79 and target in [69,70,71]) or (base!=79 and target in [53,54])
        assert h not in seen[base];seen[base].add(h)
        q,s=row['query'],row['store']
        assert 0<=q<16 and 0<=s<32
        y,u=2+4*q,1+2*s
        phi=[1]
        for _ in range(5):phi.append(mul(phi[-1],y))
        phi_map=[apply(phi,a) for a in range(64)]
        assert sorted(phi_map)==list(range(64))
        phi_inverse=[0]*64
        for a,b in enumerate(phi_map):phi_inverse[b]=a
        ui=next(v for v in range(1,64,2) if mul(u,v)==1)
        P=[phi_inverse[mul(u,1<<i)] for i in range(6)]
        Q=[phi_inverse[1<<i] for i in range(6)]
        H=[mul(ui,phi[i]) for i in range(6)]
        for cols in [P,Q,H]:assert sorted(apply(cols,a) for a in range(64))==list(range(64))
        for i in range(6):
            for j in range(6):
                assert apply(H,mul(P[i],Q[j]))==mul(1<<i,1<<j)
        transformed=[transpose(P,c) for c in fixed[base]+[h]]
        for a in range(64):
            assert annihilates(transformed,a)==annihilates(fixed[target],a)
        row['first_input_columns']=P
        row['second_input_columns']=Q
        row['output_columns']=H
    assert seen[69]==set([32,33,34,35,40,41,42,43])
    assert seen[70]==seen[69]
    assert seen[71]==set([16,17,18,19,24,25,26,27])
    assert seen[79]=={h for h in range(1,64) if not h&4 and h&48}
    assert len(data['rows'])==48
    data['ordinary_isotopy']='H(mu(Pa,Qb))=mu(a,b); P=phi_y^-1 L_u, Q=phi_y^-1, H=L_u^-1 phi_y'
    retained=json.loads((ROOT/'injectivity_matrices.json').read_text())
    assert data==retained, 'Reconstructed ordinary maps differ from retained certificate'
    print('Verified 48 invertible ordinary tensor isotopies, all 216 coefficients each, exact constrained subspaces, and complete excluded-form sets.')


if __name__=='__main__':main()
