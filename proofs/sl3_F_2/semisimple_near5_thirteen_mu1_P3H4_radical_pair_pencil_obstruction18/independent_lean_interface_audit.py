"""Read-only semantic/receipt audit of the scoped original-factor Lean bridges.
This authenticates the existing fresh builds; it does not recompile Lean or
prove automatic normal-form coverage of the conditional interfaces.
"""
from pathlib import Path
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
RECEIPTS={
 'physical_context_verification.json':('6602e120ceaea01aa31f545cadb032b6d0742b4f241fc13563cdd3206a179815','.work/agent3/p3h4_physical_contexts_fresh'),
 'original_slots_verification.json':('74811a801f5e7a0fb79ee558392eb2adb78921ba4b481f98acb8e2008f36eecb','.work/agent3/p3h4_original_slots_trial'),
 'structural_interface_verification.json':('8bcb3b259ad2e3bccbf9aba2eda8555f5ade3b2663151d577188874376f9a878','.work/agent3/p3h4_structural_interface_fresh')}
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def main():
 st=time.monotonic();standard={'propext','Classical.choice','Quot.sound'};baseline=standard|{f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1'for i in range(70)}
 allpins={};objects={};gatecount=0;modcount=0;receipts={}
 for name,(pin,buildrel)in RECEIPTS.items():
  path=L/name;assert sha(path)==pin;d=read(path);receipts[name]=pin;assert d['status'].endswith('PASS')and d['new_native_premises']==0 and d['physical_contexts']==144 and not d['production_changed']and not d['extension_field_formalization']and d['global_rank_claim']is None and not d['complete_actual_P3H4_obstruction_formalized']
  for key in('formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes','input_hashes','inherited_cached_dependency_olean_hashes'):
   for rel,h in d.get(key,{}).items():
    assert sha(ROOT/rel)==h,rel
    if rel in allpins:assert allpins[rel]==h
    allpins[rel]=h
  assert set(d['qualified_axioms'])==baseline
  parsed={};build=ROOT/buildrel
  for r in d['records']:
   source=ROOT/r['source'];module=source.stem;assert sha(source)==r['source_sha256'];obj=build/'lib/sl3_F_2'/H.name/(module+'.olean');log=build/(module+'.log');assert sha(obj)==r['rebuilt_olean_sha256']and sha(log)==r['compile_log_sha256'];objects[module]=r['rebuilt_olean_sha256'];modcount+=1
   text=log.read_text();assert 'sorryAx'not in text
   for theorem,axioms in re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]",text,re.S):
    vals=sorted(a.strip()for a in axioms.split(',')if a.strip());assert theorem not in parsed;parsed[theorem]=vals;assert set(vals)in(standard,baseline)
   src=source.read_text();assert not re.search(r'^\s*(?:axiom|sorry|admit)\b',src,re.M)and 'native_decide'not in src
  assert parsed==d['exact_public_axiom_gates'];gatecount+=len(parsed)
  for key in('inherited_eight_fresh_objects','inherited_ten_fresh_objects'):
   for module,h in d.get(key,{}).items():assert objects[module]==h
 # Independently join literal Lean contexts to the reviewed analytic source
 # and inherited pencil table, then evaluate the actual full coefficients.
 hp=ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('lean_interface_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 analytic=read(H/'data.json')['all144_rank4_nonzeroP_physical_pencil_records'];expected={(tuple(r['full_AH_plane_basis']),r['unique_G_kernel_v'],r['physical_outer_input_in_AnnS_with_Mx_v_value1'],tuple(r['actual_T_three_nonzero_points']))for r in analytic};assert len(expected)==144
 catalogue={tuple(r['points']):r for r in read(ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json')['pencils']}
 txt=(L/'Contexts.lean').read_text();literal=[tuple(map(int,z))for z in re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩⟩',txt)];assert len(literal)==144 and 'decide +kernel'in txt
 seen=set()
 for s0,s1,v,w,t0,t1,t2,rank,witness in literal:
  points=tuple(sorted((t0,t1,t2)));key=(s0,s1),v,w,points;assert key in expected and key not in seen;seen.add(key);assert t0^t1==t2 and rank==8 and catalogue[points]['rank']==rank and catalogue[points]['witness']==witness
  assert all(not A.image(t,z)for t in(t0,t1)for z in(64,v))and not A.dot(s0,w)and not A.dot(s1,w)and A.tau(w,64,v)==1
  q=A.image(w,v);assert not A.dot(q,v)and A.dot(q,64)
 assert seen==expected and modcount==13 and gatecount==32
 assert all(sha(L/name)==pin for name,(pin,_)in RECEIPTS.items())
 out=dict(status='INDEPENDENT_SCOPED_P3H4_LEAN_ORIGINAL_FACTOR_INTERFACE_REVIEW_PASS',audit_source_sha256=sha(H/'independent_lean_interface_audit.py'),frozen_fresh_receipt_sha256=receipts,authenticated_source_tool_input_and_cached_object_pins=len(allpins),authenticated_fresh_modules=modcount,exact_logged_public_axiom_gates=gatecount,exact_public_actual_pencil_axiom_count=73,new_native_premises=0,literal_actual_physical_contexts=144,
  original_full_selection_and_coefficient_semantics_reviewed=True,structural_H_relation_count_and_G_annihilator_span_semantics_reviewed=True,normal_form_to_context_hypotheses_coverage_still_unformalized=True,complete_analytic_master_not_formalized_by_this_bridge=True,fresh_Lean_build_repeated=False,production_changed=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_lean_interface_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
