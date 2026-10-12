#!/usr/bin/env python3
"""Reproduce exact heavy-shape coverage and actual inverse/transport checks."""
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
    'proof_sha256': directory / 'proof.md',
    'schema_sha256': directory / 'certificate_schema.md',
    'heavy_cover_sha256': directory / 'heavy_cover.bin',
    'checker_sha256': directory / 'check_heavy_cover.cpp',
}
for key, path in bindings.items():
    assert metadata[key] == digest(path)
classification = json.loads(bindings['source_classification_sha256'].read_text())
families = [dict(triple_mask=0, double_masks=[])] + classification['repeated_families']
assert len(families) == 14
lines = ['14']
for family in families:
    lines.append(' '.join(map(str, [family['triple_mask'], len(family['double_masks']),
                                    *family['double_masks']])))
scratch = directory.parents[2] / '.work/P_6_2/heavy_syndrome_shape_cover'
scratch.mkdir(parents=True, exist_ok=True)
with tempfile.TemporaryDirectory(prefix='verification_', dir=scratch) as temporary:
    run = Path(temporary)
    input_path, executable = run / 'targets.txt', run / 'checker'
    input_path.write_text('\n'.join(lines) + '\n')
    subprocess.run(['g++', '-std=c++17', '-O3', str(directory / 'check_heavy_cover.cpp'),
                    '-o', str(executable)], check=True)
    checked = subprocess.run([str(executable), str(input_path), str(directory / 'heavy_cover.bin')],
                             check=True, capture_output=True, text=True)
    assert checked.stdout.rstrip().endswith(
        'PASSED_EXACT_HEAVY_SHAPE_TRANSPORT_COVER records 346674 maps 269019 violations 77655')
    result = dict(status='PASSED_NATIVE_EXACT_HEAVY_SHAPE_COVER',
                  certificate_sha256=digest(directory / 'certificate.json'),
                  heavy_cover_sha256=metadata['heavy_cover_sha256'],
                  frame_checks=checked.stdout.strip().splitlines(),
                  scope='Native actual finite coverage; matching formalization and global rank closure are separate.')
print(json.dumps(result, indent=2))
