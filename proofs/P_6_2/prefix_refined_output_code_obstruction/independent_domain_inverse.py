#!/usr/bin/env python3
"""Check every actual representative basis change and its saved inverse."""
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent


def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()


def span(columns):
    assert len(columns)==8 and all(0<=p<256 for p in columns)
    values=[0]
    for column in columns:values+=[v^column for v in values]
    return values


def main():
    cert_path=HERE/'representative_domain_inverse.json';cert=json.loads(cert_path.read_text())
    source=HERE/'classification.json';proof=HERE/'representative_domain_inverse.md'
    assert sha(cert_path)=='cacf2201197f833e8249fb958d71ecf726d0c5d4bf0785b4c17129a0553501e0'
    assert sha(source)==cert['source_classification_sha256']
    assert sha(proof)==cert['proof_sha256']
    codes=json.loads(source.read_text())['representative_codes']
    assert len(codes)==len(cert['records'])==2431
    for ci,((index,inverse),code) in enumerate(zip(cert['records'],codes,strict=True)):
        assert index==ci==code['case_index']
        forward=span(code['domain_basis']);backward=span(inverse)
        assert all(forward[backward[q]]==q and backward[forward[q]]==q for q in range(256))
        assert forward==code['original_points']
        assert code['ordered_weights']==[sum((p&row).bit_count()%2 for row in code['profile_rows']) for p in forward]
    paths=[Path(__file__),cert_path,source,proof,HERE/'agent4_tree_review.json']
    result=dict(status='INDEPENDENT_ALL_ACTUAL_DOMAIN_INVERSES_COORDINATES_AND_WEIGHTS_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in paths},representatives=2431,
        actual_two_sided_basis_identities=2431*16,actual_two_sided_point_identities=2431*512,
        exact_ordered_points_and_codeword_weights=2431*256,
        actual_case_indices_and_eight_bit_columns_checked=True,
        linear_equivalence_and_graph_precomposition_argument_reviewed=True,
        new_compilations_performed_by_binding=False,released_ordinary_rank_conclusion=False,
        scope='Native actual inverse and coordinate/weight witness verification with review of the generic linearity argument. Kernel acceptance, syndrome coverage and complete branch/rank closure remain separate.')
    out=HERE/'agent4_domain_inverse_review.json';encoded=json.dumps(result,indent=2)+'\n'
    if out.exists():assert out.read_text()==encoded,'Refusing to change an existing review.'
    else:out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':main()
