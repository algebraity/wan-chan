"""Exact small arithmetic and scoped checks of the literal 918 code records."""
from collections import Counter
import hashlib
import itertools
import json
from math import comb
from pathlib import Path
import re
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
CATALOGUE=ROOT/'research/literature_20261010/18_8_6.2'


def span(rows):
    out={0}
    for row in rows:
        out|={r^row for r in out}
    return out


def basis(rows):
    chosen=[]
    sofar={0}
    for row in rows:
        if row not in sofar:
            chosen.append(row)
            sofar|={x^row for x in sofar}
    return chosen


def dot(x,y):
    return (x&y).bit_count()%2


def puncture(word,coordinates):
    return sum(((word>>j)&1)<<i for i,j in enumerate(coordinates))


def literal_records():
    lines=CATALOGUE.read_text().splitlines()
    records=[]
    for i,line in enumerate(lines):
        if line.startswith('?8 18 2 '):
            rows=lines[i+1:i+9]
            assert len(rows)==8 and all(re.fullmatch('[01]{18}',r) for r in rows)
            records.append([int(r,2) for r in rows])
    assert len(records)==918
    return records


def main():
    started=time.time()
    sphere=[]
    for n,k,t in [(15,7,3),(9,6,1),(14,6,3),(8,5,1)]:
        ball=sum(comb(n,j) for j in range(t+1))
        occupied=(1<<k)*ball
        assert occupied>(1<<n)
        sphere.append(dict(n=n,k=k,radius=t,ball_size=ball,
                           required_points=occupied,available_points=1<<n))
    identity_checks=0
    for inside in range(64):
        for outside_weight in range(13):
            a=inside.bit_count()+outside_weight
            b=(inside^63).bit_count()+outside_weight
            assert a+b==6+2*outside_weight
            if min(a,b)>=6:
                assert outside_weight>=3
            identity_checks+=1
    lift_table={3:[3],4:[2,3,4],5:[1,2,3,4,5],6:[0,1,2,3,4,5]}
    for w,allowed in lift_table.items():
        assert [h for h in range(6) if min(w+h,w+6-h)>=6]==allowed

    even13_checks=0
    largest_second_moment=-10000
    for a12 in range(2):
        for a10 in range(4):
            if a12 and a10:
                continue
            for a8 in range(32):
                a6=31-a8-a10-a12
                if a6<0 or a8+2*a10+3*a12>11:
                    continue
                moment=78-6*a6-2*a8+18*a10+54*a12
                assert moment==-108+4*a8+24*a10+60*a12 and moment<=-16
                largest_second_moment=max(largest_second_moment,moment)
                even13_checks+=1
    assert largest_second_moment==-16
    # Five disjoint parity-even triples plus three free coordinates.
    ambient_basis=[v<<(3*j) for j in range(5) for v in (3,5)]+[1<<j for j in range(15,18)]
    ambient=span(ambient_basis)
    assert len(ambient)==8192
    anticode={tail<<15 for tail in range(8)}
    anticode|={(v<<(3*j))|(tail<<15) for j in range(5) for v in (3,5,6) for tail in (0,1)}
    assert len(anticode)==38 and anticode<=ambient
    diameter=max((a^b).bit_count() for a,b in itertools.product(anticode,repeat=2))
    assert diameter==5 and 256*len(anticode)>len(ambient)

    repeated_records=0
    even_records=0
    record_rows=[]
    pair_checks=0
    triple_checks=0
    dual_histogram=Counter()
    for index,rows in enumerate(literal_records(),1):
        words=span(rows)
        assert len(words)==256
        weights={w:w.bit_count() for w in words}
        assert min(v for w,v in weights.items() if w)==6
        even=all(v%2==0 for v in weights.values())
        even_records+=even
        cols=[sum(((row>>i)&1)<<j for j,row in enumerate(rows)) for i in range(18)]
        counts=Counter(cols)
        assert counts[0]==0
        assert max(counts.values())<=2
        duplicates=[c for c,n in counts.items() if n==2]
        assert len(duplicates)<=1
        repeated_records+=bool(duplicates)
        occupied=sorted(c for c in counts if c)
        for a,b in itertools.combinations(occupied,2):
            assert counts[0]+counts[a]+counts[b]+counts[a^b]<=3
            pair_checks+=1
        for abc in itertools.combinations(occupied,3):
            L=span(abc)
            if len(L)==8:
                assert sum(counts[x] for x in L)<=4
                triple_checks+=1
        dual2=sum(a==b for a,b in itertools.combinations(cols,2))
        dual3=[set(t) for t in itertools.combinations(range(18),3)
               if cols[t[0]]^cols[t[1]]^cols[t[2]]==0]
        assert dual2 in (0,1) and len(dual3)<=4
        assert all(not (a&b) for a,b in itertools.combinations(dual3,2))
        assert not dual2 or not dual3
        dual_histogram[(dual2,len(dual3))]+=1

        c=min(w for w,v in weights.items() if v==6)
        support=[j for j in range(18) if c>>j&1]
        remaining=[j for j in range(18) if not c>>j&1]
        residual={puncture(w,remaining) for w in words}
        residual_basis=basis(puncture(row,remaining) for row in rows)
        assert len(support)==6 and len(remaining)==12
        assert len(residual)==128 and len(residual_basis)==7
        assert min(w.bit_count() for w in residual if w)>=3
        assert sum(1<<j for j in range(12) if any(w>>j&1 for w in residual))==4095
        kernel=[w for w in words if puncture(w,remaining)==0]
        assert set(kernel)=={0,c}

        checks=[v for v in range(4096) if all(not dot(v,row) for row in residual_basis)]
        parity_basis=basis(checks)
        assert len(checks)==32 and len(parity_basis)==5
        parity_cols=[sum(((h>>j)&1)<<i for i,h in enumerate(parity_basis)) for j in range(12)]
        assert len(set(parity_cols))==12 and all(parity_cols)
        assert all(len(basis(parity_cols[:j]+parity_cols[j+1:]))==5 for j in range(12))
        residual_weight3=sum(w.bit_count()==3 for w in residual)
        triangles=sum(a^b^d==0 for a,b,d in itertools.combinations(parity_cols,3))
        assert residual_weight3==triangles
        weight6=[w for w,v in weights.items() if v==6]
        neighbors=sum(weights[w^c]==6 for w in weight6 if w!=c)
        assert neighbors==2*residual_weight3

        gauge=support[0]
        other_support=support[1:]
        lifts={puncture(w,remaining):puncture(w,other_support)
               for w in words if not (w>>gauge&1)}
        assert len(lifts)==128 and lifts[0]==0
        for r,s in lifts.items():
            if not r:
                continue
            w,h=r.bit_count(),s.bit_count()
            assert min(w+h,w+6-h)>=6
            if w<=6:
                assert h in lift_table[w]
        # Test linearity on every pair of residual basis directions and every
        # residual word; these generate the complete map.
        for r in residual:
            for b in residual_basis:
                assert lifts[r^b]==lifts[r]^lifts[b]
        record_rows.append(dict(record=index,even=even,
            repeated_nonzero_columns=len(duplicates),dual_weight3_words=len(dual3),weight6_words=len(weight6),
            selected_weight6_word=c,residual_minimum=min(w.bit_count() for w in residual if w),
            residual_weight3_words=residual_weight3))

    out=dict(status='PASS',scope='Arithmetic plus listed-generator diagnostics; not catalogue completeness or Lean proof',
             sphere_contradictions=sphere,residual_weight_identity_checks=identity_checks,
             even13_integer_distributions_checked=even13_checks,
             even13_largest_second_moment=largest_second_moment,
             anticode_size=len(anticode),anticode_diameter=diameter,
             anticode_ordered_pair_distances_checked=len(anticode)**2,
             ambient_dimension=13,ambient_cardinality=len(ambient),required_translates_size=256*len(anticode),
             exact_residual_lift_table=lift_table,literal_records_checked=len(record_rows),
             literal_catalogue_sha256=hashlib.sha256(CATALOGUE.read_bytes()).hexdigest(),
             even_records=even_records,repeated_column_records=repeated_records,
             two_dimensional_column_span_checks=pair_checks,
             three_dimensional_column_span_checks=triple_checks,
             dual_B2_B3_histogram=[dict(B2=k[0],B3=k[1],records=v) for k,v in sorted(dual_histogram.items())],
             weight6_range=[min(r['weight6_words'] for r in record_rows),max(r['weight6_words'] for r in record_rows)],
             residuals_checked=918,record_diagnostics=record_rows,seconds=time.time()-started)
    (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
    summary={k:v for k,v in out.items() if k!='record_diagnostics'}
    print(json.dumps(summary))


if __name__=='__main__':
    main()
