"""Exact four-anchor semisimple cover and inherited code witnesses."""
from pathlib import Path
import importlib.util
import itertools
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def module(name,p):
    s=importlib.util.spec_from_file_location(name,p)
    q=importlib.util.module_from_spec(s);s.loader.exec_module(q);return q


def main():
    start=time.monotonic()
    point=HERE.parent/'triangle_free_code_point_cover18/independent_audit.py'
    I=module('IndependentPointTransport',point)
    maps=I.G.actual_automorphisms()
    assert len(maps)==336
    radical=HERE.parent/'selected_rank4_radical_live18/data.json'
    sem={r['x'] for r in json.loads(radical.read_text())['radicals'] if r['type']!='flag'}
    assert len(sem)==28 and {I.G.action(g,64) for g in maps}==sem
    physical=[];cells=0
    for x in sorted(sem):
        index=next(i for i,g in enumerate(maps) if I.G.action(g,64)==x)
        g=maps[index]
        inverse_index=next(j for j,h in enumerate(maps)
                           if all(I.G.action(h,g[i])==1<<i for i in range(8)))
        for a,b,c in itertools.product(range(8),repeat=3):
            assert I.tensor(g[a],g[b],g[c])==I.A.TAU[a][b][c]
            cells+=1
        physical.append({'physical_input':x,'representative':64,'aut_index':index,
                         'inverse_aut_index':inverse_index,'images':list(g)})
    cover_path=HERE.parent/'triangle_free_code_point_cover18/data.json'
    codes_path=HERE.parent/'triangle_free_min6_equivalence18/data.json'
    code_covers=json.loads(cover_path.read_text())['code_covers']
    codes=json.loads(codes_path.read_text())['canonical_codes']
    words=0
    for ci,cover in enumerate(code_covers):
        rows=codes[ci]['generator_rows']
        q=codes[ci]['factor_columns']
        parity=0
        for v in q:parity^=v
        assert parity!=0
        low={y for y in range(1,256) if I.A.combine(rows,y).bit_count()==6}
        assert {w['source'] for w in cover['low6_input_maps']}==low
        assert cover['representatives']==([1,6] if ci==0 else [1,4])
        for w in cover['low6_input_maps']:
            H=w['input_linear_images'];pi=w['coordinate_permutation']
            assert len(I.A.span(H))==256 and sorted(pi)==list(range(18))
            assert I.A.combine(H,w['source'])==w['representative']
            for z in range(256):
                source=I.A.combine(rows,z)
                moved=sum((source>>j&1)<<pi[j] for j in range(18))
                assert moved==I.A.combine(rows,I.A.combine(H,z))
                words+=1
    cases=[{'case_index':i,'code_index':ci,'physical_input':64,'code_input':s}
           for i,(ci,s) in enumerate((ci,s) for ci,cover in enumerate(code_covers)
                                     for s in cover['representatives'])]
    assert len(cases)==4
    deps=[point,radical,cover_path,codes_path,HERE.parent/'residual_triangle_gap18/data.json',
          HERE.parent/'code19_tight_domain_obstruction18/data.json',
          HERE.parent/'code20_tight_domain_obstruction18/data.json']
    data={'scope':'minimum6 selected/noflag6: even six-triple profile or4 odd sem6 anchors',
          'physical_semisimple_representative':64,'physical_semisimple_covers':physical,
          'code_covers':code_covers,'odd_branch_cases':cases,
          'matrix_transport':'Mprime=H M phi; phi64=x; H(Mx)=s; all modes pulledback/all terms permuted',
          'even_six_triple_branch_source':'../residual_triangle_gap18/data.json',
          'inherited_constraint':'each actual18 family has rank4 input weight<=6',
          'triangle_free_codes_odd':True,'physical_GL8_freedom_retained':True,
          'solver_calls':0,'rank18_excluded':False,'independent_and_lean_composition_pending':True,
          'dependency_sha256':{str(p.relative_to(ROOT)):sha(p) for p in deps}}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'PASS','actual_automorphisms':336,'semisimple_transport_witnesses':28,
            'actual_tensor_cells':cells,'code_point_witnesses':39,'codeword_checks':words,
            'complete_odd_sem6_anchor_cases':4,'no_global_bound':True,
            'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),
            'seconds':round(time.monotonic()-start,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()
