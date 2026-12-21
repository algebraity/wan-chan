"""Exact anchored clauses and all-clause controls; no solver execution."""
import gc
import hashlib
import importlib.util
import json
from pathlib import Path
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
SOURCE=ROOT/'.work/analytic/triangle_free_code_anchored_query.py'


def module(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    result=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


Q=module('audited_anchored_query',SOURCE)
K=module('independent_base_audit',HERE.parent/'triangle_free_code_gl8_query/independent_audit.py')


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def anchor_polynomials(enc,g,meta):
    raw_ids=[*range(1,433),*sum(g,[])]
    poly,bits=K.polynomial_function(enc,raw_ids)
    x=meta['anchor_physical_input']
    point=meta['anchor_code_input']
    units=meta['anchor_and_implied_point_units']
    assert len(units)==26
    for j,lit in enumerate(units[:8]):
        expected=frozenset(bits[g[j][i]] for i in range(8) if x>>i&1)
        assert poly(abs(lit))==expected
        assert (lit>0)==bool(point>>j&1)
    columns=meta['canonical_first_columns']
    active=0
    for t,lit in enumerate(units[8:]):
        expected=frozenset(bits[24*t+i+1] for i in range(8) if x>>i&1)
        assert poly(abs(lit))==expected
        wanted=(columns[t]&point).bit_count()%2
        assert (lit>0)==bool(wanted)
        active+=wanted
    assert active==6


def main():
    started=time.time()
    data=json.loads((HERE/'input.json').read_text())
    assert sha(SOURCE)==data['encoder_sha256']
    assert sha(Q.p)==data['base_encoder_sha256']=='f9367e65ac093af22845db9f54641bfc103382631578e487e3aad2e1f61faf70'
    assert sha(Q.COVER)==data['point_cover_sha256']
    actual=[]
    controls=[]
    original=Q.Q.cc.CNF
    Q.Q.cc.CNF=K.Traced
    try:
        for case in range(12):
            enc,g,meta=Q.build(case)
            assert meta==data['cases'][case]
            assert Q.Q.cnf_sha(enc)==meta['cnf_sha256']
            assert meta['whole_term_lex_omitted'] and meta['branch_rank4_weight7']
            assert enc.clauses[-26:]==[[v] for v in meta['anchor_and_implied_point_units']]
            anchor_polynomials(enc,g,meta)
            actual.append(dict(case=case,variables=enc.n,clauses=len(enc.clauses),
                               cnf_sha256=meta['cnf_sha256'],anchor_polynomials_checked=26))
            del enc
            gc.collect()
            enc,g,meta,raw=Q.positive_control(case)
            assert meta==data['synthetic_controls'][case]
            assert Q.Q.cnf_sha(enc)==meta['cnf_sha256']
            assert not meta['branch_rank4_weight7'] and meta['packets_before_gl8']==0
            assert len(raw)==496
            assert enc.clauses[-522:-496]==[[v] for v in meta['anchor_and_implied_point_units']]
            anchor_polynomials(enc,g,meta)
            model=K.intended_model(enc,raw)
            M,terms=Q.decode(model,g)
            assert M==meta['control_M'] and terms==meta['control_terms']
            assert Q.verify(terms,M,case,meta['control_target'],False)
            x=meta['anchor_physical_input']
            point=meta['anchor_code_input']
            mapped=sum((sum(M[j][i]*((x>>i)&1) for i in range(8))%2)<<j for j in range(8))
            assert mapped==point
            assert all(b==c for a,b,c in terms)
            target=meta['control_target']
            for i in range(8):
                for j in range(8):
                    for k in range(8):
                        assert target[i][j][k]==sum(((a>>i)&1)*((b>>j)&1)*((c>>k)&1) for a,b,c in terms)%2
            controls.append(dict(case=case,variables=enc.n,clauses=len(enc.clauses),
                                 cnf_sha256=meta['cnf_sha256'],all_clauses_passed=True,
                                 full512cells_passed=True,anchor_and_raw_units_passed=522))
            del enc,model
            gc.collect()
    finally:
        Q.Q.cc.CNF=original
    out=dict(status='PASS',scope='Complete conditional12-way anchored orientation cover; Lean and solver results pending',
             encoder_sha256=data['encoder_sha256'],input_sha256=sha(HERE/'input.json'),
             base_encoder_sha256=data['base_encoder_sha256'],point_cover_sha256=data['point_cover_sha256'],
             actual_cases=actual,synthetic_controls=controls,
             actual_anchor_polynomials_checked=12*26,control_anchor_polynomials_checked=12*26,
             control_tensor_cells_checked=12*512,total_control_clauses_checked=sum(c['clauses'] for c in controls),
             seconds=time.time()-started,no_solver_launched=True,no_global_rank_claim=True)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':
    main()
