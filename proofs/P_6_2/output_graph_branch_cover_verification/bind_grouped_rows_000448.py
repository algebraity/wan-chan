#!/usr/bin/env python3
"""Incrementally bind the additional two original-predicate graph groups."""
import importlib.util
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
HELPER=HERE/'bind_fiber_masks.py'
spec=importlib.util.spec_from_file_location('helper',HELPER)
helper=importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)
original_sha=helper.sha
digests={}
def sha(path):
    path=Path(path);s=path.stat();key=(path.resolve(),s.st_ino,s.st_size,s.st_mtime_ns)
    if key not in digests:digests[key]=original_sha(path)
    return digests[key]
helper.sha=sha


def main():
    base=ROOT/'results/P_6_2/output_graph_branch_cover_verification'
    full_path=base/'grouped_rows_formal_000448.json';scoped_path=base/'grouped_rows_kernel_000448.json'
    old_path=base/'grouped_rows_formal_000320.json';old_scoped_path=base/'grouped_rows_kernel_000320.json'
    old_binding_path=HERE/'agent4_grouped_rows_000320_binding.json'
    weight_path=base/'case_weight_bindings_kernel_verification.json';weight_binding_path=HERE/'agent4_all_case_weights_binding.json'
    rep_path=ROOT/'results/P_6_2/prefix_refined_output_code_obstruction/representative_formal_verification.json'
    rep_binding_path=HERE.parent/'prefix_refined_output_code_obstruction/agent4_representative_kernel_binding.json'
    assert sha(full_path)=='7c3ba2d4447717ee381c3cc0fdb64d9a4cd8b75f3a7e48a89a13a7203bec54d2'
    assert sha(scoped_path)=='e8e58b622f33d01520ea191e4b844b90e3569cf165d8694a4814124ddab4fd35'
    assert sha(old_binding_path)=='f9fae861c7479b002bca5fba9a31238d2fd32fb91c278e9e65ad3dd79e9f257d'
    assert sha(weight_binding_path)=='c5fe41abe58510b2ff9d4b2f6c1eaef8d594d08ef38a256c62278e33089e6aae'
    assert sha(rep_binding_path)=='fb0ab202a4cd16e1c89debb335bd751931a3b0ded1da8088a30bdd759e168d10'
    full,scoped,old,old_scoped,old_binding,weight,weight_binding,rep,rep_binding=[json.loads(p.read_text()) for p in
        [full_path,scoped_path,old_path,old_scoped_path,old_binding_path,weight_path,weight_binding_path,rep_path,rep_binding_path]]
    for p,b in [(old_path,old_binding),(old_scoped_path,old_binding),(weight_path,weight_binding),(rep_path,rep_binding)]:
        assert b['artifact_sha256'][str(p.relative_to(ROOT))]==sha(p)
    assert full['status']==scoped['status']=='CHECKED'
    assert not full['checks'] and len(full['reused_compilations'])==3199
    current={r['source']:r for r in full['reused_compilations']}
    previous={r['source']:r for r in old['reused_compilations']}
    known={s:{(r['source_sha256'],r['olean_sha256'])} for s,r in previous.items()}
    for a in [weight,rep]:
        for r in a.get('checks',[])+a.get('reused_compilations',[]):
            known.setdefault(r['source'],set()).add((r['source_sha256'],r['olean_sha256']))
    assert set(previous)<=set(current) and len(previous)==2643
    for s,r in previous.items():
        assert (current[s]['source_sha256'],current[s]['olean_sha256'])==(r['source_sha256'],r['olean_sha256'])
        assert sha(ROOT/s)==r['source_sha256']==old_binding['artifact_sha256'][s]
    added=set(current)-set(previous);assert len(added)==556
    audits={};resolved={};axioms=set(old_binding['reported_axioms']);authenticated_new=set()
    def load(p):
        if p not in audits:
            audits[p]=json.loads(p.read_text());assert audits[p]['status']=='CHECKED'
        return audits[p]
    def resolve(p,s,pair,stack=()):
        assert p not in stack;key=(p,s,pair)
        if key in resolved:return resolved[key]
        a=load(p);direct=[r for r in a.get('checks',[]) if r['source']==s]
        if direct:
            assert len(direct)==1;r=direct[0]
            assert (r['source_sha256'],r['olean_sha256'])==pair
            if s not in authenticated_new:
                axioms.update(helper.checked_record(r))
                if r.get('checked_source'):assert sha(ROOT/r['checked_source'])==r['source_sha256']
                if 'public_source_byte_identical_to_checked_source' in r:assert r['public_source_byte_identical_to_checked_source'] is True
                authenticated_new.add(s)
        else:
            links=[r for r in a.get('reused_compilations',[]) if r['source']==s];assert len(links)==1
            link=links[0];p2=ROOT/link['audit'];assert sha(p2)==link['audit_sha256']
            r=resolve(p2,s,(link['source_sha256'],link['olean_sha256']),stack+(p,))
            assert (r['source_sha256'],r['olean_sha256'])==pair
        resolved[key]=r;return r
    added_known=[];added_unknown=[]
    for s,r in current.items():
        assert sha(ROOT/s)==r['source_sha256']
        p=ROOT/r['audit'];assert sha(p)==r['audit_sha256']
        for mod in re.findall(r'^import (P_6_2\.\S+)',(ROOT/s).read_text(),re.M):
            assert 'lean/'+mod.replace('.', '/')+'.lean' in current
        if s in added:
            pair=(r['source_sha256'],r['olean_sha256'])
            if pair in known.get(s,set()):added_known.append(s)
            else:resolve(p,s,pair);added_unknown.append(s)
            copied=ROOT/'.work/agent1/P_6_2/grouped_rows_closure_000448_olean'/(
                s.removeprefix('lean/').removesuffix('.lean')+'.olean')
            assert copied.is_file() and not copied.is_symlink() and sha(copied)==r['olean_sha256']
    assert len(added_known)==130 and len(added_unknown)==len(authenticated_new)==426
    assert sum('WeightBinding.lean' in s for s in added_known)==128
    assert sum('RepresentativeSmallPart' in s for s in added_known)==2
    assert len(scoped['checks'])==len({r['source'] for r in scoped['checks']})==943
    old_scoped_pairs={(r['source'],r['source_sha256'],r['olean_sha256']) for r in old_scoped['checks']}
    for r in scoped['checks']:
        s=r['source'];pair=(r['source_sha256'],r['olean_sha256'])
        assert pair==(current[s]['source_sha256'],current[s]['olean_sha256'])
        if (s,*pair) not in old_scoped_pairs and pair not in known.get(s,set()):
            resolve(scoped_path,s,pair)
    assert len(scoped['frozen_imports'])==3192
    for mod,r in old_scoped['frozen_imports'].items():assert scoped['frozen_imports'][mod]==r
    manifests=[];memberships=[];loaded_union={};normalizations=0
    for g in [4,12]:
        p=ROOT/f'.work/agent1/P_6_2/grouped_case_rows/audits/GroupedCaseRows{g:03d}.inputs.json';manifests.append(p)
        inputs=json.loads(p.read_text());memberships.append(dict(group=g,manifest_sha256=sha(p),loaded_modules=sorted(inputs)))
        for mod,r in inputs.items():
            s='lean/'+mod.replace('.', '/')+'.lean';normalized=dict(r,source=s)
            assert normalized==scoped['frozen_imports'][mod]
            if r['source']!=s:
                assert r['source'].startswith('.work/') and sha(ROOT/r['source'])==r['source_sha256'];normalizations+=1
            assert r['imports']==re.findall(r'^import (P_6_2\.\S+)',(ROOT/s).read_text(),re.M)
            for imported in r['imports']:assert imported in inputs
            if s in added:
                obj=ROOT/'.work/agent1/P_6_2/grouped_case_rows/olean'/(mod.replace('.', '/')+'.olean')
                assert obj.is_file() and not obj.is_symlink() and sha(obj)==r['olean_sha256']
            else:
                assert normalized==old_scoped['frozen_imports'][mod]
            if mod in loaded_union:assert loaded_union[mod]==normalized
            loaded_union[mod]=normalized
    manifest_path=ROOT/scoped['case_manifest'];assert sha(manifest_path)==scoped['case_manifest_sha256']=='5d0c4986e6b9de3f564899b5a2f0ab3b5619e825268e61cba6ca2acaf5be1532'
    cases={r['index']:r for r in json.loads(manifest_path.read_text())['cases']}
    expected_groups=[0,1,2,3,4,10,12]
    assert [g['group'] for g in scoped['accepted_groups']]==expected_groups
    selected=[i for g in expected_groups for i in range(64*g,64*(g+1))]
    assert len(selected)==scoped['accepted_case_count']==448
    assert sum(cases[i]['node_count'] for i in selected)==scoped['accepted_node_count']==298151
    assert sum(cases[i]['block_count'] for i in selected)==4950
    added_stats={};prefix='lean/P_6_2/output_graph_branch_cover_verification/'
    for g in [4,12]:
        s=prefix+f'GroupedCaseRows{g:03d}.lean';text=(ROOT/s).read_text()
        ids=[int(v) for v in re.findall(r'^namespace TanukiP62.OutputGraphBranchCover.GroupedCase(\d{4})$',text,re.M)]
        assert ids==list(range(64*g,64*(g+1)))
        stats=dict(cases=64,nodes=0,blocks=0,whole_case_reuses=0,fresh_blocks=0,retained_blocks=0)
        for i in ids:
            c=cases[i];stats['nodes']+=c['node_count'];stats['blocks']+=c['block_count']
            segment=re.search(rf'namespace TanukiP62.OutputGraphBranchCover.GroupedCase{i:04d}\n(.*?)end TanukiP62.OutputGraphBranchCover.GroupedCase{i:04d}',text,re.S).group(1)
            assert f'makeCaseLookup Case{i:04d}.nodeCount Case{i:04d}.getRow Case{i:04d}.getWeight' in segment
            assert f'accepted_case_no_embedding Case{i:04d}.nodeCount Case{i:04d}.getRow Case{i:04d}.getWeight' in segment
            assert 'Coeff →ₗ[F2] Packed' in segment and f'AcceptedCase{i:04d}.weight_binding q' in segment
            if f'AcceptedCase{i:04d}.rows_checked i hi' in segment:
                stats['whole_case_reuses']+=1
            else:
                blocks=re.findall(r'theorem block_(\d{5}) : blockCheck caseLookup (\d+) '
                    rf'Case{i:04d}\.rowBlock\d{{5}}=true := ([^\n]+)',segment)
                assert [(int(b),int(offset)) for b,offset,_ in blocks]==[(b,64*b) for b in range(c['block_count'])]
                for b,_,proof in blocks:
                    if proof=='by decide +kernel':stats['fresh_blocks']+=1
                    else:
                        assert proof==f'TanukiP62.OutputGraphBranchCover.AcceptedCase{i:04d}.block_{b}'
                        stats['retained_blocks']+=1
                assert 'all_rows_of_blocks' in segment and 'parent_binding i hi' in segment
            for field,value in [('nodeCount',c['node_count']),('rootIndex',c['root']),('caseKey',c['key'])]:
                assert re.search(rf'def {field} : Nat := {value}\b',(ROOT/(prefix+f'Case{i:04d}.lean')).read_text())
            r=resolve(ROOT/current[s]['audit'],s,(current[s]['source_sha256'],current[s]['olean_sha256']))
            for name in ['root_bound','root_depth','root_span','root_stabilizer','rows_checked','no_embedding','no_ordered_weight_graph']:
                assert f'GroupedCase{i:04d}.{name}' in r['stdout']
        added_stats[g]=stats
    assert added_stats[4]==dict(cases=64,nodes=60654,blocks=990,whole_case_reuses=43,fresh_blocks=658,retained_blocks=128)
    assert added_stats[12]==dict(cases=64,nodes=30888,blocks=535,whole_case_reuses=0,fresh_blocks=535,retained_blocks=0)
    paths=[Path(__file__),HELPER,HERE/'agent4_grouped_rows_000448_review.md',full_path,scoped_path,old_path,old_scoped_path,
        old_binding_path,weight_path,weight_binding_path,rep_path,rep_binding_path,manifest_path,*audits,*manifests,*(ROOT/s for s in sorted(current))]
    result=dict(status='INDEPENDENT_INCREMENTAL_448_CASE_ORIGINAL_GRAPH_CLOSURE_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in paths},
        complete_current_source_object_commitments=3199,unchanged_previously_authenticated_pairs=2643,
        added_previously_authenticated_weight_pairs=128,added_previously_authenticated_representative_pairs=2,
        independently_authenticated_additional_source_object_pairs=426,additional_regular_copy_objects_rehashed=556,
        scoped_successful_compiler_records=943,before_compilation_loaded_union_commitments=3192,
        newly_verified_group_input_manifests=memberships,new_group_loaded_source_object_union=loaded_union,
        new_historical_private_source_addresses_normalized=normalizations,
        accepted_original_case_indices=selected,accepted_original_nodes=298151,accepted_original_blocks=4950,
        added_group_proof_statistics=added_stats,original_predicates_and_weight_labels_preserved=True,
        all_project_local_imports_and_exact_producer_versions_authenticated=True,
        reported_axioms=sorted(axioms),repeated_bulk_rehash_of_all_prior_import_objects=False,
        new_compilations_performed_by_binding=False,complete_all2431_graph_exclusions_claimed=False,
        released_ordinary_rank_conclusion=False,
        scope='Bounded448-case original graph exclusion and incremental complete source/object closure authentication. Complete raw acceptance and remaining graph cases are separate.')
    output=HERE/'agent4_grouped_rows_000448_binding.json';encoded=json.dumps(result,indent=2)+'\n'
    if output.exists():assert output.read_text()==encoded,'Refusing to change a frozen binding.'
    else:output.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k not in ['artifact_sha256','accepted_original_case_indices',
        'new_group_loaded_source_object_union','newly_verified_group_input_manifests']},indent=2))


if __name__=='__main__':main()
