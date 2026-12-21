"""Static16-row left inverse replay for the formal independence bridge."""
from pathlib import Path
import hashlib
import json

HERE=Path(__file__).resolve().parent


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    p=HERE/'linear_inverse.json'
    assert sha(p)=='11e3cdc3188716e70d6f6216e8d865989d71a680f1d5d2eb877d9d9db78e90df'
    d=json.loads(p.read_text());source=HERE/'data.json'
    assert sha(source)==d['source_data_sha256']
    data=json.loads(source.read_text());columns=data['regular_diagonal_matrix_columns']
    assert d['regular_slot_order']==data['regular_slot_order']
    assert len(d['inverse_rows'])==len(columns)==16
    entries=0
    for i,rec in enumerate(d['inverse_rows']):
        assert rec['regular_index']==i and rec['regular_slot']==d['regular_slot_order'][i]
        rows=rec['source_matrix_entry_rows']
        assert len(rows)==len(set(rows)) and all(0<=j<56 for j in rows)
        h=sum(1<<j for j in rows)
        assert h==rec['dual_functional_56bits']
        for j,g in enumerate(columns):
            assert (h&g).bit_count()%2==(i==j)
            entries+=1
    out={'status':'PASS','linear_inverse_sha256':sha(p),'source_data_sha256':sha(source),
         'independent_verifier_sha256':sha(Path(__file__)),'inverse_rows':16,
         'left_inverse_entries_checked':entries,'gaussian_completeness_assumed':False}
    (HERE/'independent_inverse_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))


if __name__=='__main__':main()
