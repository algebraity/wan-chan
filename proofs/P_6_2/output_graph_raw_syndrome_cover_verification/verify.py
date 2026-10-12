#!/usr/bin/env python3
"""Reproduce exact raw-choice coverage against authenticated family data."""
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


directory = Path(__file__).resolve().parent
metadata = json.loads((directory / 'certificate.json').read_text())
bindings = {
    'source_classification_sha256': directory.parent / 'prefix_refined_output_code_obstruction/classification.json',
    'source_lower_certificate_sha256': directory.parent / 'output_quotient_tail_support/certificate.json',
    'proof_sha256': directory / 'proof.md',
    'schema_sha256': directory / 'certificate_schema.md',
    'raw_cover_sha256': directory / 'raw_cover.bin',
    'checker_sha256': directory / 'check_raw_cover.cpp',
}
for key, path in bindings.items():
    assert metadata[key] == digest(path)
classification = json.loads(bindings['source_classification_sha256'].read_text())
families = [dict(name='projective', heavy_rank=0, triple_mask=0, double_masks=[],
                 normalized_singleton_sets=classification['projective']['normalized_words'])]
families += classification['repeated_families']
assert len(families) == 14
lines = ['14']
for family in families:
    words = family['normalized_singleton_sets']
    lines += [' '.join(map(str, [family['name'], family['heavy_rank'], family['triple_mask'],
                                 len(family['double_masks']), *family['double_masks'], len(words)])),
              ' '.join(map(str, words))]
scratch = directory.parents[2] / '.work/P_6_2/output_graph_raw_syndrome_cover_verification'
scratch.mkdir(parents=True, exist_ok=True)
with tempfile.TemporaryDirectory(prefix='verification_', dir=scratch) as temporary:
    run = Path(temporary)
    input_path, executable = run / 'families.txt', run / 'checker'
    input_path.write_text('\n'.join(lines) + '\n')
    subprocess.run(['g++', '-std=c++17', '-O3', str(directory / 'check_raw_cover.cpp'),
                    '-o', str(executable)], check=True)
    checked = subprocess.run([str(executable), str(input_path), str(directory / 'raw_cover.bin')],
                             check=True, capture_output=True, text=True)
    assert checked.stdout.rstrip().endswith(
        'PASSED_EXACT_RAW_SYNDROME_TRANSPORT_COVER choices 2731613 transports 2486508 '
        'triple_failures 243901 triangle_failures 1204')
    result = dict(status='PASSED_NATIVE_EXACT_RAW_SYNDROME_CHOICE_COVER',
                  certificate_sha256=digest(directory / 'certificate.json'),
                  raw_cover_sha256=metadata['raw_cover_sha256'],
                  proof_sha256=metadata['proof_sha256'],
                  family_checks=checked.stdout.strip().splitlines(),
                  scope='Native finite coverage verification; formal family/graph/global rank closure is separate.')
print(json.dumps(result, indent=2))
