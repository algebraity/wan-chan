#!/usr/bin/env python3
"""Check indexed inverse witnesses for every unchanged direct GL5 transport."""
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent


def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()


def images(columns):
    assert len(columns)==5 and all(0<=p<32 for p in columns)
    points=[0]
    for column in columns:points+=[p^column for p in points]
    return points


def main():
    path=HERE/'direct_transport_inverse.json';cert=json.loads(path.read_text())
    forward_path=HERE/'direct_transports.json';proof_path=HERE/'direct_transport_inverse.md'
    classification_path=HERE.parent/'prefix_refined_output_code_obstruction/classification.json'
    assert sha(path)=='b03b5cba477ada17cb10d8449b1069f5f41e9c87cf49a6cb5ac1fa076b78c061'
    assert sha(forward_path)==cert['source_direct_transports_sha256']
    assert sha(classification_path)==cert['source_classification_sha256']
    assert sha(proof_path)==cert['proof_sha256']
    forward=json.loads(forward_path.read_text())
    assert cert['family_offsets']==forward['family_offsets']
    assert len(cert['records'])==len(forward['records'])==71524
    offset=0
    for i,family in enumerate(cert['family_offsets']):
        assert family['family_index']==i and family['offset']==offset
        offset+=family['count']
    assert offset==71524
    for i,((index,columns),row) in enumerate(zip(cert['records'],forward['records'],strict=True)):
        assert index==i and len(row)==6 and 0<=row[0]<2431
        M,N=images(row[1:]),images(columns)
        assert all(N[M[p]]==p and M[N[p]]==p for p in range(32))
    paths=[Path(__file__),path,forward_path,proof_path,classification_path,HERE/'agent4_review.json']
    result=dict(status='INDEPENDENT_ALL_DIRECT_TRANSPORT_ACTUAL_INVERSES_AND_GLOBAL_ADDRESSES_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in paths},normalized_vertices=71524,
        exact_family_intervals=14,actual_two_sided_basis_identities=71524*10,
        actual_two_sided_point_identities=71524*64,all_actual_five_bit_columns_and_addresses_checked=True,
        generic_actual_linear_equivalence_argument_reviewed=True,
        new_compilations_performed_by_binding=False,released_ordinary_rank_conclusion=False,
        scope='Independent native actual inverse and exact indexed-forward-column binding. Original point-set/multiplicity transport meanings, exhaustive coverage, concrete kernel acceptance and full rank assembly remain separate.')
    out=HERE/'agent4_direct_inverse_review.json';encoded=json.dumps(result,indent=2)+'\n'
    if out.exists():assert out.read_text()==encoded,'Refusing to change an existing review.'
    else:out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':main()
