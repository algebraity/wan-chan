#!/usr/bin/env python3
"""Bind every descriptor literal leaf and the all-natural getter assembly."""
import importlib.util
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3];HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('flat',HERE/'bind_flat_mask_data.py')
flat=importlib.util.module_from_spec(spec);spec.loader.exec_module(flat)


def main():
    leaf=ROOT/'lean/P_6_2/output_graph_branch_cover_verification'
    old_path=leaf/'BranchDescriptorData.lean';chunks=leaf/'DescriptorChunks.lean'
    old=flat.descriptors(flat.definitions(old_path)['branchDescriptorArray'])
    definitions=flat.definitions(chunks)
    assert len(old)==122816
    names=[]
    for b in range(480):
        name=f'descriptorBlock{b:04d}';names.append(name)
        actual=flat.descriptors(definitions[name])
        assert actual==old[256*b:256*(b+1)]
        assert len(actual)==(256 if b<479 else 192)
    assert list(definitions)==names+['descriptorBlock','getDescriptor']
    # Exhaustively prove the natural-index conditional partition by intervals.
    tokens=re.findall(r'#\[\]|[A-Za-z_]\w*|\d+|[()<]',definitions['descriptorBlock'])
    assert ''.join(tokens)==re.sub(r'\s+','',definitions['descriptorBlock'])
    pos=0
    def parse():
        nonlocal pos
        t=tokens[pos];pos+=1
        if t=='(':
            v=parse();assert tokens[pos]==')';pos+=1;return v
        if t=='if':
            assert tokens[pos:pos+2]==['i','<'];pos+=2;k=int(tokens[pos]);pos+=1
            assert tokens[pos]=='then';pos+=1;a=parse();assert tokens[pos]=='else';pos+=1
            return k,a,parse()
        assert t=='#[]' or t in names
        return t
    tree=parse();assert pos==len(tokens);intervals=[]
    def visit(t,lo,hi):
        if hi is not None and lo>=hi:return
        if isinstance(t,str):
            if t=='#[]':assert lo==480 and hi is None
            else:assert (lo,hi)==(int(t[-4:]),int(t[-4:])+1)
            intervals.append((lo,hi));return
        cut,a,b=t;visit(a,lo,min(cut,hi) if hi is not None else cut);visit(b,max(lo,cut),hi)
    visit(tree,0,None)
    assert intervals==[(b,b+1) for b in range(480)]+[(480,None)]
    assert re.sub(r'\s+','',definitions['getDescriptor'])=='(descriptorBlock(i/256)).getD(i%256)default'
    prior=HERE/'agent4_flat_mask_data_binding.json'
    assert json.loads(prior.read_text())['artifact_sha256'][str(old_path.relative_to(ROOT))]==flat.sha(old_path)
    audit_path=leaf/'descriptor_verification.json';audit=json.loads(audit_path.read_text())
    assert audit['status']=='CHECKED' and audit['descriptor_count']==122816
    assert audit['literal_block_count']==480 and audit['dispatch_group_count']==30
    assert len(audit['checks'])==512
    records={};axioms=set()
    for row in audit['checks']:
        source=ROOT/row['source'];checked=ROOT/row['checked_source']
        assert row['source'] not in records and row['source_identical_to_checked_copy'] is True
        assert row['exitcode']==0
        assert flat.sha(source)==flat.sha(checked)==row['source_sha256']
        assert flat.sha(ROOT/row['olean'])==row['olean_sha256']
        output=row['proof_axiom_output']
        assert not re.search(r'\bsorryAx\b|Lean\.ofReduceBool|Lean\.trustCompiler',output)
        for raw in re.findall(r'depends on axioms:\s*\[([^\]]*)\]',output):
            found={v.strip() for v in raw.split(',') if v.strip()}
            assert found<={'propext','Classical.choice','Quot.sound'};axioms|=found
        records[row['source']]=row
    expected=[leaf/'DescriptorGetterTools.lean']
    expected += [leaf/f'DescriptorCheck{b:04d}.lean' for b in range(480)]
    expected += [leaf/f'DescriptorDispatch{g:04d}.lean' for g in range(30)]
    expected += [leaf/'DescriptorGetterAssembly.lean']
    assert set(records)=={str(p.relative_to(ROOT)) for p in expected}
    for b in range(480):
        text=(leaf/f'DescriptorCheck{b:04d}.lean').read_text()
        assert re.findall(r'theorem descriptor_check_(\d{4}) : descriptorBlockCheck descriptorBlock(\d{4})=true := by decide \+kernel',text)==[(f'{b:04d}',f'{b:04d}')]
        assert f'.descriptor_check_{b:04d}' in records[str((leaf/f'DescriptorCheck{b:04d}.lean').relative_to(ROOT))]['proof_axiom_output']
    for g in range(30):
        path=leaf/f'DescriptorDispatch{g:04d}.lean';text=path.read_text()
        imports=re.findall(r'^import (\S+)',text,re.M)
        assert imports==['P_6_2.output_graph_branch_cover_verification.DescriptorGetterTools']+[
            f'P_6_2.output_graph_branch_cover_verification.DescriptorCheck{b:04d}' for b in range(16*g,16*g+16)]
        assert f'(hlo : {16*g}≤b) (hhi : b<{16*g+16})' in text
        assert re.findall(r'exact descriptor_check_(\d{4})',text)==[f'{b:04d}' for b in range(16*g,16*g+16)]
        assert re.findall(r'have hb : b=(\d+)',text)==[str(b) for b in range(16*g,16*g+16)]
    tools=leaf/'DescriptorGetterTools.lean';text=tools.read_text()
    assert 'descriptor_default_checked : descriptorCoverNat (default : RawBranchDescriptor)=true := by decide +kernel' in text
    assert '(ds.getD r default)=true' in text and 'by_cases hr : r<ds.size' in text
    assert 'getD_fallback_checked ds r default' in text and 'exact descriptor_default_checked' in text
    assembly=leaf/'DescriptorGetterAssembly.lean';text=assembly.read_text()
    assert re.findall(r'^import (\S+)',text,re.M)==[
        f'P_6_2.output_graph_branch_cover_verification.DescriptorDispatch{g:04d}' for g in range(30)]
    assert re.findall(r'exact descriptor_dispatch_group_(\d{4})',text)==[f'{g:04d}' for g in range(30)]
    assert 'theorem descriptor_dispatch_all (b : Nat)' in text and 'by_cases hb : b<480' in text
    assert 'descriptorBlockCheck,Array.toList_empty,List.all_nil' in text
    assert 'theorem descriptor_getter_all (i : Nat)' in text
    assert 'descriptor_block_getter _ (descriptor_dispatch_all (i/256)) (i%256)' in text
    paths=[Path(__file__),HERE/'bind_flat_mask_data.py',old_path,chunks,prior,audit_path,leaf/'descriptor_semantics.md',*expected]
    result=dict(status='INDEPENDENT_ALL_DESCRIPTOR_LITERAL_LEAVES_AND_TOTAL_GETTER_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):flat.sha(p) for p in paths},
        exact_descriptors=122816,literal_blocks=480,full_block_size=256,last_block_size=192,
        exact_numerical_leaf_scopes=480,dispatch_groups=30,leaves_per_group=16,
        authenticated_isolated_source_object_records=512,
        all_natural_balanced_dispatch_and_empty_fallback_checked=True,
        partial_last_block_and_every_element_fallback_checked=True,
        default_descriptor_kernel_accepted=True,all_natural_descriptor_cover_endpoint_authenticated=True,
        reported_axioms=sorted(axioms),new_compilations_performed_by_binding=False,
        separate_imported_dependency_authentication_required=True,released_ordinary_rank_conclusion=False,
        scope='Exact descriptor data and all-natural cover predicate endpoint. Existing isolated ordinary Lean source/object records are authenticated. Their imported closure, complete branch rows, actual code semantics and final rank assembly remain separate.')
    out=HERE/'agent4_descriptor_getters_binding.json';encoded=json.dumps(result,indent=2)+'\n'
    if out.exists():assert out.read_text()==encoded,'Refusing to change an existing binding.'
    else:out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':main()
