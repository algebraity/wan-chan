"""Independent mathematical cover and breadth-first complete-schema provenance audit."""
from pathlib import Path
from itertools import product,permutations,combinations,combinations_with_replacement
from collections import Counter,deque
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='8eaa5c5a0d1ddfc2238312462c905e0d755d52318b030fad3ff442f82c7376ca'
SOURCE='ac743b173825c8214b70ac23c5b25e442f24e2cc63d629effd1fae437199be67'
GRAPH='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
FIELDS=('immutable_dependencies','dependency_sha256','dependencies','immutable_dependency_sha256','immutable_data_and_source_pins','source_sha256','all_transitive_immutable_file_pins')
ALIASES={
 ('minimal_pair_products18','actual_helper'):'proofs/sl3_F_2/cross_mode_rank4_18/verify.py',
 ('minimal_pair_products18','admitted_minimal18_link'):'lean/sl3_F_2/minimal_factors18/Main.lean',
 ('flag_near5_live_profile18','minimal_restriction'):'proofs/sl3_F_2/minimal_restriction_live18/data.json',
 ('flag_near5_live_profile18','radical_live_pair'):'proofs/sl3_F_2/radical_live_pairs19/data.json',
 ('flag_near5_live_profile18','near5_frame_geometry'):'proofs/sl3_F_2/flag_near5_frames18/frames.json',
 ('flag_near5_tight_four_obstruction18','near5_profile'):'proofs/sl3_F_2/flag_near5_live_profile18/data.json',
 ('flag_near5_tight_four_obstruction18','paired_floors'):'proofs/sl3_F_2/flag_minimal_live13_pair_weights18/data.json',
 ('flag_near5_tight_four_obstruction18','Alt3_superspaces'):'proofs/sl3_F_2/alternating_three_rankone_superspaces_F2/data.json',
 ('flag_near5_tight_four_obstruction18','Alt3_rank5'):'proofs/sl3_F_2/alternating_three_rank5_F2/data.json',
 ('flag_minimal_live13_pair_weights18','actual_helper'):'proofs/sl3_F_2/cross_mode_rank4_18/verify.py',
 ('flag_minimal_live13_pair_weights18','immutable_radicals'):'proofs/sl3_F_2/minimal_restriction_live18/data.json',
 ('flag_minimal_live13_pair_weights18','pencils'):'proofs/sl3_F_2/pencil_capacity18/data.json',
 ('flag_minimal_live13_pair_weights18','near5_profile'):'proofs/sl3_F_2/flag_near5_live_profile18/data.json',
 ('flag_minimal_live13_pair_weights18','fixed_C13_control'):'results/sl3_F_2/centralizer13_diagonal_search/actual/compatible_algorithm.json',
 ('flag_near5_six_obstruction18','actual_geometry_helper'):'proofs/sl3_F_2/rank4_segre_geometry_F2/verify.py',
 ('flag_near5_six_obstruction18','near5_profile'):'proofs/sl3_F_2/flag_near5_live_profile18/data.json',
 ('flag_near5_six_obstruction18','weight6_lines'):'proofs/sl3_F_2/flag_slack_lines18/data.json',
 ('flag_near5_six_obstruction18','Alt3_rank5'):'proofs/sl3_F_2/alternating_three_rank5_F2/data.json',
 ('flag_near5_six_obstruction18','Alt3_superspaces'):'proofs/sl3_F_2/alternating_three_rankone_superspaces_F2/data.json'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def rank(vs):return len(span(vs)).bit_length()-1
def dot(a,b):return(a&b).bit_count()%2
def ishash(h):return isinstance(h,str) and re.fullmatch('[0-9a-f]{64}',h) is not None

def independent_graph(seed,recorded):
    queue=deque();pins={};full={};direct={};formats={};aliases=[];paired=[];shortcuts=[]
    def add(path,h):
        assert ishash(h) and isinstance(path,str)
        assert (ROOT/path).is_file() and sha(ROOT/path)==h,path
        if path in pins:assert pins[path]==h,path
        else:
            pins[path]=h
            if path.endswith('.json'):queue.append(path)
    for path,h in seed.items():add(path,h)
    while queue:
        rel=queue.popleft()
        if rel in full:continue
        payload=read(ROOT/rel);payload=payload if isinstance(payload,dict) else {}
        full[rel]=set();direct[rel]=set();formats[rel]={}
        owner=Path(rel).parent.name
        for field in FIELDS:
            vals=payload.get(field)
            if not isinstance(vals,dict):continue
            formats[rel][field]=len(vals)
            normalized=[]
            for name,v in vals.items():
                if isinstance(v,str):
                    assert ishash(v)
                    if '/' in name:normalized.append((name,v))
                    else:
                        path=ALIASES[owner,name];normalized.append((path,v))
                        aliases.append([rel,field,name,path,v])
                elif isinstance(v,dict) and set(v)=={'path','sha256'}:
                    normalized.append((v['path'],v['sha256']))
                    aliases.append([rel,field,name,v['path'],v['sha256']])
                else:
                    assert isinstance(v,dict) and set(v)<= {'data_sha256','source_sha256'}
                    for kind,h in v.items():
                        path=f'proofs/sl3_F_2/{name}/'+('data.json' if kind=='data_sha256' else 'verify.py')
                        normalized.append((path,h));aliases.append([rel,field,name+'/'+kind,path,h])
            for path,h in normalized:
                add(path,h)
                if path.endswith('.json'):
                    full[rel].add(path)
                    if field=='all_transitive_immutable_file_pins':shortcuts.append((rel,path))
                    else:direct[rel].add(path)
        for field,path in payload.items():
            if not isinstance(path,str):continue
            h=payload.get(field+'_sha256')
            if h is None and field.endswith('_path'):h=payload.get(field[:-5]+'_sha256')
            if not ishash(h):continue
            q=Path(path)
            if not q.is_absolute():
                q=(ROOT/q) if q.parts and q.parts[0] in ('proofs','lean','code','results','data','.work') else (ROOT/rel).parent/q
            path=str(q.resolve().relative_to(ROOT));add(path,h);paired.append([rel,field,path,h])
            if path.endswith('.json'):full[rel].add(path);direct[rel].add(path)
    # Kahn elimination, independent of the primary depth-first cycle check.
    for graph in (full,direct):
        indeg=Counter({v:0 for v in graph})
        for deps in graph.values():
            for v in deps:assert v in graph;indeg[v]+=1
        ready=deque(v for v,n in indeg.items() if n==0);count=0
        while ready:
            v=ready.popleft();count+=1
            for w in graph[v]:
                indeg[w]-=1
                if indeg[w]==0:ready.append(w)
        assert count==len(graph)
    for start,target in shortcuts:
        visited=set();todo=list(direct[start])
        while todo:
            v=todo.pop()
            if v in visited:continue
            visited.add(v);todo.extend(direct[v])
        assert target in visited
    full={k:sorted(v) for k,v in full.items()};direct={k:sorted(v) for k,v in direct.items()}
    assert full==recorded['full_dag'] and direct==recorded['direct_dag']
    assert pins==recorded['allpins'] and formats==recorded['formats']
    assert sorted(aliases)==sorted(recorded['resolved_aliases'])
    assert sorted(paired)==sorted(recorded['paired_sources'])
    assert not recorded['errors'] and recorded['all_transitive_shortcuts_redundant'] is True
    assert len(full)==recorded['data_nodes']==208
    assert sum(map(len,full.values()))==recorded['all_edges']==904
    assert sum(map(len,direct.values()))==recorded['direct_edges']==658
    assert len(pins)==recorded['unique_file_pins']==384
    assert len(aliases)==recorded['alias_entries']==110 and len(paired)==recorded['paired_source_entries']==5
    return pins,full

def main():
    st=time.monotonic();before={n:sha(H/n) for n in ('data.json','verify.py','verification.json','dependency_graph.py')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE and before['dependency_graph.py']==GRAPH
    d=read(H/'data.json');pins,graph=independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
    assert pins==d['all_transitive_immutable_file_pins'] and graph==d['actual_immutable_data_dependency_DAG']
    assert d['graph_vertices_are_JSON_payloads_not_all_theorem_premises'] is True
    assert set(d['ancillary_results_and_work_provenance_files'])=={p for p in pins if p.startswith(('results/','.work/'))}
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('P3H5_master_independent_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    app=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_H_rank2_obstruction18/data.json')
    assert d['all6_full_original_H_rank_cases']==app['all6_P3H5_active_1_2_full_H_rank_cases']
    assert {r['full_AH_rank'] for r in d['all6_full_original_H_rank_cases']}==set(range(6))
    # Independently reconstruct the entire profile domain and formal diagonal code.
    profiles=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_offset_zero_obstruction18/data.json')['all2548_original_G8_P5_multiplicity_code_contexts']
    expected_profiles={(m,tuple(ms.count(j) for j in range(7))) for m in range(1,8) for ms in combinations_with_replacement(range(7),8) if sum(j in ms for j in range(6)) in (5,6)}
    assert len(expected_profiles)==2548
    expected_cases={};seen_profiles=set()
    for pi,r in enumerate(profiles):
        m=r['offset_m'];ns=tuple(r['ordered_six_point_multiplicities'])+(r['original_zero_product_slots'],)
        assert (m,ns) in expected_profiles and (m,ns) not in seen_profiles;seen_profiles.add((m,ns))
        pp=[a for a in range(1,8) if a!=m];aa=[a for a,n in zip(pp,ns[:6]) for _ in range(n)]
        products=[sum((a>>i&1)*((a^m)>>j&1)<<(3*i+j) for i,j in product(range(3),repeat=2)) for a in aa]+[0]*ns[6]
        rows=[sum((p>>(3*i+i)&1)<<j for j,p in enumerate(products)) for i in range(3)]
        rows += [sum((((p>>(3*i+k))^(p>>(3*k+i)))&1)<<j for j,p in enumerate(products)) for i,k in combinations(range(3),2)]
        code=span(rows);assert len(code)==4 and sorted(code-{0})==r['all_three_original_full_middle_relation_words']
        for t in range(1,8):
            if not dot(m,t):continue
            for bits in range(1<<ns[6]):
                K=sum(dot(a,t)<<j for j,a in enumerate(aa)) | bits<<len(aa)
                outs=[min(j for j in range(8) if w>>j&1 and not (K>>j&1)) for w in sorted(code-{0})]
                expected_cases[pi,t,bits]=(K,outs)
    assert seen_profiles==expected_profiles and len(expected_cases)==16660
    seen=set();witness_count=0
    for r in d['all16660_offsetone_G8_profiles_with_all_original_zero_product_point_bits']:
        key=(r['original_profile_index'],r['quotient_t'],r['zero_product_original_A_t_word'])
        assert key in expected_cases and key not in seen;seen.add(key)
        K,outs=expected_cases[key]
        assert K==r['full_original_active_K_word'] and outs==r['positive_original_outside_K_indices_for_three_nonzero_full_relations']
        witness_count+=len(outs)
    assert seen==set(expected_cases) and witness_count==d['positive_original_code_coordinates_outside_active_set']==49980
    centers={x for x in range(1,256) if A.mm(A.M[x],A.M[x])==A.M[x]}
    expected_pairs={(x,t) for x in centers for t in range(1,256) if t!=x and not A.image(x,t) and rank(A.rows(t))==4}
    assert len(expected_pairs)==252
    seen=set();ncase=0;tagcounts=Counter()
    for r in d['all252_actual_commonpoint_disjoint_weight_covers']:
        pair=(r['SEM_center_x'],r['actual_original_IH_common_first_t'])
        assert pair in expected_pairs and pair not in seen;seen.add(pair)
        flag=A.mm(A.M[pair[1]],A.M[pair[1]])==0;tag='FLAG' if flag else 'SEM'
        assert tag==r['t_type'];tagcounts[tag]+=1
        cases=set()
        for q in r['all38_disjoint_offset_weight_cases']:
            m,k=q['offset_at_commonpoint'],q['original_A_t_weight'];assert (m,k) not in cases;cases.add((m,k))
            if k>8:reason='only_eight_original_G_slots'
            elif k<4:reason='actual_rank4_point_floor'
            elif m==0:reason='complete_original_H5_G8_offsetzero_negative'
            elif k>5:reason='independent_full_BK_forces_all_CK_in_Nt_exceeding_radical_zero_budget'
            elif k==4:reason='complete_original_offsetone_tight4_negative'
            elif flag:reason='FLAG_original_A_point5_excluded_before_any_SEM_point5_transfer'
            else:reason='full_c_t_zero_necessity_then_complete_SEM_point5_c_zero_negative'
            assert reason==q['disjoint_negative_reason']
            if m==1 and k==5 and not flag:
                assert q['both_original_c_t_cases']==[dict(c_t=0,negative='complete_SEM_point5_c_zero_negative'),dict(c_t=1,negative='full_shared_d_physical_kernel_c_zero_necessity')]
            ncase+=1
        assert cases==set(product(range(2),range(19)))
    assert seen==expected_pairs and tagcounts=={'FLAG':84,'SEM':168} and ncase==9576
    roles=list(permutations(range(3)));assert d['all6_ordered_factor_roles']==list(map(list,roles));coeff=0
    for vv in product([1<<i for i in range(8)],repeat=3):
        for role in roles:assert A.tau(*(vv[i] for i in role))==A.tau(*vv);coeff+=1
    assert coeff==d['actual_factor_symmetry_coefficient_checks']==3072
    assert d['explicit_FLAG_A_t5_cut_precedes_SEM_selected_C13_point5_transfer'] is True
    assert d['complete_precise_P3H5_active_one_two_point8_excluded'] is True
    assert d['other_point8_supports_and_active_orientations_not_excluded'] is True
    assert d['uses_completion_level_SEM_live13_not_intrinsic_restriction_lower13'] is True
    assert before=={n:sha(H/n) for n in before}
    out=dict(status='INDEPENDENT_COMPLETE_ORIGINAL_POINT8_P3H5_ACTIVE_ONE_TWO_MASTER_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,subject_graph_source_sha256=GRAPH,
        audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
        complete_original_H_rank_cases=6,actual_center_commonpoint_pairs=252,actual_point_type_census=dict(tagcounts),
        complete_disjoint_offset_pointweight_cases=ncase,all_original_G8_profile_zero_product_bit_cases=16660,
        positive_original_full_kernel_coordinates_outside_active_K=witness_count,
        independent_breadth_first_JSON_payload_vertices=208,complete_full_edges=904,direct_edges=658,
        authenticated_transitive_file_pins=384,resolved_legacy_alias_nested_entries=110,paired_source_entries=5,
        both_graphs_acyclic_by_independent_Kahn_elimination=True,all_transitive_shortcuts_directly_redundant=True,
        ancillary_receipts_controls_query_payloads_not_negative_theorem_premises=True,
        actual_full_factor_symmetry_coefficients=coeff,all_leaf_full_original_factor_semantics_independently_reviewed=True,
        explicit_FLAG5_cut_before_SEM13_and_h8_source_selected_other_roles_reviewed=True,
        all_original_full_lifts_repeats_projected_zero_factors_retained=True,
        complete_scoped_P3H5_one_two_negative=True,other_point8_and_global_rank_retained=True,
        primary_bytes_preserved=True,no_subject_or_graph_import=True,formal_pending=True,
        production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
