#!/usr/bin/env python3
"""Check publication manifests and unchanged historical commitments.

With --originals, also replay exact JSON mathematical projections from private
originals. The checker authenticates publication data; it proves no new rank
bound and performs no compiler or solver replay.
"""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[2]
spec=importlib.util.spec_from_file_location('mathematical_projection',ROOT/'code/C_6_2/publication_projection.py')
projection=importlib.util.module_from_spec(spec);spec.loader.exec_module(projection)

def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()

def json_location(value,location):
    if location=='$.search_manifest_sha256':return value['search_manifest_sha256']
    prefix='$.artifact_sha256.'
    assert location.startswith(prefix),location
    return value['artifact_sha256'][location[len(prefix):]]

def verify(bridge_path,originals=None):
    bridge=json.loads(bridge_path.read_text())
    assert bridge['status']=='MATHEMATICAL_PUBLICATION_BRIDGE_CHECKED'
    for name,expected in bridge['verifier_artifact_sha256'].items():
        assert digest(ROOT/name)==expected,('verifier',name)
    json_checks=0
    historical_checks=0
    for record in bridge['records']:
        name=record['path'];published=ROOT/name
        assert digest(published)==record['publication_sha256'],('publication',name)
        if name.endswith('.json'):
            value=json.loads(published.read_text())
            assert projection.project(value)==value,('operational field',name)
            assert projection.canonical_sha256(value)==record['canonical_mathematical_sha256']
            if originals:
                original=originals/name
                assert digest(original)==record['historical_raw_sha256']
                raw=json.loads(original.read_text())
                assert projection.project(raw)==value,('projection',name)
                assert projection.canonical_sha256(raw)==record['canonical_mathematical_sha256']
            json_checks+=1
        for binding in record['historical_bindings']:
            audit=ROOT/binding['audit']
            assert digest(audit)==binding['audit_sha256'],('historical audit changed',str(audit))
            value=json.loads(audit.read_text())
            for location in binding['historical_hash_locations']:
                assert json_location(value,location)==record['historical_raw_sha256']
                historical_checks+=1
    for name,expected in bridge['unchanged_mathematical_artifact_sha256'].items():
        assert digest(ROOT/name)==expected,('mathematical artifact',name)
    return {'status':'PUBLICATION_AND_HISTORICAL_COMMITMENTS_CHECKED',
            'bridge':str(bridge_path.relative_to(ROOT)),
            'publication_files':len(bridge['records']),
            'canonical_json_projections':json_checks,
            'historical_commitment_locations':historical_checks,
            'private_original_comparison':bool(originals),
            'compiler_or_solver_launched':False}

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('bridge',type=Path)
    parser.add_argument('--originals',type=Path)
    args=parser.parse_args()
    print(json.dumps(verify(args.bridge.resolve(),args.originals),indent=2))
if __name__=='__main__':main()
