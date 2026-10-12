#!/usr/bin/env python3
"""Parse the literal Lean arrays and compare every field to unchanged JSON."""
import hashlib
import json
from pathlib import Path
import re

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent

def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def parse_arrays(source):
    result={}
    for name,expression in re.findall(r'^def (\w+Array) : [^\n]+ := ([^\n]+)$',source,re.M):
        assert re.fullmatch(r'[0-9\s,#\[\]]+',expression),name
        assert expression.startswith('#[') and name not in result
        result[name]=json.loads(expression.replace('#[','['))
    return result

def count(value):return sum(map(count,value)) if isinstance(value,list) else 1
def main():
    certificate=HERE/'certificate.json'
    data_path=ROOT/'lean/P_6_2/output_profile_distinct_rows/Data.lean'
    original=HERE.parent/'output_quotient_tail_support/certificate.json'
    assert digest(certificate)=='6f09269cd558f7861ae9c28eecfd756c50b84f3859c266b3be45697e643eda64'
    assert digest(data_path)=='12badc292cd4d67b16ba7c605c9153b15378239bd721f275fe717343e42057ca'
    source=json.loads(original.read_text());cert=json.loads(certificate.read_text())
    assert cert['source_certificate_sha256']==digest(original)
    expected={
       'savedLowerArray':[r['lower'] for r in source['all_nonzero_quotient_words']],
       'weightTwoArray':cert['weight_two_allowed'],
       'weightAtMostThreeArray':cert['weight_at_most_three_allowed'],
       'isolatedArray':cert['isolated_weight_two_masks'],
       'uniqueLineArray':cert['weight_two_lines'][0],
       'basisArray':[r['basis'] for r in cert['spaces']],
       'spanArray':[r['span'] for r in cert['spaces']]}
    actual=parse_arrays(data_path.read_text())
    assert actual==expected and sum(map(count,actual.values()))==353
    print(json.dumps({'status':'INDEPENDENT_DISTINCT_PROFILE_LITERAL_BINDING_PASSED',
                      'literal_data':str(data_path.relative_to(ROOT)),
                      'literal_data_sha256':digest(data_path),
                      'certificate_sha256':digest(certificate),
                      'source_certificate_sha256':digest(original),
                      'verifier_sha256':digest(Path(__file__).resolve()),
                      'literal_arrays':7,'integer_fields':353,
                      'every_field_and_nested_array_position_matches':True,
                      'generic_coding_or_profile_unsat_claimed':False,
                      'scope':'Literal data equality only; successful finite Lean facts and generic coding closure are separate.'},indent=2))
if __name__=='__main__':main()
