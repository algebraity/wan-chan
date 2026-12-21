"""Independent actual geometry, complete R1 catalogue and full-lift exclusion.

No subject verifier, catalogue source/binary or actual primitive is imported.
The primary witness streams are authenticated as frozen payloads; the complete
independent proof constructs its own differently coordinated positive XORs.
"""
from pathlib import Path
import hashlib,importlib.util,json,subprocess,tempfile,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
FIXED={
 'verify.py':'77ef58a5ed430bf8d8128944540939ad18534dd7d241e433db54e58e5a51f123',
 'data.json':'66a99ea5d2023acf5a36c97484c2cd6a4d54eb40741a4514bbb2ff04c2794e8b',
 'README.md':'56973f362646a9d3751e79b445395c2b31fd134bb0f099be303488ac6c25621f',
 'independent_catalogue.cpp':'192af581f946c447958ad4048840d427ba86d1f83a98e235bfa6a5a4d976199c',
 'independent_geometry.py':'a91b62526cfebadeec74e1270d2c827f39862e49561805c2bbce1aa36928fcf5',
 'independent_full_lifts.py':'0b497513f864f70fb80bdfaac02467073944d82783a94eee995156ba1499a906'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 for f,h in FIXED.items():pin(str((H/f).relative_to(ROOT)),h)
 d=json.loads((H/'data.json').read_text())
 for p,h in d['immutable_dependencies'].items():pin(p,h)
 gp='proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';pin(gp,'e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601');G=load('seven_D2_independent_provenance',ROOT/gp)
 graphpins,graph=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for p,h in graphpins.items():pin(p,h)
 actual='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(actual,'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b')
 Q=load('seven_D2_independent_geometry',H/'independent_geometry.py');T,contexts=Q.contexts();M=Q.M;F=load('seven_D2_independent_full_lifts',H/'independent_full_lifts.py')
 assert len(contexts)==7 and d['all540096_combined_systems_have_directly_checked_positive_XOR_contradictions']
 text='7\n'+'\n'.join(' '.join(map(str,[c['id'],8]+c['J_slices']))for c in contexts)+'\n'
 with tempfile.TemporaryDirectory(prefix='sl3_agent4_seven_D2_')as td:
  binary=Path(td)/'catalogue';subprocess.run(['g++','-O3','-std=c++17',str(H/'independent_catalogue.cpp'),'-o',str(binary)],capture_output=True,text=True,check=True,timeout=60)
  run=subprocess.run([str(binary)],input=text,capture_output=True,text=True,check=True,timeout=180);catalog=json.loads(run.stdout)
 assert len(catalog)==7
 actualcells=0;spacecount=0;canonicalQchecks=0
 def evaluate(a,inputs):return sum(M.dot(a,u)<<i for i,u in enumerate(inputs))
 def space_signature(points,inputs,S):
  lifts={a:min(v for v in range(256)if not M.dot(v,64)and evaluate(v,inputs)==a)for a in range(32)}
  assert all(len({v for v in range(256)if not M.dot(v,64)and evaluate(v,inputs)==a})==4 for a in range(32))
  out=[]
  for p in points:
   a,b=F.factor(p);aa=lifts[a];bb=sum(w for i,w in enumerate([1,4,64,128])if b>>i&1);out.append(sum(bb<<(8*i)for i in range(8)if aa>>i&1))
  return tuple(sorted(out))
 for c,cat,primary in zip(contexts,catalog,d['all7_actual_contexts_and_complete_pair_space_covers']):
  assert c['S']==primary['full_S_basis']and c['id']==cat['id'];S=c['S'];ab=primary['physical_AnnS_mod_x_basis'];WB=primary['physical_middle_W_basis'];assert WB==[1,4,64,128]
  slices=[sum(((T[a][w]>>k)&1)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for k in range(8)];assert slices==primary['all8_actual_third_slice_matrices20'];actualcells+=160
  assert M.span(primary['actual_full_third_Q_basis'])==M.span(c['Q_basis']);canonicalQchecks+=1
  assert M.rank([64]+ab+primary['physical_first_complement'])==8
  complete=primary['complete_containing_space_catalogue'];ours={space_signature(pts,c['first_basis'],S)for pts in cat['P9_points']};theirs={space_signature(pts,ab,S)for pts in complete['all_extension_R1_points']};assert ours==theirs and len(ours)==len(cat['P9_points']);spacecount+=len(ours)
  assert cat['lines']==complete['dimension7']['candidates']and cat['planes']==complete['dimension8']['candidates']and cat['three_spaces']==complete['dimension9']['candidates']
  assert cat['max_generated_ranks_6_7_8']==[2,4,6]and all(complete['dimension'+str(k)]['generated_spaces']==0 for k in[6,7,8])
 assert spacecount==102
 own=F.compute(T,contexts,catalog);assert len(own['rows'])==49
 pcontrols={(tuple(d['all7_actual_contexts_and_complete_pair_space_covers'][r['S_index']]['full_S_basis']),r['beta']):r for r in d['all49_complete_original_product_controls']}
 for r in own['rows']:
  p=pcontrols[(tuple(r['S']),r['beta'])];census={k.replace('_inconsistent','_positive_XOR_contradictions'):v for k,v in r['census'].items()};assert census==p['census']and r['combined_system_rank_census']==p['combined_system_rank_census']
 systems=sum(v for k,v in own['census'].items()if k.endswith('_combined_26variable_systems'));assert systems==540096
 assert own['all40_full_B_N_bits_and20_first_S_bits_retained']and own['all64_shared_full_C_lifts_retained']
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_CANONICAL_SEVEN_D2_COMMON_H_ORIGINAL_FACTOR_EXCLUSION_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=FIXED['verify.py'],subject_data_sha256=FIXED['data.json'],subject_README_sha256=FIXED['README.md'],independent_catalogue_sha256=FIXED['independent_catalogue.cpp'],independent_geometry_sha256=FIXED['independent_geometry.py'],independent_full_lift_solver_sha256=FIXED['independent_full_lifts.py'],authenticated_unique_file_pins=len(pins),independently_reconstructed_actual_physical_coefficients=actualcells,complete_Q_and_annihilator_checks=canonicalQchecks,complete_physically_matched_rank9_pair_spaces=spacecount,all7_lower_dimension_generated_rank_maxima=[2,4,6],occupied_quotient_lines=sum(r['lines']for r in catalog),occupied_quotient_planes=sum(r['planes']for r in catalog),occupied_quotient_three_spaces=sum(r['three_spaces']for r in catalog),all49_full_original_profile_censuses_and_system_ranks_match=True,independent_complete_positive48bit_XOR_systems=systems,all10_original_middle_N_lifts_arbitrary_and_all20_first_S_values_retained=True,all64_coupled_full_third_lifts_retained=True,all14_projected_zero_middle_directions_and_original_repetitions_retained=True,different_sparse_actual_primitive_descending_bases_low_pivots_interleaved48rows_and_d_u_plus_x=True,subject_verifier_catalogue_or_actual_helper_not_imported=True,primary_positive_stream_digests_pinned_but_not_reproduced_as_independent_certificates=True,own_positive_XOR_streams=own['rows'],dependency_DAG=graph,mathematical_scope='Only canonical common-H P5/H3/G10 with S one of the seven D2 planes; other common-H planes remain separate.',formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
