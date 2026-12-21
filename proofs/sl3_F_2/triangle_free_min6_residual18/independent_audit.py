"""Independent finite leaves and scope checks for triangle-free residuals."""
from collections import Counter
from fractions import Fraction
import hashlib
import importlib.util
import itertools
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
P=HERE.parent/'orbit14_two_tight_rank_obstruction/independent_audit.py'
spec=importlib.util.spec_from_file_location('independent_trace',P)
A=importlib.util.module_from_spec(spec)
spec.loader.exec_module(A)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def apply(images,x):
    return A.combine(images,x)


def main():
    data=json.loads((HERE/'data.json').read_text())
    pencil_path=HERE.parent/'pencil_capacity18/data.json'
    assert sha(pencil_path)==data['pencil_source_sha256']
    assert all(z*z>=5*z-6 for z in range(10))
    assert 25*6>18*8
    assert 9*45-123==282 and 36*8==288
    polynomial=[]
    for i in range(19):
        s=18-2*i
        k1=s
        k2=Fraction(s*s-18,2)
        k3=Fraction(s*(s*s-52),6)
        value=Fraction(7,32)+Fraction(k1,8)+Fraction(k2,32)+Fraction(k3,64)
        assert value==-Fraction((i-8)*(i-10)*(i-12),48)
        polynomial.append(value)
    assert polynomial[0]==20 and polynomial[6]==1
    assert all(polynomial[i]<=0 for i in range(8,19,2))
    assert 256*Fraction(7,32)-20==36

    differences={1,2,4,8,15}
    histogram=Counter()
    maxima=[]
    for mask in range(65536):
        points=[x for x in range(16) if mask>>x&1]
        if all((u^v) not in differences for u,v in itertools.combinations(points,2)):
            histogram[len(points)]+=1
            if len(points)==5:
                maxima.append(mask)
    assert max(histogram)==5
    assert {str(k):v for k,v in histogram.items()}==data['graph_independence_histogram']
    assert maxima==data['graph_maximum_independent_masks']
    expected=set(itertools.combinations(range(16),4))
    witnesses=data['missing_set_transports']
    assert len(witnesses)==1820 and {tuple(w['missing']) for w in witnesses}==expected
    type_counts=Counter()
    representatives=[[0,1,2,3],[0,1,2,4]]
    for w in witnesses:
        missing=w['missing']
        images=w['linear_images']
        assert len(images)==4 and len(A.span(images))==16
        ri=w['representative_index']
        assert ri in (0,1)
        assert sorted(apply(images,x)^w['translation'] for x in representatives[ri])==missing
        # Distinct affine four-sets are planes iff their XOR is zero.
        xor=0
        for x in missing:
            xor^=x
        assert (ri==0)==(xor==0)
        type_counts[ri]+=1
    assert type_counts=={0:140,1:1680}
    residual_reports=[]
    for q in data['residual_codes']:
        ri=q['representative_index']
        remaining=[x for x in range(16) if x not in representatives[ri]]
        cols=[1|(x<<1) for x in remaining]
        assert q['missing']==representatives[ri] and q['affine_values']==remaining
        assert cols==q['parity_check_columns'] and len(A.span(cols))==32
        assert all(cols) and len(set(cols))==12
        assert all(x^y^z for x,y,z in itertools.combinations(cols,3))
        words={w for w in range(4096) if apply(cols,w)==0}
        assert len(words)==128 and min(w.bit_count() for w in words if w)==4
        assert len(q['generator_rows'])==7 and A.span(q['generator_rows'])==words
        weights=Counter(w.bit_count() for w in words)
        assert {str(k):v for k,v in weights.items()}==q['word_weight_histogram']
        assert all(any(w>>j&1 for w in words) for j in range(12))
        residual_reports.append(dict(type=ri,dimension=7,minimum=4,full_support=True,
                                     weight_histogram=dict(weights)))
    pencils=json.loads(pencil_path.read_text())
    floor=pencils['direction_floors']
    assert all(floor[x]==A.rank(A.contraction(x)) for x in range(1,256))
    regular=[q for q in pencils['pencils'] if all(floor[x]==6 for x in q['points'])]
    rank_hist=Counter(q['rank'] for q in regular)
    assert rank_hist=={10:5614,9:8}
    low=[q for q in regular if q['rank']==9]
    assert low==data['actual_rank6_low_pencils']
    old_cover=json.loads((HERE.parent/'regular_plane_extension13_query/input.json').read_text())
    special={tuple(q['plane']) for q in old_cover['plane_transports']}
    assert {tuple(q['points']) for q in low}==special
    out=dict(status='PASS',scope='Conditional triangle-free residual cover; complete lift enumeration is a separate packet',
             data_sha256=sha(HERE/'data.json'),constant_weight_bound=24,
             even_minimum6_lower=36,graph_subsets_checked=65536,
             graph_independence_number=5,graph_independence_histogram=dict(histogram),
             affine_missing_set_transports_checked=1820,affine_type_counts=dict(type_counts),
             residual_codes=residual_reports,actual_regular_pencils_checked=5622,
             actual_regular_pencil_rank_histogram=dict(rank_hist),
             special_rank9_pencils_match_plane65=True,formalization_pending=True)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':
    main()
