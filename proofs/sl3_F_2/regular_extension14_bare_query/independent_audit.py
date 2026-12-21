"""Independent bare orbit14 histogram, exact-domain, polynomial and clause replay."""
from collections import Counter
import hashlib
import importlib.util
from itertools import product
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location('extension_independent_helpers', HERE.parent / 'regular_plane_extension13_query/independent_audit.py')
A = importlib.util.module_from_spec(spec)
spec.loader.exec_module(A)
C = A.C


def eval_control(enc, raw, near):
    model = dict(raw)
    choices = set(range(1, enc.n + 1)) - set(raw) - set(enc.definitions)
    model.update({v: False for v in choices})
    def val(lit):
        return model[abs(lit)] == (lit > 0)
    for z, record in sorted(enc.definitions.items()):
        op, *args = record
        if op == 'and': model[z] = val(args[0]) and val(args[1])
        elif op == 'xor': model[z] = val(args[0]) != val(args[1])
        elif op == 'counter': model[z] = sum(val(v) for v in args[0]) >= args[1]
        else:
            assert op == 'constant'
            model[z] = args[0]
    near_ids = {row['choice_id'] for row in near}
    orientation = choices - near_ids
    groups = [c for c in enc.clauses if c and all(v > 0 and v in orientation for v in c)]
    assert set().union(*(set(g) for g in groups)) == orientation
    assert sum(map(len, groups)) == len(orientation)
    for group in groups:
        clauses = [c for c in enc.clauses if any(abs(v) in group for v in c)]
        for chosen in group:
            for v in group:model[v] = v == chosen
            if all(any(val(v) for v in c) for c in clauses):break
        else:raise AssertionError(('no orientation', group))
    for v in near_ids:
        clauses = [c for c in enc.clauses if any(abs(lit) == v for lit in c)]
        for value in (False, True):
            model[v] = value
            if all(any(val(lit) for lit in c) for c in clauses):break
        else:raise AssertionError(('no near-side choice', v))
    assert len(model) == enc.n and all(any(val(lit) for lit in c) for c in enc.clauses)
    return model, len(orientation), len(groups), len(near_ids)


def main():
    source = HERE / 'input.json'
    d = json.loads(source.read_text())
    path = ROOT / d['intended_canonical_encoder_path']
    if not path.exists():path = ROOT / d['encoder_path']
    assert hashlib.sha256(path.read_bytes()).hexdigest() == d['encoder_sha256']
    for p, h in d['dependencies_sha256'].items():
        assert hashlib.sha256((ROOT / p).read_bytes()).hexdigest() == h, p
    assert hashlib.sha256((HERE.parent / 'regular_plane_extension13_query/input.json').read_bytes()).hexdigest() == d['parent_coverage_input_sha256']
    spec = importlib.util.spec_from_file_location('bare_orbit14_query', path)
    H = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(H)
    expected_profiles = {(a, b, c) for a, b, c in product(range(14), repeat=3)
                         if a+b+c == 13 and min(a+b, a+c, b+c) >= 8}
    expected = []
    for n in sorted(expected_profiles):
        for m in product(*(range(v+1) for v in n)):
            w = [sum(n[u-1]-m[u-1] if (u&r).bit_count()%2 else m[u-1] for u in range(1,4)) for r in range(4)]
            if min(w)>=6:expected.append({'counts':list(n),'alpha_ones_by_color':list(m),'outside_weights':w})
    assert expected == H.PATTERNS == d['first_family_patterns'] and len(expected)==18
    patterns = Counter(tuple(sorted(p['outside_weights'])) for p in expected)
    assert patterns == Counter({(6,6,6,8):12,(6,6,7,7):6})
    outside = [5,30,227,248]
    assert d['outside_directions'] == H.OUTSIDE == outside
    radicals = [{v for v in range(256) if all(C.dot(row,v)==0 for row in C.ROWS[x])} for x in outside]
    assert all(C.RANK[x]==6 and len(K)==4 for x,K in zip(outside,radicals))
    assert [A.span(K) for K in d['outside_radicals']] == radicals
    physical = [C.physical(v) for v in H.BASIS]
    target = [[[C.trace(C.multiply(C.multiply(C.physical(x),physical[j]) ^
                                  C.multiply(physical[j],C.physical(x)),physical[k]))
                for k in range(8)] for j in range(8)] for x in (27,230,5)]
    assert target == H.TARGET == d['actual_three_slice_targets']
    adapt = {p:sum(C.dot(p,v)<<i for i,v in enumerate(H.BASIS)) for p in range(256)}
    unadapt = {v:p for p,v in adapt.items()}
    assert len(unadapt)==256
    original = H.Q.CNF
    H.Q.CNF = A.traced_class(original)
    reports = []
    near_polynomials = 0
    try:
        for ci, stored in enumerate(d['cases']):
            enc,f,colors,T,params,meta = H.build(ci)
            assert all(stored[k]==v for k,v in meta.items())
            assert A.dimacs_digest(enc)==stored['cnf_sha256']
            assert T==target and meta['normalized'] is False
            ids = [v for term in params for row in term for v in row]
            assert len(set(ids))==len(ids)==meta['raw_parameter_variables']
            assert len(ids)==(216 if tuple(sorted(meta['outside_weights']))==(6,6,6,8) else 240)
            raw = {v:frozenset({1<<i}) for i,v in enumerate(ids)}
            p = A.polynomials(enc,raw)
            for t,D in enumerate(meta['adapted_factor_domain_bases']):
                tight = [i for i,w in enumerate(meta['outside_weights']) if w==6 and
                         (meta['fixed_extension_bits'][t] ^ ((colors[t]&i).bit_count()%2))]
                constraints = set().union(*(radicals[i] for i in tight)) if tight else {0}
                allowed = {adapt[v] for v in range(256) if all(C.dot(v,z)==0 for z in constraints)}
                assert A.span(D)==allowed and len(allowed)==1<<len(D)
                for side in range(2):
                    assert len(params[t][side])==len(D)
                    for j in range(8):
                        wanted = A.pxor(*(raw[v] for v,vector in zip(params[t][side],D) if vector>>j&1))
                        assert p(f[t][side][j])==wanted
            expected_equations=[]
            constants=0
            for a,j,k in product(range(3),range(8),range(8)):
                active=[t for t in range(13) if (colors[t]>>a&1 if a<2 else meta['fixed_extension_bits'][t])]
                wanted=A.pxor(*(A.pmul(p(f[t][0][j]),p(f[t][1][k])) for t in active),A.bit(T[a][j][k]))
                if wanted==A.ZERO:constants+=1
                else:expected_equations.append(wanted)
            units=[c for c in enc.clauses if len(c)<=1][:len(expected_equations)]
            assert len(units)==len(expected_equations)
            assert all(record[0] in ('and','xor') for record in enc.definitions.values())
            assert set(range(1,enc.n+1)) == set(ids) | set(enc.definitions)
            assert len(enc.clauses) == sum(3 if record[0]=='and' else 4 for record in enc.definitions.values()) + len(units)
            for clause,wanted in zip(units,expected_equations):
                actual=A.ONE if not clause else A.pxor(p(clause[0]),A.ONE)
                assert actual==wanted
            for near in meta['near_choices']:
                oi,q=near['outside_index'],near['choice_id']
                wanted=Counter()
                for t in range(18):
                    if not (meta['fixed_extension_bits'][t]^((colors[t]&oi).bit_count()%2)):continue
                    for z in meta['actual_radical_bases'][oi]:
                        for side in range(2):
                            poly=A.pxor(*(raw[v] for v,vector in zip(params[t][side],meta['adapted_factor_domain_bases'][t])
                                          if C.dot(unadapt[vector],z)))
                            if poly:wanted[(-1 if side==0 else 1,poly)]+=1
                actual=Counter()
                for clause in enc.clauses:
                    qs=[lit for lit in clause if abs(lit)==q]
                    if not qs:continue
                    assert len(qs)==1 and len(clause)==2
                    lit=next(lit for lit in clause if abs(lit)!=q)
                    actual[(1 if qs[0]>0 else -1,A.pxor(p(lit),A.ONE))]+=1
                assert actual==wanted
                near_polynomials+=sum(wanted.values())
            reports.append({'case_index':ci,'raw_parameters':len(ids),'domains_checked':18,
                            'factor_coordinate_polynomials_checked':288,
                            'tensor_equations_checked':192,'constant_tensor_equations':constants,
                            'variables':enc.n,'clauses':len(enc.clauses),'cnf_sha256':stored['cnf_sha256']})
        enc,f,colors,T,params,meta,raw = H.positive_control()
        stored=d['actual19_positive_control']
        assert all(stored[k]==v for k,v in meta.items())
        assert A.dimacs_digest(enc)==stored['cnf_sha256']
        model,orientation,groups,near=eval_control(enc,raw,meta['near_choices'])
        terms=H.decode(model,f)
        assert terms==meta['control_terms'] and H.verify(terms,colors,meta['fixed_extension_bits'],T)
        line=next(v for v in (ROOT/'lean/Sl3RankComp/AutData.lean').read_text().splitlines() if v.startswith('def autImgs '))
        images=json.loads(line.split(':=',1)[1])[meta['actual19_transport_aut_index']]
        source_terms=json.loads((ROOT/'data/D19_F2.json').read_text())['terms']
        trace_terms=[]
        for term in source_terms:
            aa,bb,cc=[sum(int(v)<<i for i,v in enumerate(term[key])) for key in ('a','b','c')]
            cc=sum(C.trace(C.multiply(C.physical(cc),b))<<i for i,b in enumerate(C.BASIS))
            trace_terms.append(tuple(sum(C.dot(c,v)<<i for i,v in enumerate(images)) for c in (aa,bb,cc)))
        assert all(C.TAU[i][j][k]==sum((aa>>i&1)*(bb>>j&1)*(cc>>k&1) for aa,bb,cc in trace_terms)%2
                   for i,j,k in product(range(8),repeat=3))
        trace_terms.sort(key=lambda term:(C.dot(term[0],27)+2*C.dot(term[0],230) or 4,
                                         C.dot(term[0],5),tuple(C.dot(v,b) for v in term[1:] for b in H.BASIS)))
        assert terms==[[adapt[bb],adapt[cc]] for aa,bb,cc in trace_terms]
        assert colors==[C.dot(aa,27)+2*C.dot(aa,230) for aa,bb,cc in trace_terms]
        assert meta['fixed_extension_bits']==[C.dot(aa,5) for aa,bb,cc in trace_terms]
        assert all(not C.dot(aa,5) for aa,bb,cc in trace_terms if not (C.dot(aa,27) or C.dot(aa,230)))
        control={'variables':enc.n,'clauses_directly_checked':len(enc.clauses),'raw_parameters':len(raw),
                 'orientation_choices':orientation,'orientation_groups':groups,'near_selectors':near,
                 'restriction_coefficients_checked':192,'full_actual_tensor_coefficients_checked':512,
                 'transport_aut_index':meta['actual19_transport_aut_index']}
    finally:H.Q.CNF=original
    report={'status':'INDEPENDENT_ALL18_BARE_HISTOGRAM_DOMAIN_CIRCUIT_AUDITS_PASSED',
            'input_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'encoder_sha256':d['encoder_sha256'],
            'histograms':18,'outside_patterns':{'6668':12,'6677':6},'slot_domains_checked':324,
            'factor_coordinate_polynomials_checked':18*288,'tensor_equations_checked':18*192,
            'additional_floor_orientation_near_sort_constraints':0,'near_selector_polynomials_checked':near_polynomials,'exact_CNF_hashes_matched':18,
            'cases':reports,'actual_D19_control':control,'solver_jobs_started':0,
            'coverage_Lean_verified':False,'new_rank_claim':None}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k!='cases'},indent=2))


if __name__=='__main__':main()
