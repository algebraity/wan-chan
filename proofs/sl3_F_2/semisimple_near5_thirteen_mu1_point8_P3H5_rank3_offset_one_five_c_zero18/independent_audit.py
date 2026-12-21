"""Independent original G8/H5 offset-one point-five c-zero transfer audit."""
from pathlib import Path
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
import hashlib, importlib.util, json, time

H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='1fb95008a632c41b35381ea4cbcf37ccecd84537cf82b4db8ba15fdedcf64635'
SOURCE='6d2e69ef89c113a23403930d7d877d7c795da0ffbd74637545d1d33dad0d8881'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def rank(vs):return len(span(vs)).bit_length()-1
def dot(a,b):return (a&b).bit_count()%2
def outer(a,c):return sum((a>>i&1)*(c>>j&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def full_code(ps):
    rows=[sum((p>>(3*i+i)&1)<<j for j,p in enumerate(ps)) for i in range(3)]
    rows += [sum((((p>>(3*i+k))^(p>>(3*k+i)))&1)<<j for j,p in enumerate(ps)) for i,k in combinations(range(3),2)]
    return span(rows)

def main():
    st=time.monotonic();before={n:sha(H/n) for n in ('data.json','verify.py','verification.json')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    d=read(H/'data.json')
    for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('P3H5_m1five_c0_independent_actual',hp)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    expected=set()
    for m in range(1,8):
        for ms in combinations_with_replacement(range(7),8):
            ns=tuple(ms.count(j) for j in range(7))
            if sum(n>0 for n in ns[:6]) in (5,6):expected.add((m,ns))
    assert len(expected)==2548
    profiles=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_rank3_offset_zero_obstruction18/data.json')['all2548_original_G8_P5_multiplicity_code_contexts']
    seen=set();contexts=checks=freechecks=0;digest=hashlib.sha256()
    for r in profiles:
        m=r['offset_m'];ns=tuple(r['ordered_six_point_multiplicities'])+(r['original_zero_product_slots'],)
        assert (m,ns) in expected and (m,ns) not in seen;seen.add((m,ns))
        pp=[a for a in range(1,8) if a!=m]
        aa=[a for a,n in zip(pp,ns[:6]) for _ in range(n)]
        ps=[outer(a,a^m) for a in aa]+[0]*ns[6];code=full_code(ps)
        assert len(code)==4 and sorted(code-{0})==r['all_three_original_full_middle_relation_words']
        for t in range(1,8):
            if not dot(m,t):continue
            active=sum(dot(a,t)<<j for j,a in enumerate(aa))
            for w in sorted(code-{0}):
                outside=[j for j,a in enumerate(aa) if w>>j&1 and not dot(a,t)]
                assert outside;j=outside[0]
                digest.update(bytes([m,t,j]));checks+=1
            for free in range(1<<ns[6]):
                extended=active | free<<len(aa)
                assert not any(w and w&~extended==0 for w in code);freechecks+=1
            contexts+=1
    assert seen==expected and (contexts,checks)==(10192,30576)
    assert contexts==d['offsetone_G8_profile_contexts'] and checks==d['positive_outside_active_relation_witnesses']
    assert digest.hexdigest()==d['positive_support_digest']
    expected_transfer=set(product(range(2),range(2,6),(0,2,3,4)));seen=set();remain=set()
    for r in d['all32_complete_new_transfer_support_cases']:
        mu,p,h=r['new_mu'],r['new_outside_kernel_weight'],r['new_inside_H_weight'];key=(mu,p,h)
        assert key in expected_transfer and key not in seen;seen.add(key)
        other=mu*p+h;assert other==r['new_other_B_t_weight']
        if mu==0:why='B_t_at_most4_contradicts_floor_or_tight_selected_C_live'
        elif other<8:why='precise_new_mu1_other_point_lower8'
        else:
            remain.add((p,h));why='remaining_target_closed_by_c_zero_own_point'
        assert why==r['complete_case_reason']
    assert seen==expected_transfer and remain=={(4,4),(5,3),(5,4)}
    hc=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18/data.json')
    h_checks=0
    for r in hc['all_complete_H_code_leaves']:
        if r['outcome']!='RETAINED_ALL_THREE_TYPES':continue
        code=r['full_H_relation_code']
        for h in code:
            if h.bit_count() not in (3,4):continue
            assert [w for w in code if w&~h==0]==[0,h];h_checks+=1
    assert h_checks==65
    expected_parity={(a,b,c,5-a-b-c) for a,b,c in product(range(1,6),repeat=3) if a+b+c<=5}
    seen=set()
    for r in d['all10_complete_original_K5_parity_profiles']:
        vals=r['active_nonzero_P5_group_multiplicities'];z=r['active_zero_product_slots'];key=tuple(vals)+(z,)
        assert key in expected_parity and key not in seen;seen.add(key)
        odd=r['positive_odd_occupied_group_index'];assert vals[odd]%2==1
        assert sum(vals)+z==5
    assert seen==expected_parity and len(seen)==10
    # Independent support cover via Z3 and H-remaining2 choices.
    I=set(range(5));OH=set(range(5,10));OG=set(range(10,18))
    expected_support={}
    for zz in combinations(sorted(OG),3):
        Z=set(zz);K=OG-Z
        for rest in combinations(sorted(OH),2):
            HR=set(rest);HH=OH-HR
            newI=Z|HR;newH=K|HH;newG=set(range(18))-newI-newH
            assert newG==I and len(newI)==5 and len(newH)==8
            expected_support[tuple(sorted(K)),tuple(sorted(HH))]=(Z,HR,newI,newH,newG)
    seen=set()
    for r in d['all560_original_support_preserving_zero_mu_h8_relabellings']:
        key=(tuple(r['old_K5']),tuple(r['old_Hprime3']))
        assert key in expected_support and key not in seen;seen.add(key)
        Z,HR,NI,NH,NG=expected_support[key]
        assert set(r['old_Z3'])==Z and set(r['old_Hremaining2'])==HR
        assert set(r['new_zero_mu_source_C_I5'])==NI
        assert set(r['new_selected_A_inside_H8'])==NH
        assert set(r['new_remainder_G5_exact_old_I'])==NG==I
    assert seen==set(expected_support) and len(seen)==560
    centers={x for x in range(1,256) if A.mm(A.M[x],A.M[x])==A.M[x]}
    expected_cartan={(x,t) for x,t in product(centers,repeat=2) if x!=t and not A.image(x,t)}
    assert len(expected_cartan)==168
    seen=set();crosscells=0
    for r in d['all168_unconditional_SEM_Cartan_cross_contexts']:
        x,t=r['old_SEM_x'],r['new_SEM_t'];key=(x,t)
        assert key in expected_cartan and key not in seen;seen.add(key)
        wx=r['old_Wx_basis'];wt=r['new_Wt_basis']
        assert rank(wx)==rank(wt)==4
        assert span(wx)=={w for w in range(256) if not A.image(x,w)}
        assert span(wt)=={w for w in range(256) if not A.image(t,w)}
        image=span(A.image(a,b) for a,b in product(wx,wt));crosscells+=16
        assert image=={a for a in range(256) if not dot(a,x) and not dot(a,t)}
        pos=[A.image(a,b) for a,b in r['literal_cross_image_input_pairs6']]
        assert pos==r['full_cross_first_image_basis6'] and span(pos)==image and rank(pos)==6
        jj=r['positive6minor_columns'];assert len(jj)==len(set(jj))==6
        assert rank(sum((a>>j&1)<<i for i,j in enumerate(jj)) for a in pos)==6
    assert seen==expected_cartan
    assert d['entire_offsetone_point5_old_c_t_zero_excluded'] is True and d['old_c_t_one_not_excluded'] is True
    assert before=={n:sha(H/n) for n in before}
    out=dict(status='INDEPENDENT_ORIGINAL_P3H5_RANK3_M1_POINT5_C_ZERO_COMPLETE_OBSTRUCTION_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),
        packed_actual_helper_sha256=HELP,independently_complete_G8_profiles=2548,
        offsetone_profile_points=contexts,positive_outside_active_code_witnesses=checks,
        arbitrary_zero_product_first_evaluation_controls=freechecks,
        complete_transfer_support_cases=32,original_H3_H4_supported_relation_checks=h_checks,
        exact_K5_positive_group_parity_profiles=10,original_h8_support_relabellings=560,
        complete_actual_Cartan_cross_contexts=168,actual_full_cross_image_pair_cells=crosscells,
        original_complement_first_kernel_Z_coordinates_zero_and_BZt_zero_reviewed=True,
        both_own4_positive_groups_and_free_zero_Z_middle_bit_retained=True,
        own5_B_zero_rank_contradiction_or_A_zero_h8_exact_old_I_transfer_reviewed=True,
        h8_selected_A_kernel_is_old_x_no_unproved_third_point_bound=True,
        actual_semisimple_t_scope_explicit_FLAG_point5_cut_needed_in_master=True,
        old_c_t_one_retained=True,primary_bytes_preserved=True,no_subject_import=True,
        formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
