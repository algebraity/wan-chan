"""Independent positive FLAG relation-map audit, with no producer import.

Enumerates exact distinguished-point multiplicities rather than the producer's
three support loops. Full annihilators and coefficient kernels are obtained
by exhaustive vector evaluation and descending high-pivot bases. No original
C assignment, tensor model, child program or exploratory output is read.
"""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import ast, hashlib, json, time

H=Path(__file__).resolve().parent
ROOT=H.parents[2]
SUBJECT={
 'README.md':'f1e7a26e8254c2e7b9dad575207b62fcad56423e7e2082e7599272650259d16d',
 'CALIBRATION_PLAN.md':'1f004bca8e4c1691b5f44319fedee43dfd49620bc7d20e9de3e64d68ef5851cf',
 'SECOND_MATHEMATICAL_REVIEW.md':'0c86e413a20aba05416b30bb3c1ac8e442cb2f508d55a8f12b45d8ff14d82596',
 'INDEPENDENT_MATHEMATICAL_REVIEW.md':'469a50df05c76f0f2002c79ac5876fa3b0512bee0f96d429d3680c3b05814f7a',
 'SECOND_SOURCE_MATHEMATICAL_REVIEW.md':'ea0150406aeada1dc91ec3c6070de3f163a2135f2bbdcbf30a03c6f479a1fe80',
 'PRE_FREEZE_SOURCE_REVIEW.json':'546617f162c97ab21614a5ea87982de6f4f79e334f4c118733546cf0c465711b',
 'verify.py':'edcc8a3682ef513822893551e74bb04aa360f7de0804796cdbec029836bb3692',
 'data.json':'88eaa18f5fd33704ce39b86fe28cb81ed57e7020d4d99c93540ea46716b412d3',
 'verification.json':'7531d6ed2079826a343ed135af6c2fd4c8fe6ab03661670985161d6067722d89',
 'ORDINARY_REPLAY.md':'9df1b0ec23c064b9c03f27561eb1f005c41f20ffec5b0adf84438141e42791ad'}
ORDINARY='75dae8705d9b136d87a4869c5c35a04234f8269ea38c98e734d98a9e644a4dc8'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return (a&b).bit_count()%2
def xor(rows,w):
    out=0
    while w:
        bit=w&-w;out^=rows[bit.bit_length()-1];w^=bit
    return out
def echelon(rows):
    p={}
    for v in rows:
        while v:
            bit=v.bit_length()-1
            if bit in p:v^=p[bit]
            else:p[bit]=v;break
    return p
def rank(rows):return len(echelon(rows))
def basis(values):
    out=[]
    for v in sorted(set(values),reverse=True):
        if rank(out+[v])>len(out):out.append(v)
    return out
def span(rows):
    result={0}
    for v in rows:result|={w^v for w in tuple(result)}
    return result
def positive(rows,target):
    p={}
    for i,v in enumerate(rows):
        word=1<<i
        while v:
            bit=v.bit_length()-1
            if bit in p:v^=p[bit][0];word^=p[bit][1]
            else:p[bit]=(v,word);break
    answer=0;original=target
    while target:
        bit=target.bit_length()-1
        if bit not in p:return None
        v,w=p[bit];target^=v;answer^=w
    assert xor(rows,answer)==original
    return answer
def matrix(w):
    a,b,c,d,e=[w>>i&1 for i in range(5)]
    grid=[[b,c,0,0],[a,0,d,e],[0,d,c,0],[0,0,c,b]]
    return sum(grid[i][j]<<(4*i+j) for i,j in product(range(4),repeat=2))
def tensor(b,c):return sum(((b>>i&1)*(c>>j&1))<<(4*i+j) for i,j in product(range(4),repeat=2))
def coefficient(B,d,f):
    return sum(dot(f,tensor(b,1<<j))<<(4*i+j) for i,b in enumerate(B) if d>>i&1 for j in range(4))

def geometry(data):
    matrices=[matrix(w) for w in range(32)];L=span(matrices)
    assert len(L)==32 and rank(L)==5
    records=[];census=Counter();R=set();one=[]
    for w,M in enumerate(matrices):
        columns=[sum(((M>>(4*i+j))&1)<<i for i in range(4)) for j in range(4)]
        image=span(columns);dim=rank(columns);census[dim]+=1
        records.append(dict(parameters=w,packed_matrix=M,columns=columns,nonzero_column_span=sorted(image-{0}),rank=dim))
        if dim==2:R.add(tuple(sorted(image-{0})))
        if dim==1:
            b,=image-{0};c,=[v for v in range(1,16) if tensor(b,v)==M]
            one.append(dict(parameters=w,middle=b,third=c))
    assert records==data['all32_actual_scalar_matrices'] and one==data['all3_actual_rankone_matrices']
    assert census=={0:1,1:3,2:10,3:10,4:8}
    assert {r['middle'] for r in one}=={2} and {r['third'] for r in one}=={1,8,9}
    fibers={b:{c for c in range(16) if tensor(b,c) in L} for b in range(1,16)}
    assert fibers[2]=={0,1,8,9} and all(v=={0} for b,v in fibers.items() if b!=2)
    lines={tuple(sorted([u,v,u^v])) for u,v in combinations(range(1,16),2)}
    allowed=R|{line for line in lines if 2 in line}
    assert len(lines)==35 and len(R)==7 and len(allowed)==13
    assert data['all35_projective_middle_lines']==[list(v) for v in sorted(lines)]
    assert data['all7_actual_ranktwo_column_lines']==[list(v) for v in sorted(R)]
    assert data['all13_possible_nonzero_triple_lines']==[list(v) for v in sorted(allowed)]
    # Full finite dual enumeration, with a different descending basis and pivots.
    annspace={f for f in range(65536) if all(not dot(f,M) for M in matrices)}
    ann=basis(annspace);published=data['actual_L_annihilator_basis']
    assert len(ann)==len(published)==11 and len(annspace)==2048 and span(published)==annspace
    # Repeated-middle relation subspaces inject into these literal fibers.
    assert rank([tensor(2,1),tensor(2,8)])==2
    for b in range(1,16):assert rank(fibers[b])==(2 if b==2 else 0)
    return L,lines,R,allowed,annspace,ann

def supports(data,L,lines,R,allowed,annspace,ann):
    rejected={tuple(r['original_B']):r for r in data['all11204_positive_forbidden_support_witnesses']}
    admitted={tuple(r['original_B']):r for r in data['all236_positive_image_hyperplane_certificates']}
    assert len(rejected)==11204 and len(admitted)==236 and not set(rejected)&set(admitted)
    seen=set();counts=Counter();preferred=Counter();newcerts=[];basis_changes=0
    # The distinguished point has exact multiplicity 0,1,2,3. Every other
    # point occurs at most once. This splits the producer's distinct loop.
    for q_count in range(4):
        for others in combinations([v for v in range(1,16) if v!=2],9-q_count):
            B=tuple(sorted(list(others)+[2]*q_count));support=set(B);m=max(1,q_count)
            assert len(B)==9 and B not in seen;seen.add(B);counts[m,'tested']+=1
            present={tuple(sorted([u,v,u^v])) for u,v in combinations(support,2) if u^v in support}
            forbidden=present-(R if q_count==3 else allowed)
            if forbidden:
                r=rejected[B];line=tuple(r['contained_forbidden_line'])
                assert line in forbidden and r['multiplicity']==m and r['distinct_support']==sorted(support)
                relation=r['original_relation_word'];assert relation.bit_count()==3 and xor(B,relation)==0
                assert {B[i] for i in range(9) if relation>>i&1}==set(line)
                assert r['use_saturated_repeat_space_instead_of_zero_image']==(q_count==3 and 2 in line)
                if q_count==3:
                    qslots=[i for i,b in enumerate(B) if b==2]
                    E=span([(1<<qslots[0])^(1<<qslots[i]) for i in [1,2]])
                    assert len(E)==4 and relation not in E
                    # The literal entire rank-one image fiber has dimension
                    # two, so saturation, rather than an asserted zero image,
                    # excludes a forbidden triple even through point 2.
                    assert len({tensor(2,c) for c in [0,1,8,9]})==len(E)
                counts[m,'rejected']+=1;continue
            r=admitted[B];assert r['multiplicity']==m and r['distinct_support']==sorted(support) and rank(B)==4
            kernelspace={d for d in range(512) if xor(B,d)==0};D=basis(kernelspace);oldD=r['original_D5_basis']
            assert len(D)==len(oldD)==5 and len(kernelspace)==32 and span(oldD)==kernelspace
            E=[coefficient(B,d,f) for d in D for f in ann]
            oldE=[coefficient(B,d,f) for d in oldD for f in data['actual_L_annihilator_basis']]
            assert oldE==r['homogeneous_C_rows'] and len(E)==len(oldE)==55
            assert rank(E+oldE)==rank(E)==rank(oldE)
            # Explicit full basis-expression checks for every original domain
            # vector and annihilator generator, not merely matching ranks.
            dc={xor(D,w):w for w in range(32)};ac={xor(ann,w):w for w in range(2048)}
            for od in oldD:
                for of in data['actual_L_annihilator_basis']:
                    mask=sum(1<<(11*i+j) for i in range(5) for j in range(11) if dc[od]>>i&1 and ac[of]>>j&1)
                    assert xor(E,mask)==coefficient(B,od,of);basis_changes+=1
            successes={}
            for lam,f in [(2,1),(4,2),(8,64),(12,66)]:
                assert [dot(f,matrix(1<<j)) for j in range(5)]==[lam>>j&1 for j in range(5)]
                Z=[coefficient(B,d,f) for d in D];masks=[positive(E,z) for z in Z]
                if all(v is not None for v in masks):successes[lam]=(f,Z,masks)
            chosen=next(lam for lam in [2,4,8,12] if lam in successes)
            assert chosen==r['nonzero_L_parameter_functional'];f,Z,masks=successes[chosen]
            assert f==r['actual_matrix_functional'] and any(dot(f,M) for M in L)
            oldZ=[coefficient(B,d,f) for d in oldD];assert oldZ==r['image_functional_target_rows']
            for z,mask in zip(oldZ,r['positive55_row_XOR_masks']):
                assert 0<=mask<1<<55 and xor(oldE,mask)==z
                for c in range(36):assert xor(oldE,mask)>>c&1==z>>c&1
            # Use the reverse successful-functional priority for our own
            # explicit witnesses, as well as different coefficient bases.
            ownlam=next(lam for lam in [12,8,4,2] if lam in successes);ownf,ownZ,ownmasks=successes[ownlam]
            assert all(0<=mask<1<<55 and xor(E,mask)==z for z,mask in zip(ownZ,ownmasks))
            newcerts.append(dict(original_B=list(B),changed_D5_basis=D,nonzero_parameter_functional=ownlam,
                actual_matrix_functional=ownf,all5_image_rows=ownZ,all5_positive55_row_masks=ownmasks))
            counts[m,'admitted']+=1;preferred[m,chosen]+=1
    assert seen==set(rejected)|set(admitted) and len(seen)==11440
    assert [counts[m,'tested'] for m in [1,2,3]]==[5005,3432,3003]
    assert [counts[m,'admitted'] for m in [1,2,3]]==[17,155,64]
    assert [counts[m,'rejected'] for m in [1,2,3]]==[4988,3277,2939]
    assert {str(k):v for k,v in preferred.items()}==data['preferred_parameter_functional_census']
    assert basis_changes==236*55
    return dict(exact_distinguished_multiplicities=[0,1,2,3],support_counts={str(k):v for k,v in counts.items()},
        changed_annihilator_basis=ann,explicit_domain_annihilator_basis_conversions=basis_changes,
        primary_positive55_masks_checked=1180,primary_scalar_coefficient_checks=42480,
        separate_changed_basis_positive55_masks=1180,all236_changed_basis_certificates=newcerts)

def quotients(data):
    records=data['all5120_general_kernel_quotients'];assert len(records)==5120
    expected={(delta,k) for delta in range(1,1024) for k in range(10) if delta>>k&1};seen=set()
    words=0;dense=0;embedded=0
    for r in records:
        delta,k=r['original_kernel_word'],r['removed_original_slot'];assert (delta,k) in expected-seen;seen.add((delta,k))
        kept=[i for i in range(10) if i!=k];assert kept==r['retained_original_slots']
        def drop(v):return sum((v>>i&1)<<j for j,i in enumerate(kept))
        def insert(v):return sum((v>>j&1)<<i for j,i in enumerate(kept))
        # Construct the map by its ten original-coordinate input columns,
        # not the producer's nine output rows.
        cols=[drop((1<<i)^(delta if i==k else 0)) for i in range(10)]
        rows=[sum((c>>j&1)<<i for i,c in enumerate(cols)) for j in range(9)]
        assert rows==r['coefficient_map_rows'] and rank(cols)==r['exact_rank']==9
        images={};zeros=[]
        for w in range(1024):
            image=xor(cols,w);images[w]=image
            assert image==sum(dot(row,w)<<j for j,row in enumerate(rows))
            assert insert(image)==w^(delta if w>>k&1 else 0)
            if not image:zeros.append(w)
            words+=1
        assert set(images.values())==set(range(512)) and zeros==[0,delta] and r['full_kernel_basis']==[delta]
        assert r['original_tensor_relation_discrepancy_row']==1<<k
        # Dense bilinear B_i*C_j coefficient comparison includes off-diagonal
        # monomials as zero, strengthening the producer's diagonal embeddings.
        for i,j in product(range(10),repeat=2):
            original=(1<<i) if i==j else 0
            retained=rows[kept.index(i)] if i==j and i!=k else 0
            target=(1<<k) if i==j and delta>>i&1 else 0
            assert original^retained==target;dense+=1
        for i,cell in product(range(10),range(16)):
            retained=rows[kept.index(i)] if i!=k else 0
            assert ((1<<i)^retained)<<(10*cell)==((1<<k) if delta>>i&1 else 0)<<(10*cell);embedded+=1
    assert seen==expected and words==5242880 and dense==512000 and embedded==819200
    return dict(all_general_delta_slot_maps=5120,all_full_original_coefficient_words=words,
        independent_dense_bilinear_Bi_Cj_identities=dense,primary_BC_coordinate_embeddings=embedded,
        coefficient_maps_reconstructed_by_input_columns=True,unit_kernel_controls_retained=True,
        equal_C_or_even_kernel_assumed=False,full_tensor_term_deletion_claim=False)

def main():
    start=time.monotonic();dest=H/'independent_verification.json';assert not dest.exists()
    for f,h in SUBJECT.items():assert sha(H/f)==h,f
    op=ROOT/'results/sl3_F_2'/H.name/'ordinary_replay.json';assert sha(op)==ORDINARY
    data=read(H/'data.json');primary=read(H/'verification.json');ordinary=read(op)
    assert data==json.loads(json.dumps(data))
    assert data['source_sha256']==primary['source_sha256']==SUBJECT['verify.py']
    assert data['proof_sha256']==primary['proof_sha256']==SUBJECT['README.md'] and primary['data_sha256']==SUBJECT['data.json']
    assert ordinary['all_frozen_bytes_preserved'] and ordinary['full_receipts_equal_except_seconds'] and ordinary['complete_computed_payload_rebuilt_and_compared']
    assert {k:v for k,v in ordinary['full_ordinary_receipt'].items() if k!='seconds'}=={k:v for k,v in primary.items() if k!='seconds'}
    for f,h in ordinary['frozen_sha256'].items():assert SUBJECT[f]==h
    tree=ast.parse((H/'verify.py').read_text())
    pins=next(ast.literal_eval(n.value) for n in tree.body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='PINS' for t in n.targets))
    assert pins==data['immutable_local_dependencies'] and len(pins)==3
    assert all(SUBJECT[f]==h and sha(H/f)==h for f,h in pins.items())
    L,lines,R,allowed,annspace,ann=geometry(data)
    support_results=supports(data,L,lines,R,allowed,annspace,ann);quotient_results=quotients(data)
    counts=dict(scalar_matrices=32,rankone_matrices=3,ranktwo_column_lines=7,possible_nonzero_triple_lines=13,
        original_point_supports=11440,positive_forbidden_support_witnesses=11204,admitted_original_B_multisets=236,
        distinct_cases=17,exceptional_double_cases=155,exceptional_triple_cases=64,membership_rows_per_case=55,
        arbitrary_C_coordinates=36,positive55_row_XOR_masks=1180,scalar_image_coefficient_equalities=42480,
        general_kernel_quotients=5120,full_original_coefficient_words=5242880,full_original_BC_coordinate_discrepancy_identities=819200)
    assert counts==data['exact_counts']==primary['exact_counts']
    assert data['complete_pure_FLAG_nine_and_ten_relation_map_obstruction'] and data['zero_and_repeated_C_and_all_full_invisible_lifts_retained']
    for key in ['original_C_assignment_enumeration','even_kernel_or_equal_C_hypothesis','prior_negative_or_producer_or_solver_executed',
                'full_original_tensor_summand_deleted_or_merged','actual_physical_sl3_application_complete',
                'intrinsic_or_whole_J2_H10_global_extension_or_Lean_admission_claim']:assert data[key] is False
    for f,h in SUBJECT.items():assert sha(H/f)==h,f
    result=dict(status='SEPARATE_PURE_FLAG_NINE_TEN_RELATION_MAP_POSITIVE_AUDIT_PASS',audit_source_sha256=sha(Path(__file__)),
        subject_hashes=SUBJECT,ordinary_result_sha256=ORDINARY,custom_immutable_local_dependencies_authenticated=pins,
        exact_counts=counts,independent_support_and_positive_coefficients=support_results,
        independent_general_kernel_quotients=quotient_results,all_frozen_bytes_preserved=True,
        original_C_assignments_enumerated=0,producer_child_solver_or_exploration_imported_or_executed=False,
        physical_sl3_or_whole_J2_H10_or_Lean_admission_global_claim=False,seconds=time.monotonic()-start)
    assert result==json.loads(json.dumps(result));dest.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='independent_support_and_positive_coefficients'},indent=2))

if __name__=='__main__':main()
