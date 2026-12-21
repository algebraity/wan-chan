"""Separate complete physical-domain and positive-certificate audit.

Uses a new explicit matrix trace, opposite pivot conventions, new physical
coordinates and a separate low-pivot ordinary-basis enumerator. The primary
verifier and its helpers are never imported or run.
"""
from pathlib import Path
from itertools import product
from collections import Counter,defaultdict
import hashlib,importlib.util,json,subprocess,tempfile,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='1fdd0fd4c17be3e6b366767203a01b00524a6556805687e7b8bb356c1c36b7c1'
DATA='04c17b82b1e217404cc0986a1964ea14f0c93629c6d2765ef06a88423e08f4ef'
SPEC='b37963524367f76ddffe4a06be05b492b8de03efb61f61a16155af52d3fe3b0b'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,p):
    s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def words(v):return ' '.join(str(v>>(64*i)&((1<<64)-1)) for i in range(4))
def main():
    started=time.monotonic();pins={}
    def pin(p,h):
        if p in pins:assert pins[p]==h,p
        else:assert sha(ROOT/p)==h,p;pins[p]=h
    for n,h in [('verify.py',SOURCE),('data.json',DATA),('README.md',SPEC)]:pin(str((H/n).relative_to(ROOT)),h)
    for n in ['independent_geometry.py','independent_basis_cover.cpp']:pin(str((H/n).relative_to(ROOT)),sha(H/n))
    G=load('new_explicit_matrix_H5_independent_geometry',H/'independent_geometry.py')
    T=G.actual();target=G.target(T);Nspace=G.span(G.N)
    d=json.loads((H/'data.json').read_text())
    assert d['source_sha256']==SOURCE and d['mathematical_specification_sha256']==SPEC
    assert d['complete_precise_mu1_P4_P5_H5_full_AH3_J7_exclusion']
    assert not d['lower_J_contexts_excluded'] and not d['whole_P4H5_or_P5H5_excluded']
    assert not d['narrow_point8_P4H4_negative_used'] and not d['live_point_paired_slack_transfer_or_selected_own_weight_filter_used']
    gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
    pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601')
    graph=load('separate_complete_schema_H5_graph',ROOT/gp)
    inherited,adj=graph.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
    for p,h in inherited.items():pin(p,h)
    rows=d['all11811_actual_S3_restrictions_and_complete_rank7_quotient_covers']
    byS={tuple(sorted(G.span(row['full_original_AH_S_basis']))):row for row in rows}
    assert len(rows)==len(byS)==11811
    primary_provided=d['all822_complete_original_provided_pair_domains']
    assert len(primary_provided)==822 and [p['provided_space_index'] for p in primary_provided]==list(range(822))
    allr1=sorted(G.pair(a,b) for a in range(1,16) for b in range(1,16));assert len(set(allr1))==225
    assert allr1==d['all225_nonzero_rankone_matrices']
    seen=set();spectrum=Counter();census=Counter();own_provided={};lower=[];physical_stream=hashlib.sha256()
    coefficients=0;positive_pairings=0;allpositive=0
    def positive(record,generators,space):
        nonlocal positive_pairings,allpositive
        f=record['positive_functional'];v=record['positive_target']
        assert G.remainder(v,G.basis(space))==0 and G.parity(f,v)==1
        assert all(not G.parity(f,z) for z in generators)
        assert record['rank']==G.rank(generators)
        positive_pairings+=len(generators)+1;allpositive+=1
    for S in G.planes3():
        key=tuple(sorted(G.span(S)));assert key not in seen and len(key)==8 and all(not G.parity(a,64) for a in key);seen.add(key)
        row=byS[key];ab=G.physical(G.ann(S),[64])[1:];assert len(ab)==4
        transform=G.coordinate_transform(row['physical_AnnS_mod_x_basis'],ab)
        cols=[sum(G.parity(T[a][w],1<<k)<<(4*i+j) for i,a in enumerate(ab) for j,w in enumerate(G.W)) for k in range(8)]
        assert cols==[transform(v) for v in row['all8_actual_full_third_slice_matrices']]
        coefficients+=4*4*8
        J=G.basis(cols);jr=len(J);assert jr==row['actual_third_image_rank']
        assert J==G.basis([transform(v) for v in row['actual_third_image_J_basis']])
        intersection=(len(set(key)&Nspace)).bit_length()-1
        assert intersection==row['N_intersection_dimension'];spectrum[(intersection,jr)]+=1
        groups=defaultdict(list)
        for p in allr1:groups[G.remainder(p,J)].append(p)
        inside=groups.pop(0,[])
        assert sorted(inside)==sorted(transform(v) for v in row['all_rankone_points_inside_J'])
        if jr!=7:
            lower.append((row['actual_S3_index'],jr,intersection));continue
        assert G.rank(inside)<7
        oldJ=row['actual_third_image_J_basis'];oldinside=row['all_rankone_points_inside_J']
        positive(row['positive_J_not_rankone_generated'],oldinside,oldJ)
        records=row['all_occupied_nonzero_rankone_quotient_line_records']
        assert len(records)==len(groups)
        covered=set();accepted=[]
        for rec in records:
            q=G.remainder(transform(rec['nonzero_quotient_direction']),J)
            assert q and q in groups and q not in covered;covered.add(q)
            assert sorted(groups[q])==sorted(transform(v) for v in rec['all_rankone_points_in_quotient_coset'])
            points=sorted(inside+groups[q]);r=G.rank(points);assert r==rec['rankone_span_dimension']
            oldpoints=oldinside+rec['all_rankone_points_in_quotient_coset']
            if r<8:
                positive(rec['positive_rankone_generation_failure'],oldpoints,oldJ+[rec['nonzero_quotient_direction']])
                census['positive_occupied_line_obstructions']+=1
            else:
                assert r==8
                index=rec['accepted_provided_space_index'];p=primary_provided[index]
                assert p['actual_S3_index']==row['actual_S3_index'] and p['full_original_AH_S_basis']==row['full_original_AH_S_basis']
                assert sorted(points)==sorted(transform(v) for v in p['complete_rankone_points'])
                assert index not in own_provided
                own_provided[index]=dict(S=S,ab=ab,points=points,transform=transform,source=row)
                accepted.append(index);census['accepted_rankone_generated_8spaces']+=1
                physical_stream.update(bytes(key));physical_stream.update(','.join(map(str,G.basis(points))).encode())
        assert set(accepted)==set(row['all_rankone_generated_8space_indices'])
        assert row['all511_nonzero_quotient_lines_covered'] and row['empty_line_outside_rankone_count']==0
        assert row['empty_quotient_line_count']==511-len(groups)
        census['rank7_S_contexts']+=1;census['all_nonzero_quotient_lines']+=511
        census['empty_quotient_lines']+=511-len(groups);census['rank7_S_with_candidates']+=bool(accepted)
    assert len(seen)==11811 and len(lower)==309 and len(own_provided)==822
    assert {str(k):v for k,v in spectrum.items()}==d['complete_S3_spectrum']
    assert dict(census)==d['complete_rank7_quotient_cover_census']
    assert sorted(lower)==sorted((r['actual_S3_index'],r['actual_third_image_rank'],r['N_intersection_dimension']) for r in d['all309_lower_J_rank_contexts_separate'])
    # Check the original source calibration with entirely reconstructed N frames.
    outside_checks=0;frames=0;Nnonzero=sorted(Nspace-{0});Wspace=G.span(G.W)
    assert all(T[64][z^w]==T[64][z] for z in Nspace for w in Wspace)
    def outer(a,b):return sum(b<<(8*i) for i in range(8) if a>>i&1)
    source_matrix=sum(T[64][1<<i]<<(8*i) for i in range(8))
    for b0 in Nnonzero:
      for b1 in Nnonzero:
       if G.rank([b0,b1])<2:continue
       for b2 in Nnonzero:
        if G.rank([b0,b1,b2])<3:continue
        for b3 in Nnonzero:
         bs=[b0,b1,b2,b3]
         if G.rank(bs)<4:continue
         zs=[next(z for z in Nspace if all(G.parity(b,z)==int(i==j) for j,b in enumerate(bs))) for i in range(4)]
         us=[T[64][z] for z in zs];assert G.span(us)==Nspace
         for size in [4,5]:
          bb=bs+[G.linear(bs,14 if size==4 else 15)]
          assert [v for v in range(1,32) if not G.linear(bb,v)]==[30 if size==4 else 31]
          for c in [0]+G.UNITS:
           cc=([us[0]]+[u^c for u in us[1:]]+[c]) if size==4 else [u^c for u in us]+[c]
           value=0
           for b,z in zip(bb,cc):value^=outer(b,z)
           assert value==source_matrix;outside_checks+=1
         frames+=1
    assert frames==20160 and outside_checks==362880
    frame_name='semisimple_near5_thirteen_mu1_point8_P4H4_two_two_obstruction18'
    frame=json.loads((H.parent/frame_name/'data.json').read_text())
    transport_cells=dual_checks=0
    for context in frame['all28_actual_simultaneous_normalizations']:
        images=context['full_original_input_images'];inverse=context['full_original_input_inverse_images'];dual=context['full_original_covector_forward_images']
        assert G.linear(images,context['actual_SEM_point'])==64
        assert all(G.linear(inverse,images[i])==1<<i for i in range(8))
        for a in range(256):
            for i in range(8):assert G.parity(G.linear(dual,a),images[i])==G.parity(a,1<<i);dual_checks+=1
        for i,j,k in product(range(8),repeat=3):assert G.parity(T[images[i]][images[j]],images[k])==G.parity(T[1<<i][1<<j],1<<k);transport_cells+=1
    del frame
    streams={r['provided_space_index']:r for r in d['all438_complete_original_eight_basis_streams']}
    uniforms={r['provided_space_index']:r for r in d['all384_uniform_all_basis_positive_full_N_functionals']}
    assert not set(streams)&set(uniforms) and set(streams)|set(uniforms)==set(range(822))
    uniform_pairs=0;uniform_columns=0;readout_comparisons=0;point_census=Counter();payload=[]
    target_checks=0
    for index in range(822):
        own=own_provided[index];p=primary_provided[index];S=own['S'];points=own['points']
        selected,codes,aa,cc,canonical=G.readout(T,S,own['ab'],points)
        _,solve,_=G.codec(selected)
        pd=p['original_eight_basis_domain'];oldbase=[own['transform'](v) for v in pd['one_rankone_basis']]
        base_codes=[solve(v) for v in oldbase]
        assert G.rank(base_codes)==8
        for ell in range(256):
            oldell=sum(G.parity(v,ell)<<j for j,v in enumerate(base_codes))
            assert cc[ell]==pd['all256_full_original_C_dual_readouts'][oldell];readout_comparisons+=1
        ap={own['transform'](v):a for v,a in zip(p['complete_rankone_points'],pd['one_zero_S_original_first_lift'])}
        for point,a,canon in zip(points,aa,canonical):
            assert G.remainder(ap[point],G.basis(S))==canon
            assert not G.parity(a,64)
        base,L=G.fixed(T,S);assert len(L)==p['N_intersection_dimension']
        assert len(base)==p['full_fixed_generator_count']
        point_census[len(points)]+=1
        all_duals=[];pairs=0
        for ell in range(1,256):
            zeros=[v for v in codes if not G.parity(v,ell)]
            if G.rank(zeros)==7:
                all_duals.append(ell);pairs+=sum(G.parity(v,ell) for v in codes)
        assert len(all_duals)==p['all_complete_dual_hyperplane_count'] and pairs==p['all_possible_original_A_C_basis_pairs']
        if index in uniforms:
            f=G.repack(uniforms[index]['positive_full_N_functional'])
            assert G.parity(f,target) and all(not G.parity(f,v) for v in base)
            universal=list(base)
            for ell in all_duals:
                for a,z in zip(aa,codes):
                    if G.parity(z,ell):
                        cols=G.ac(a,cc[ell]);assert all(not G.parity(f,v) for v in cols)
                        universal.extend(cols);uniform_pairs+=1;uniform_columns+=4
            assert G.rank(universal)==uniforms[index]['uniform_all_possible_basis_generator_span_rank']
            assert G.rank(universal+[target])==G.rank(universal)+1
        else:
            masks=[G.repack(sum(v<<(64*j) for j,v in enumerate(limbs))) for limbs in streams[index]['positive_full_N_cached_functionals_words64']]
            for f in masks:assert G.parity(f,target) and all(not G.parity(f,v) for v in base);target_checks+=1
            payload.append(f'{index} {len(points)} {len(base)} {len(masks)}');payload.append(words(target))
            payload.extend(words(v) for v in base);payload.extend(words(v) for v in masks)
            payload.extend(f'{z} {a} {canon} {G.linear(G.W,G.factor(point)[1])}' for point,z,a,canon in zip(points,codes,aa,canonical))
            payload.append(' '.join(map(str,cc)))
    assert dict(point_census)=={int(k):v for k,v in d['provided_rankone_point_census'].items()}
    with tempfile.TemporaryDirectory(prefix='sl3_H5_independent_cover_') as td:
        executable=Path(td)/'cover'
        subprocess.run(['g++','-O3','-std=c++17',str(H/'independent_basis_cover.cpp'),'-o',str(executable)],capture_output=True,text=True,check=True)
        run=subprocess.run([str(executable)],input='438\n'+'\n'.join(payload)+'\n',capture_output=True,text=True,check=True,timeout=1800)
    checked=[json.loads(line) for line in run.stdout.splitlines()];assert len(checked)==439
    for result in checked[:-1]:
        old=streams[result['provided_space_index']]
        for key in ['all_original_eight_subsets','dependent_subsets','positive_original_bases']:assert result[key]==old[key]
    totals=checked[-1]
    assert totals['positive_original_bases']==675186 and totals['published_cached_masks_checked']==1542
    for p,h in pins.items():assert sha(ROOT/p)==h,p
    result=dict(status='INDEPENDENT_COMPLETE_ORIGINAL_P4_P5_H5_FULL_AH3_J7_OBSTRUCTION_REVIEW_PASS',
        audit_source_sha256=sha(Path(__file__)),subject_source_sha256=SOURCE,subject_data_sha256=DATA,subject_specification_sha256=SPEC,
        independent_helper_hashes={n:sha(H/n) for n in ['independent_geometry.py','independent_basis_cover.cpp']},
        authenticated_unique_file_pins=len(pins),dependency_JSON_vertices=len(adj),dependency_edges=sum(map(len,adj.values())),
        actual_primitive_is_new_explicit_3_by_3_matrix_trace=True,no_primary_actual_geometry_verifier_or_cover_imported=True,
        all_actual_S3_domains=11811,actual_J7_domains=11502,lower_J_diagnostics=309,
        full_actual_restriction_coefficients_reconstructed=coefficients,complete_S3_spectrum={str(k):v for k,v in spectrum.items()},
        independent_complete_quotient_census=dict(census),all_published_proper_span_functionals_checked=allpositive,
        direct_proper_span_generator_target_pairings=positive_pairings,complete_provided_eight_spaces=822,
        independent_physical_provided_space_stream_sha256=physical_stream.hexdigest(),
        complete_original_source_frames=frames,complete_full_source_matrix_checks=outside_checks,
        same_actual_normalization_tensor_coefficients=transport_cells,all_full_covector_dual_checks=dual_checks,
        all256_full_original_C_readouts_checked_per_space=True,total_full_C_dual_readout_comparisons=readout_comparisons,
        all_original_A_mod_S_lifts_independently_matched=True,uniform_full_basis_cover_spaces=384,
        uniform_possible_original_A_C_pairs_checked=uniform_pairs,uniform_actual_middle_N_generator_pairings=uniform_columns,
        complete_independent_original_eight_basis_census=totals,all438_independent_physical_basis_streams=checked[:-1],
        original_first_S_shifts_and_all32_G_middle_N_lifts_retained=True,
        exact_extra_missing_P4_slot_V_N_S_intersect_N_generators_retained=True,
        no_live_point_paired_floor_or_reorientation_filter_used=True,
        particular_primary_point_order_and_rolling_assignment_digest_not_reproduced=True,
        all_basis_assignments_rebuilt_in_new_point_order_and_checked_directly=True,
        formal_pending=True,production_admitted=False,whole_P4H5_or_P5H5_excluded=False,lower_J_excluded=False,
        global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-started)
    (H/'independent_audit.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
if __name__=='__main__':main()
