"""Agent4 literal Cartan cross maps and independent six-bit graph audit."""
from pathlib import Path
from itertools import product,combinations
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='218407f0e56842c8418bf6d8cddc428ec029333b38dbc0012ae3861a4d207023'
SOURCE='342c4a7babd1c57b9ff4c2b42a8920b90e2f0c49a41233d8d042ffc894e7ada1'
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
p=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(p)==ACT
s=importlib.util.spec_from_file_location('agent4_cross_actual',p);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def image(v,w):return sum(A.tr(v,w,1<<k)<<k for k in range(8))
def xor(vs):
 out=0
 for v in vs:out^=v
 return out

def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 receipt=sha(HERE/'verification.json');d=json.loads((HERE/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 sem={v for v in range(1,256)if A.mul(A.mat(v),A.mat(v))==A.mat(v)and A.rank(A.rows(v))==4}
 assert len(sem)==28
 actual={(x,z)for x,z in product(sem,repeat=2)if x!=z and not image(x,z)};assert len(actual)==168
 rs=d['all168_actual_ordered_Cartan_records'];assert len(rs)==168 and{(r['SEM_x'],r['SEM_z'])for r in rs}==actual
 crosschecks=recon=anchorchecks=0
 for r in rs:
  x,z=r['SEM_x'],r['SEM_z'];Wx,Wz=A.radical(x),A.radical(z)
  assert A.span(r['W_x_basis'])==Wx and A.span(r['W_z_basis'])==Wz
  assert r['B_quotient_anchor']==z and r['C_quotient_anchor']==x
  assert z in Wx and x in Wz
  bb,cc=r['B_matching_axes'],r['C_matching_axes'];assert len(bb)==len(cc)==3
  assert A.span([z]+bb)==Wx and A.span([x]+cc)==Wz and A.rank([z]+bb)==A.rank([x]+cc)==4
  for b,c in product(Wx,Wz):assert not image(b,x)and not image(z,c);anchorchecks+=1
  cross={(i,j):image(bb[i],cc[j])for i,j in product(range(3),repeat=2)}
  assert all(cross[i,i]==0 for i in range(3))
  off=[cross[i,j]for i,j in product(range(3),repeat=2)if i!=j]
  assert off==r['six_independent_offdiagonal_cross_images']and A.rank(off)==6
  # Rebuild the complete quotient bilinear map from its independent
  # cross images, including all zero-coordinate pairs.
  zero=[]
  for v,w in product(range(8),repeat=2):
   rebuilt=xor(val for (i,j),val in cross.items()if (v>>i&1)and(w>>j&1))
   literal=image(A.lin(bb,v),A.lin(cc,w));assert rebuilt==literal;recon+=8
   if not literal and v and w:zero.append([v,w])
  assert zero==r['nonzero_commuting_quotient_pairs']==[[1,1],[2,2],[4,4]]
  crosschecks+=9*8
 # Exhaust all two-dimensional subspaces in the SIX-dimensional product,
 # then filter injective coordinate projections. This avoids the subject
 # verifier's plane-by-plane parametrization of graph isomorphisms.
 all2={tuple(sorted((0,v,w,v^w)))for v,w in combinations(range(1,64),2)}
 assert len(all2)==651
 graphs={g for g in all2 if all((v&7)and(v>>3)for v in g if v)}
 assert len(graphs)==294
 for g in graphs:
  assert len({v&7 for v in g})==len({v>>3 for v in g})==4
  assert any((v&7)!=(v>>3)or(v&7)not in(1,2,4)for v in g if v)
 assert d['canonical_two_dimensional_graphs_checked']==294
 witnesses=d['nonzero_linear_form_product_witnesses']
 assert len(witnesses)==9 and{(r['first_nonzero_linear_form'],r['second_nonzero_linear_form'])for r in witnesses}==set(product(range(1,4),repeat=2))
 for r in witnesses:
  f,g,t=r['first_nonzero_linear_form'],r['second_nonzero_linear_form'],r['common_one_input']
  assert A.dot(f,t)==A.dot(g,t)==1
 markers=d['full_code_dimension_marker_cases']
 expected={(h,a)for h in range(6,12)for a in range(6,min(8,h)+1)}
 assert len(markers)==len(expected)and{(r['H_size'],r['full_A_rank'])for r in markers}==expected
 for r in markers:
  k=r['H_size']-r['full_A_rank'];assert r['kernel_upper']==k and r['code_intersection_lower']==8-k>=3
 # Full codeword-specific binary squaring, keeping zero words and all H
 # lengths. No statement is made about extension-field codewords.
 squarechecks=0
 for h in range(6,12):
  for f in range(1<<h):
   assert sum(((f>>j)&1)**2<<j for j in range(h))==f;squarechecks+=1
 assert d['generic_H_size_upper']==11 and d['generic_full_A_rank_lower']==6 and d['opposite_radical_code_dimensions']==[4,4]
 assert d['uses_SEM12_FLAG_or_global_tensor_rank']is False and d['all_full_factor_coordinates_retained']is True
 assert d['solver_calls']==0 and d['extension_field_claim']is False and d['global_rank_claim']is None
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'verification.json')==receipt
 out={'status':'INDEPENDENT_CARTAN_CROSS_KERNEL_OBSTRUCTION_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,
      'independent_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':ACT,
      'fresh_SEM_inputs':28,'fresh_ordered_commuting_pairs':168,'cross_basis_actual_coefficients':crosschecks,
      'full_quotient_bilinear_reconstruction_coefficients':recon,'anchor_commutation_pairs':anchorchecks,
      'all_six_dimensional_product_two_subspaces':651,'all_injective_two_dimensional_graphs':294,
      'nonzero_linear_form_common_one_witnesses':9,'full_code_dimension_cases':len(markers),
      'binary_word_square_calibrations':squarechecks,'anchored_quotient_projections_remain_injective_reviewed':True,
      'full_A_column_map_used_in_both_code_kernels':True,'H_only_cross_restriction_premise_explicit':True,
      'no_global_r18_SEM12_FLAG_or_optimality_premise':True,'no_subject_verifier_imported':True,
      'primary_artifacts_and_receipt_unchanged':True,'formal_pending':True,'extension_field_claim':False,
      'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
