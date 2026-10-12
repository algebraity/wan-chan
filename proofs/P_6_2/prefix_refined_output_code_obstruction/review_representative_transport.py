#!/usr/bin/env python3
"""Bind the constructive representative-kernel proof to every actual minor."""
import hashlib
import json
from pathlib import Path
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent


def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    source=HERE/'classification.json';proof=HERE/'representative_code_transport.md'
    assert sha(source)=='47cb3defc92c56dc5d4b37b2dc8a3f49b0119d028d865b370776c8aa0d26250a'
    codes=json.loads(source.read_text())['representative_codes']
    assert len(codes)==2431
    for ci,code in enumerate(codes):
        H=code['syndrome_columns'];K=code['kernel_generators']
        h=code['syndrome_identity_minor_columns'];f=code['kernel_identity_minor_rows']
        assert code['case_index']==ci and len(H)==13 and len(K)==8
        assert len(h)==5 and len(f)==8 and sorted(h+f)==list(range(13))
        assert [H[s] for s in h]==[1<<j for j in range(5)]
        for j,column in enumerate(K):
            assert 0<=column<8192
            assert sum(((column>>s)&1)<<i for i,s in enumerate(f))==1<<j
            image=0
            for s in range(13):
                if column>>s&1:image^=H[s]
            assert image==0
        assert code['profile_rows']==[sum(((K[j]>>s)&1)<<j for j in range(8)) for s in range(13)]
    paths=[Path(__file__),source,proof,HERE/'representative_domain_inverse.md',
           HERE/'agent4_domain_inverse_review.json',HERE/'adversarial_mathematical_review.md',
           HERE.parent/'prefix_refined_output_code_bridge/proof.md']
    result=dict(status='INDEPENDENT_CONSTRUCTIVE_KERNEL_MINORS_AND_REPRESENTATIVE_GRAPH_TRANSPORT_REVIEW_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in paths},representatives=2431,
        all_complementary_H_G_identity_minors_and_zero_syndromes_checked=True,
        all_profile_transpose_identities_checked=True,
        explicit_kernel_inverse_by_information_positions_reviewed=True,
        actual_coordinate_permutation_orientation_H_P_equals_M_sigma_reviewed=True,
        actual_graph_transfer_Q_equals_phi_inverse_P_inverse_K_D_reviewed=True,
        weight_and_quotient_invertibility_preservation_reviewed=True,
        zero_or_repeated_generator_rows_and_syndrome_coloops_permitted=True,
        new_compilations_performed_by_binding=False,released_ordinary_rank_conclusion=False,
        scope='Independent actual minor/transpose binding and mathematical review of the constructive kernel and common-coordinate graph transport. Formal finite meanings, exhaustive covers, concrete branch acceptance and complete rank assembly remain separate.')
    out=HERE/'agent4_representative_transport_review.json';encoded=json.dumps(result,indent=2)+'\n'
    if out.exists():assert out.read_text()==encoded,'Refusing to change an existing review.'
    else:out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':main()
