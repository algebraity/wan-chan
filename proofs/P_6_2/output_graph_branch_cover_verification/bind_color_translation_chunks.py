#!/usr/bin/env python3
"""Bind the final 64-entry color-cache blocks to all original flat entries."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('flat',HERE/'bind_flat_mask_data.py')
flat=importlib.util.module_from_spec(spec);spec.loader.exec_module(flat)


def main():
    leaf=ROOT/'lean/P_6_2/output_graph_branch_cover_verification'
    original=leaf/'CommonMaskData.lean';path=leaf/'ColorTranslationChunks.lean'
    old=flat.definitions(original);new=flat.definitions(path)
    values=flat.array(old['colorTranslations']);colors=flat.array(old['colorMasks'])
    assert len(values)==12288 and len(colors)==7
    names=[f'translation_{b}_{a}' for b in range(6) for a in range(32)]
    assert [name for name in new if name!='translatedBlock']==names
    for b in range(6):
        for block in range(32):
            array=flat.array(new[f'translation_{b}_{block}'])
            assert len(array)==64
            assert array==values[b*2048+block*64:b*2048+(block+1)*64]
    expected='match b,a/64 with'+''.join(
        f'| {b},{a} => translation_{b}_{a}[a%64]!' for b in range(6) for a in range(32))+'| _,_ => 0'
    assert re.sub(r'\s+','',new['translatedBlock'])==re.sub(r'\s+','',expected)
    # Authenticate the exact toggle recurrence against the existing literal
    # half masks. All 192 blocks are full, so each valid lookup is bounded.
    mask_path=leaf/'BitMaskData.lean';data=flat.definitions(mask_path)
    masks=flat.array(data['lowMasks'])
    assert len(masks)==11
    for b in range(6):
        assert values[b*2048]==colors[b]
        for a in range(1,2048):
            k=a.bit_length()-1;parent=a^(1<<k);m=values[b*2048+parent]
            toggle=((m&masks[k])<<(1<<k))|((m>>(1<<k))&masks[k])
            assert values[b*2048+a]==toggle
    prior=HERE/'agent4_flat_mask_data_binding.json';previous=json.loads(prior.read_text())
    assert previous['artifact_sha256'][str(original.relative_to(ROOT))]==flat.sha(original)
    paths=[Path(__file__),HERE/'bind_flat_mask_data.py',path,original,mask_path,prior,
           HERE/'agent4_translation_cache_binding.json']
    result=dict(status='INDEPENDENT_COLOR_TRANSLATION_CHUNK_CONCATENATION_DISPATCH_AND_RECURRENCE_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):flat.sha(p) for p in paths},
        bounds=6,chunks=192,entries_per_chunk=64,exact_entries=12288,
        all_nat_dispatch_cases_and_zero_default_checked=True,base_rows_checked=6,
        exact_high_bit_toggle_recurrences_checked=12282,
        prior_public_flat_binding_preserved=True,new_compilations_performed_by_binding=False,
        concrete_kernel_acceptance_claimed=False,released_ordinary_rank_conclusion=False,
        scope='Native exact final color-cache chunk and getter binding to the independently reconstructed public flat table. Kernel evaluation of the recurrence checker and subsequent concrete MaskSystem construction remain separate.')
    out=HERE/'agent4_color_translation_chunks_binding.json';encoded=json.dumps(result,indent=2)+'\n'
    if out.exists():assert out.read_text()==encoded,'Refusing to change an existing binding.'
    else:out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':main()
