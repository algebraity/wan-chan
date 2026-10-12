#!/usr/bin/env python3
"""Check the saved finite cover/model data without importing its exporter."""
from pathlib import Path
import collections,hashlib,itertools,json,subprocess,sys,tempfile

POINTS=set(range(1,16))
LINES=[t for t in itertools.combinations(range(1,16),3) if t[0]^t[1]^t[2]==0]

def xor(values):
    result=0
    for x in values:result^=x
    return result

def span(images):
    points=[0]
    for q in images:points +=[p^q for p in points]
    return points

def move(word,images):
    image=span(images)
    return sum(((word>>(2*(q-1)))&3)<<(2*(image[q]-1)) for q in range(1,16))

def masses(word):return {q:(word>>(2*(q-1)))&3 for q in range(1,16)}

def triangle_count(counts):return sum(counts[a]*counts[b]*counts[c] for a,b,c in LINES)

def coordinate_permutations(fixed):
    if fixed:return [[1]+[1<<i for i in order] for order in itertools.permutations([1,2,3])]
    return [[1<<i for i in order] for order in itertools.permutations(range(4))]

def necessary(counts,total,z):
    assert set(counts)==POINTS and all(0<=c<=3 for c in counts.values())
    if sum(counts.values())!=total:return False
    triple={p for p in POINTS if counts[p]==3}
    doubled={p for p in POINTS if counts[p]==2}
    occupied={p for p in POINTS if counts[p]}
    if len(triple)>1 or len(doubled)>(3 if triple else 5):return False
    large=doubled|triple
    if any(p^q in occupied for p,q in itertools.combinations(large,2)):return False
    if triple:
        p=next(iter(triple))
        if any(p^q in occupied for q in occupied-{p}):return False
    return triangle_count(counts)+(counts[z] if z else 0)<=16

def enumerate_normalized(total,z):
    required={2,4,8} if z else {1,2,4,8}
    permutations=coordinate_permutations(z==1)
    answers=set()
    def accept(counts):
        if not necessary(counts,total,z):return
        word=sum(counts[p]<<(2*(p-1)) for p in POINTS)
        if all(word<=move(word,images) for images in permutations):answers.add(word)
    for d in range(6):
        for choice in itertools.combinations(range(1,16),d):
            doubled=set(choice);excluded={p^q for p,q in itertools.combinations(choice,2)}
            forced=required-doubled
            if excluded&(doubled|forced):continue
            available=sorted(POINTS-doubled-excluded-forced)
            need=total-2*d-len(forced)
            if not 0<=need<=len(available):continue
            for rest in itertools.combinations(available,need):
                counts=dict.fromkeys(POINTS,0)
                for p in doubled:counts[p]=2
                for p in forced|set(rest):counts[p]=1
                accept(counts)
    for triple in range(1,16):
        for d in range(4):
            for choice in itertools.combinations(sorted(POINTS-{triple}),d):
                doubled=set(choice);large=doubled|{triple}
                excluded={p^q for p,q in itertools.combinations(large,2)}
                forced=required-large
                if excluded&(large|forced):continue
                available=sorted(POINTS-large-excluded-forced)
                need=total-3-2*d-len(forced)
                if not 0<=need<=len(available):continue
                for rest in itertools.combinations(available,need):
                    counts=dict.fromkeys(POINTS,0);counts[triple]=3
                    for p in doubled:counts[p]=2
                    for p in forced|set(rest):counts[p]=1
                    accept(counts)
    return sorted(answers)

def invertible_pair(columns,inverse_columns,dimension):
    assert len(columns)==len(inverse_columns)==dimension
    original=span(columns);inverse=span(inverse_columns)
    assert sorted(original)==sorted(inverse)==list(range(1<<dimension))
    assert all(inverse[original[q]]==q and original[inverse[q]]==q for q in range(1<<dimension))

def main():
    directory=Path(sys.argv[1]).resolve() if len(sys.argv)>1 else Path(__file__).resolve().parent
    root=directory.parents[2]
    filename='classification.json' if (directory/'classification.json').exists() else 'TwelveClassificationCertificate.json'
    raw=(directory/filename).read_bytes();cert=json.loads(raw)
    source=(root/'proofs/P_6_2/output_quotient_tail_support/certificate.json').read_bytes()
    previous=(root/'proofs/P_6_2/output_profile_twelve_distinct_rows/certificate.json').read_bytes()
    assert cert['source_certificate_sha256']==hashlib.sha256(source).hexdigest()
    assert cert['preceding_twelve_row_certificate_sha256']==hashlib.sha256(previous).hexdigest()
    assert cert['field']==2 and cert['coordinate_dimension']==8 and cert['syndrome_dimension']==4
    lower={r['coordinate_word']:r['lower'] for r in json.loads(source)['all_nonzero_quotient_words']};lower[0]=0
    assert sorted(lower)==list(range(256))
    assert len(cert['parity_slices'])==256
    for p,record in enumerate(cert['parity_slices']):
        allowed=[q for q in range(1,256) if lower[q]<=3 and (p&q).bit_count()%2]
        assert record==dict(parity_word=p,allowed_odd=allowed) and len(allowed)<=16
    assert len(cert['cases'])==547
    for i,case in enumerate(cert['cases']):
        assert case['case_index']==i
        counts=masses(case['singleton_mass_word']);z=case['weighted_syndrome'];total=12 if z is None else 11
        assert z in [None,0,1] and necessary(counts,total,z)
        columns=[q for q in range(1,16) for _ in range(counts[q])]+([] if z is None else [z])
        assert len(columns)==12 and columns==case['syndrome_columns']
        H=[sum(((q>>j)&1)<<t for t,q in enumerate(columns)) for j in range(4)]
        assert H==case['parity_check_rows']
        positions=case['parity_minor_columns'];assert len(set(positions))==4 and all(0<=p<12 for p in positions)
        invertible_pair([columns[p] for p in positions],case['parity_minor_inverse_columns'],4)
        G=case['kernel_generators'];assert len(G)==8 and all(0<g<4096 for g in G)
        assert all((h&g).bit_count()%2==0 for h in H for g in G)
        free=case['kernel_identity_minor_rows'];assert len(set(free))==8 and all(0<=p<12 for p in free)
        assert all(((g>>p)&1)==(a==b) for a,g in enumerate(G) for b,p in enumerate(free))
        rows=[sum(((g>>t)&1)<<j for j,g in enumerate(G)) for t in range(12)]
        expected=rows+[0] if z is None else rows+[rows[-1]]
        assert case['profile_rows']==expected
        invertible_pair(case['domain_basis'],case['domain_basis_inverse_columns'],8)
    coverage=0
    assert [f['kind'] for f in cert['families']]==['unweighted','weighted_zero','weighted_nonzero']
    for family,z,total in zip(cert['families'],[None,0,1],[12,11,11]):
        assert family['weighted_syndrome']==z and family['singleton_total']==total
        assert family['required_occupied_units']==([2,4,8] if z else [1,2,4,8])
        assert family['coordinate_permutation_group_size']==(6 if z==1 else 24)
        generated=enumerate_normalized(total,z)
        cover=family['cover']
        assert [r['mass_word'] for r in cover]==generated
        assert family['normalized_canonical_pattern_count']==len(cover)
        for record in cover:
            case=cert['cases'][record['case_index']]
            assert case['weighted_syndrome']==z
            forward=record['representative_to_actual_columns'];backward=record['actual_to_representative_columns']
            invertible_pair(forward,backward,4)
            if z==1:assert forward[0]==backward[0]==1
            assert move(case['singleton_mass_word'],forward)==record['mass_word']
            assert move(record['mass_word'],backward)==case['singleton_mass_word']
        coverage+=len(cover)
    treepath=directory/cert['embedding_tree_file']
    assert cert['embedding_tree_sha256']==hashlib.sha256(treepath.read_bytes()).hexdigest()
    with treepath.open() as stream:
        assert stream.readline().strip()=='TanukiOutputCodeEmbeddingTrees1'
        assert int(stream.readline())==547
        for i,case in enumerate(cert['cases']):
            parts=stream.readline().split();assert parts[0]=='CASE' and int(parts[1])==i
            assert int(parts[2])==case['representative_word'];nodes=int(parts[3]);assert int(parts[4])==nodes-1
            parts=stream.readline().split();assert parts[0]=='ROWS' and list(map(int,parts[1:]))==case['profile_rows']
            points=span(case['domain_basis']);parts=stream.readline().split()
            assert parts[0]=='ORIGINAL_POINTS' and list(map(int,parts[1:]))==points
            weights=[sum((q&x).bit_count()%2 for x in case['profile_rows']) for q in points]
            parts=stream.readline().split();assert parts[0]=='WEIGHTS' and list(map(int,parts[1:]))==weights
            for _ in range(nodes):assert stream.readline().startswith('N ')
        assert not stream.read().strip()
    checker=directory/'check_embedding_trees.cpp'
    if not checker.exists():checker=directory/'check_embedding_trees.cpp'
    with tempfile.TemporaryDirectory(prefix='verify-output-code-',dir=root/'.work') as temporary:
        tmp=Path(temporary);(tmp/'lower.txt').write_text(' '.join(str(lower[q]) for q in range(1,256))+'\n')
        subprocess.run(['g++','-O3','-std=c++17',str(checker),'-o',str(tmp/'checker')],check=True)
        checked=json.loads(subprocess.check_output([str(tmp/'checker'),str(treepath),str(tmp/'lower.txt')],text=True))
    print(json.dumps(dict(status='PASSED_NATIVE_SAVED_COVER_AND_EMBEDDING_CERTIFICATE',
        classification_sha256=hashlib.sha256(raw).hexdigest(),embedding_tree_sha256=cert['embedding_tree_sha256'],
        source_certificate_sha256=hashlib.sha256(source).hexdigest(),
        actual_representative_codes=547,canonical_normalized_cover_entries=coverage,
        families=[dict(kind=f['kind'],entries=len(f['cover'])) for f in cert['families']],
        saved_tree_check=checked,
        scope='Native finite saved-data verification. Generic profile bridge/completeness and Lean kernel verification are separate requirements.'),indent=2))


if __name__=='__main__':main()
