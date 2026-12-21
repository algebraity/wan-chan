"""Independent static witness replay for the two coordinate code classes."""
import hashlib
import itertools
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]


def span(rows):
    out={0}
    for row in rows:
        out|={x^row for x in out}
    return out


def combine(rows,mask):
    value=0
    for i,row in enumerate(rows):
        if mask>>i&1:
            value^=row
    return value


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    source=HERE.parent/'triangle_free_min6_lifts18/data.json'
    covered=json.loads(source.read_text())['code_cases']
    data=json.loads((HERE/'data.json').read_text())
    assert sha(source)==data['lift_cover_source_sha256']
    representatives={int(k):v for k,v in data['representative_case_indices'].items()}
    assert representatives=={19:0,20:2}
    assert len(covered)==len(data['equivalences'])==336
    class_counts={19:0,20:0}
    for index,q in enumerate(data['equivalences']):
        assert q['case_index']==index
        target=representatives[q['A6']]
        assert q['representative_case_index']==target
        perm=q['coordinate_permutation']
        H=q['row_basis_images']
        assert len(perm)==18 and sorted(perm)==list(range(18))
        assert len(H)==8 and len(span(H))==256
        src=covered[index]['generator_rows']
        dst=covered[target]['generator_rows']
        def permute(word):
            value=0
            for old,new in enumerate(perm):
                if word>>old&1:
                    value|=1<<new
            return value
        for s,h in zip(src,H):
            assert permute(s)==combine(dst,h)
        source_words=span(src)
        target_words=span(dst)
        assert len(source_words)==len(target_words)==256
        assert {permute(word) for word in source_words}==target_words
        assert sum(w.bit_count()==6 for w in source_words)==q['A6']
        assert sum(w.bit_count()==6 for w in target_words)==q['A6']
        class_counts[q['A6']]+=1
    for rec,index in zip(data['canonical_codes'],[0,2]):
        assert rec=={k:covered[index][k] for k in ('generator_rows','factor_columns','weight_histogram')}
        cols=[sum(((row>>j)&1)<<i for i,row in enumerate(rec['generator_rows'])) for j in range(18)]
        assert cols==rec['factor_columns']
    assert class_counts=={19:240,20:96}
    out=dict(status='PASS',scope='Exactly two coordinate code classes; complete physical GL8 freedom remains',
             data_sha256=sha(HERE/'data.json'),source_sha256=sha(source),
             equivalence_witnesses=336,basis_identities=2688,full_codeword_images_checked=86016,
             coordinate_classes=2,class_counts=class_counts,
             distinct_classes_by_weight6_counts=[19,20],formalization_pending=True,
             no_catalogue_premise=True,no_global_rank_claim=True)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':
    main()
