"""Independent original-factor offset-one tight-four audit; no subject import."""
from pathlib import Path
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
import hashlib, importlib.util, json, time

H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='7febcaf5cb49a7c976436ab49b5fc853e77bbf6691c78660bb2c52ef8634b9f4'
SOURCE='cd38e72e8147f9b5149bc8a0f7dbec95ebeea86c4efd8f21ddc7ec5794bc8bb0'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def rank(vs):return len(span(vs)).bit_length()-1
def basis(vs):
    b=[];s={0}
    for v in sorted(set(vs)):
        if v not in s:b.append(v);s|={v^w for w in tuple(s)}
    return b
def dot(a,b):return (a&b).bit_count()%2
def lin(vs,w):
    v=0
    for i,a in enumerate(vs):
        if w>>i&1:v^=a
    return v
def outer(a,c,n):return sum(c<<(n*i) for i in range(a.bit_length()) if a>>i&1)

def main():
    st=time.monotonic();before={n:sha(H/n) for n in ('data.json','verify.py','verification.json')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    d=read(H/'data.json')
    for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
    assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('rank3_m1_tight4_independent_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    W={v for v in range(256) if not A.image(64,v)};N=span(A.rows(64));nb=basis(N);wb=basis(W)
    ts={t for t in W-{0,64} if rank(A.rows(t))==4};assert len(ts)==9
    spaces={tuple(sorted(lin(nb,a) for a in range(16) if not dot(a,f))) for f in range(1,16)}
    assert len(spaces)==15
    expected={(S,t) for S,t in product(spaces,ts)};seen=set();census=Counter();cells=0
    for r in d['all135_actual_cross_first3_third_atleast2_geometries']:
        S=tuple(sorted(span(r['full_S3_basis'])));t=r['common_point_t'];key=(S,t)
        assert key in expected and key not in seen;seen.add(key)
        ann={v for v in range(256) if all(not dot(v,s) for s in S)}
        wt={v for v in range(256) if not A.image(t,v)}
        ab=r['AnnS_basis5'];tb=r['Wt_basis4']
        assert rank(ab)==5 and span(ab)==ann and rank(tb)==4 and span(tb)==wt
        slices=[];first=[];third=[]
        for b in wb:
            rows=[sum(A.tau(a,b,c)<<j for j,c in enumerate(tb)) for a in ab]
            slices.append(sum(v<<(4*i) for i,v in enumerate(rows)));third+=rows
            first += [sum((rows[i]>>j&1)<<i for i in range(5)) for j in range(4)]
            cells+=20
        assert slices==r['literal_middle_slices_5_by4']
        assert rank(first)==3 and rank(third) in (2,3)
        assert span(r['actual_first_image_basis3'])==span(first)
        assert span(r['actual_third_image_basis'])==span(third)
        inter=N&span(A.rows(t));assert rank(inter)==2
        assert span(r['actual_Nx_intersect_Nt_basis2'])==inter
        assert rank(list(S)+A.rows(t))>=5
        census[str(rank(third))]+=1
    assert seen==expected and len(seen)==135 and cells==10800
    assert dict(census)==d['actual_third_image_rank_census']=={'2':63,'3':72}
    # Universal binary three-term rank-one circuit in larger abstract factors.
    rones={outer(a,c,3):(a,c) for a,c in product(range(1,8),repeat=2)}
    large_circuits=0
    for p,q in combinations(rones,2):
        if p^q not in rones:continue
        a,c=rones[p];b,e=rones[q];f,g=rones[p^q]
        assert (a==b==f) or (c==e==g);large_circuits+=1
    assert large_circuits==294
    small={outer(a,c,2):(a,c) for a,c in product(range(1,4),repeat=2)}
    expected_tri=[]
    for p,q in combinations(sorted(small),2):
        if p^q not in small:continue
        a,c=small[p];b,e=small[q];f,g=small[p^q]
        expected_tri.append(dict(products=[p,q,p^q],first_rank=rank([a,b,f]),
            third_rank=rank([c,e,g]),common_first=(a==b==f),common_third=(c==e==g)))
    assert expected_tri==d['complete_binary_rankone_three_circuit_calibration']
    # Alternative cover: weak multiplicities via multisets, K via all 4-subsets.
    profiles=0;configs=0;records=[];branches=Counter();zero_configs=0
    for m in range(1,8):
        pp=[a for a in range(1,8) if a!=m]
        for ms in combinations_with_replacement(range(7),8):
            ns=[ms.count(j) for j in range(7)];counts=ns[:6];z=ns[6]
            occ=tuple(i for i,n in enumerate(counts) if n)
            if len(occ) not in (5,6):continue
            profiles+=1;n=8-z;slots=[a for a,q in zip(pp,counts) for _ in range(q)]+[0]*z
            positive_counts=[counts[i] for i in occ]
            cuts=tuple(sum(positive_counts[:i]) for i in range(1,len(positive_counts)))
            order=(m,0 if len(occ)==5 else 1,occ if len(occ)==5 else (),n,cuts)
            for t in range(1,8):
                if not dot(m,t):continue
                inactive={a for a in pp if not dot(a,t)};assert len(inactive)==3
                fixedK={i for i in range(n) if dot(slots[i],t)}
                for kt in combinations(range(8),4):
                    K=set(kt)
                    if K&set(range(n))!=fixedK:continue
                    zw=sum((i in K)<<(i-n) for i in range(n,8));Z=sorted(set(range(8))-K)
                    for tri in combinations(Z,3):
                        if {slots[i] for i in tri}!=inactive:continue
                        configs+=1;other=next(i for i in Z if i not in tri)
                        kind='fourth_projected_zero_with_original_Bx_free' if not slots[other] else 'fourth_positive_inactive_group_repeat'
                        zero_configs+=int(not slots[other])
                        for bw in range(16):
                            active={i for j,i in enumerate(Z) if bw>>j&1}
                            if any(sum(i in active for i in range(n) if slots[i]==a)%2 for a in pp):continue
                            g=len(active)
                            assert g<=2
                            if not slots[other]:assert g<=1
                            if g==2:
                                assert other in active and slots[other] and len({slots[i] for i in active})==1
                            payload=bytes([m,t,zw,*counts,*tri,other,bw])
                            records.append((order,t,zw,tri,bw,payload));branches[kind]+=1
    assert profiles==2548 and configs==4676 and len(records)==9352
    digest=hashlib.sha256()
    for r in sorted(records,key=lambda r:r[:5]):digest.update(r[-1])
    assert digest.hexdigest()==d['group_word_cover_digest']
    assert profiles==d['complete_G8_multiplicity_profiles']
    assert configs==d['complete_three_inactive_group_configurations']
    assert len(records)==d['all_original_group_parity_word_cases']
    assert dict(branches)==d['original_fourth_zero_or_positive_repeat_branch_census']
    # Use actual retained H5 coefficient words, not only their weight set.
    hc=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18/data.json')
    codes=[r['full_H_relation_code'] for r in hc['all_complete_H_code_leaves'] if r['outcome']=='RETAINED_ALL_THREE_TYPES']
    final_cases=0
    for code in codes:
        for h in code:
            for g in (0,1,2):
                total=h.bit_count()+g;assert total<=6
                if total>=4:assert h
                if total==5:assert g>=1
                if total==6:
                    assert h.bit_count()==4 and g==2
                    assert [w for w in code if w&~h==0]==[0,h]
                final_cases+=1
    assert final_cases==300
    assert d['fourth_zero_product_original_Bx_kept_free_and_killed_separately'] is True
    assert d['entire_offset_one_weight4_excluded'] is True and d['offset_one_weight5_not_excluded'] is True
    assert before=={n:sha(H/n) for n in before}
    out=dict(status='INDEPENDENT_ORIGINAL_P3H5_HRANK3_OFFSET_ONE_TIGHT4_OBSTRUCTION_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),
        packed_actual_helper_sha256=HELP,complete_actual_canonical_S_t_geometries=135,
        actual_full_cross_coefficient_cells=cells,actual_third_image_rank_census=dict(census),
        larger_factor_rankone_three_circuit_controls=large_circuits,
        independently_multiset_enumerated_G8_profiles=profiles,independently_four_subset_enumerated_K_configs=configs,
        original_full_group_parity_words=len(records),fourth_zero_vs_positive_repeat_word_census=dict(branches),
        fourth_projected_zero_configurations=zero_configs,complete_retained_H5_word_final_cases=final_cases,
        original_nonzero_BZt_relation_weights1to4_and_common_third_circuit_reviewed=True,
        projected_zero_other_factor_free_and_complete_occupancy_argument_reviewed=True,
        old_point_full_rank5_first_third_Sylvester_contradiction_reviewed=True,
        original_full_lifts_repeats_zero_products_retained=True,only_corrected_packet_pinned=True,
        primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
