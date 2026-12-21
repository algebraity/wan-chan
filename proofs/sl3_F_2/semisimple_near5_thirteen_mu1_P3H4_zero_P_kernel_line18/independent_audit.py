"""Independent original full zero-P kernel-line review."""
from pathlib import Path
from itertools import combinations,permutations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DP='57102630c8d9dc3306cb66ba03e373b5df5953d0992effaef8a3dd20ede91c63';VP='c22ca2ced4f5c43922ba56edab653c2b2ff27b4172baf47707e6b0cdd791ea4f';HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 z={0}
 for v in vs:z|={v^w for w in tuple(z)}
 return z
def rank(vs):return(len(span(vs))).bit_length()-1
def det(rows,cs):return sum(all((rows[i]>>cs[p[i]])&1 for i in range(len(cs)))for p in permutations(range(len(cs))))&1
def main():
 st=time.monotonic();assert sha(H/'data.json')==DP and sha(H/'verify.py')==VP;d=read(H/'data.json')
 for p,h in d['immutable_dependencies'].items():assert sha(ROOT/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HP;s=importlib.util.spec_from_file_location('zero_P_line_independent_actual',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 ih=read(P/'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/data.json');frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames'];expected={(tuple(z['full_AH_plane_basis']),z['unique_full_G_kernel_v']):z for z in ih['all228_full_AH_plane_and_G_kernel_records']if z['outside_P_weight']==0};assert len(expected)==12
 W=span([1,4,64,128]);N=span(A.rows(64));seen=set();fc=0;pw=0;Ts=set()
 for r in d['all12_zero_P_physical_contexts']:
  key=(tuple(r['full_AH_plane_basis']),r['unique_G_kernel_v']);assert key in expected and key not in seen;seen.add(key);S=span(key[0]);v=key[1];Nv=span(A.rows(v));Wv=A.radical(v);T=W&Wv
  assert N&Nv==S and len(S)==4 and len(T)==4 and span(r['actual_T_basis'])==T;Ts.add(tuple(sorted(T)))
  assert all(A.rank(A.rows(t))==4 for t in T-{0}) and rank(N|Nv)==6
  rr=r['positive_N_plus_Nv_independent_rows6'];cc=r['positive6minor_columns'];assert span(rr)==span(N|Nv) and det(rr,cc)==1
  eids={z['original_frame_index']for z in expected[key]['all48_original_frame_cases']if z['excluded_reason']is None};assert eids=={z['original_frame_index']for z in r['all_original_zero_P_frame_cases']}
  for fr in r['all_original_zero_P_frame_cases']:
   f=frames[fr['original_frame_index']];B=f['outside_B_columns_two_missing_then_P3'];U=f['actual_dual_columns_U'];assert span(U[:2])==S and span(U)==N and [dot(v,b)for b in B]==[1,1,0,0,0]
   zs=[U[2],U[3],0];pairs=fr['all3_two_active_P_pair_witnesses'];assert {tuple(z['active_P_pair'])for z in pairs}==set(combinations(range(3),2))
   for z in pairs:
    i,j=z['active_P_pair'];diff=zs[i]^zs[j];w=z['physical_w_in_radical_v'];assert diff==z['full_difference_mod_S'] and diff in N-S and w in Wv and dot(diff,w)==1;pw+=1
   fc+=1
 assert seen==set(expected) and fc==192 and pw==576
 words=d['all8_original_C_P_v_evaluation_words'];assert {z['arbitrary_original_C_P_v_word']for z in words}==set(range(8))
 for z in words:
  n=z['arbitrary_original_C_P_v_word'].bit_count();assert n==z['active_P_count']
  why='FIRST_SPAN_AT_MOST3_BELOW_ACTUAL_RANK4'if n<=1 else'TWO_P_DIFFERENCE_OUTSIDE_NV'if n==2 else'PROVIDED_FIRST_SPAN5_CANNOT_CONTAIN_N_PLUS_NV6';assert z['exclusion_reason']==why
 domains=d['all6_physical_T_planes_complete_s_domains'];assert {tuple(sorted(span(r['actual_T_basis'])))for r in domains}==Ts
 for r in domains:
  T=span(r['actual_T_basis']);yes={s for s in range(256)if dot(s,64)and any(dot(s,t)for t in T)};no={s for s in range(256)if dot(s,64)and all(not dot(s,t)for t in T)}
  assert len(yes)==96 and len(no)==32 and yes=={z['full_original_s']for z in r['all96_full_original_s_choices_nonzero_on_T']} and no==set(r['all32_excluded_full_s_annihilating_T'])
  for z in r['all96_full_original_s_choices_nonzero_on_T']:assert {t for t in T if not dot(z['full_original_s'],t)}=={0,z['unique_IH_common_kernel_t']}
 assert d['remaining_original_frame_kernel_total']==864+192+1152==2208
 out=dict(status='INDEPENDENT_P3H4_ZERO_P_GAMMA_NONZERO_AND_UNIQUE_IH_LINE_PASS',subject_data_sha256=DP,subject_verifier_sha256=VP,audit_sha256=sha(H/'independent_audit.py'),
  actual_zero_P_contexts=12,original_frame_cases=192,positive_difference_witnesses=576,positive6minors=12,full_s_choices=576,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
