"""Separate complete membership/operator kernels; every occurrence remains distinct."""
import base64

def reverse(v,n):return sum((v>>i&1)<<(n-1-i) for i in range(n))
def images(L,bs,D,c):
    cols=[L.outer(b,c>>(6*i)&63,6) for i,b in enumerate(bs)]
    return [L.xor(cols,d) for d in D]
def equations(L,bs,lb,D=None,ann=None):
    n=len(bs);j=n-4
    if D is None:D=L.kernel([sum((b>>k&1)<<i for i,b in enumerate(bs)) for k in range(4)],n)
    if ann is None:ann=L.kernel(lb,24)
    assert len(D)==L.rank(D)==j and len(ann)==L.rank(ann)==24-j
    assert all(not L.xor(bs,d) for d in D) and all(not L.dot(a,v) for a in ann for v in lb)
    rows=[sum(sum(L.dot(f,L.outer(b,1<<k,6))<<k for k in range(6))<<(6*i)
              for i,b in enumerate(bs) if d>>i&1) for d in D for f in ann]
    assert len(rows)==j*(24-j) and all(0<=v<1<<(6*n) for v in rows)
    return D,ann,rows
def failure(L,vals):
    p={}
    for i in range(len(vals)-1,-1,-1):
        value=vals[i];word=1<<i
        while value:
            k=value.bit_length()-1
            if k in p:value^=p[k][0];word^=p[k][1]
            else:p[k]=(value,word);break
        if not value:
            assert 0<word<1<<len(vals) and not L.xor(vals,word);return word
    assert len(p)==len(vals);return 0

def audit(G,L,Geo,domain,cert):
    pb=cert['original_B_occurrences'];n=len(pb);j=n-4;assert n in (10,11) and L.rank(pb)==4
    bs=list(reversed([L.reverse4(b) for b in pb]));lb=domain['lb'];actual=domain['actual']
    D,ann,E=equations(L,bs,lb);solutions=L.kernel(E,6*n)
    vals=[images(L,bs,D,c) for c in solutions];packed=[sum(v<<(24*i) for i,v in enumerate(row)) for row in vals]
    union=L.basis(v for row in vals for v in row)
    pd,pa,pE=equations(L,pb,domain['published']['L_basis'],cert['original_D_basis'],cert['actual_ann_L_basis'])
    assert cert['E_rows']==len(pE) and cert['original_C_variables']==6*n
    if len(union)<j:
        assert cert['route']=='POSITIVE_PROPER_IMAGE'
        ell=next(v for v in L.kernel(union,24) if any(L.dot(v,t) for t in lb));solve=L.solver(E);ownmasks=[]
        for d in D:
            target=sum(sum(L.dot(ell,L.outer(b,1<<k,6))<<k for k in range(6))<<(6*i)
                       for i,b in enumerate(bs) if d>>i&1)
            m=solve(target);assert 0<=m<1<<len(E) and L.xor(E,m)==target;ownmasks.append(m)
        e=cert['output_separator'];target=cert['actual_nonzero_L_generator']
        assert 0<=e<1<<24 and target in L.span(domain['published']['L_basis']) and L.dot(e,target)
        masks=cert['all_j_positive_membership_row_XOR_masks'];assert len(masks)==j
        for d,word in zip(pd,masks):
            mask=int(word,16);assert 0<=mask<1<<len(pE)
            expected=sum(sum(L.dot(e,L.outer(b,1<<k,6))<<k for k in range(6))<<(6*i)
                         for i,b in enumerate(pb) if d>>i&1)
            assert L.xor(pE,mask)==expected
        return {},dict(route='PROPER_IMAGE',j=j,own_separator=ell,own_masks=ownmasks)
    assert len(union)==j and cert['route']=='COMPLETE_OPERATOR_QUOTIENT'
    sourcekernel=cert['complete_E_kernel_basis'];assert len(sourcekernel)==len(solutions)==L.rank(sourcekernel)
    assert all(0<=c<1<<(6*n) and all(not L.dot(c,row) for row in pE) for c in sourcekernel)
    assert L.minor(pE,6*n,cert['positive_E_rank_minor'])==6*n-len(sourcekernel)
    assert L.minor(sourcekernel,6*n,cert['positive_kernel_independence_minor'])==len(sourcekernel)
    pops=cert['induced_operator_basis'];pc=cert['full_C_sources_of_operator_basis'];r=L.rank(packed)
    assert len(pops)==len(pc)==L.rank(pops)==r and L.minor(pops,24*j,cert['positive_operator_basis_minor'])==r
    assert all(sum(v<<(24*i) for i,v in enumerate(images(L,pb,pd,c)))==op for c,op in zip(pc,pops))
    assert all(0<=c<1<<(6*n) and all(not L.dot(c,row) for row in pE) for c in pc)
    sourcepacked=[sum(v<<(24*i) for i,v in enumerate(images(L,pb,pd,c))) for c in sourcekernel]
    assert len(cert['all_solution_operator_coordinates'])==len(sourcekernel)
    assert all(0<=w<1<<r and L.xor(pops,w)==v for w,v in zip(cert['all_solution_operator_coordinates'],sourcepacked))
    zero=cert['full_pointwise_zero_operator_kernel'];common=cert['all6_common_C_gauges']
    assert len(common)==L.rank(common)==6 and len(zero)==L.rank(zero)==len(sourcekernel)-r
    assert all(0<=c<1<<(6*n) and not any(images(L,pb,pd,c)) and all(not L.dot(c,row) for row in pE) for c in zero+common)
    assert L.rank(zero+common)==len(zero) and cert['noncommon_zero_operators_are_not_tensor_symmetries']
    # Convert entire own solution and zero-operator kernels to original physical C coordinates.
    ca=domain['ca']
    def convert_C(c):
        return sum(sum(L.dot(c>>(6*(n-1-i))&63,z)<<k for k,z in enumerate(ca))<<(6*i) for i in range(n))
    ps=L.pivots(sourcekernel);assert all(not L.reduce(convert_C(c),ps) for c in solutions)
    own_zero_words=L.kernel([sum((v>>k&1)<<i for i,v in enumerate(packed)) for k in range(24*j)],len(solutions))
    ownzero=[L.xor(solutions,w) for w in own_zero_words]
    assert len(ownzero)==L.rank(ownzero)==len(zero)
    zp=L.pivots(zero);assert all(not L.reduce(convert_C(c),zp) for c in ownzero)
    assert all(not any(images(L,bs,D,c)) for c in ownzero)
    if j==6:assert len(zero)==6
    # Own operator basis is independent of the primary basis and carries full C preimages.
    ops=L.basis(packed);assert len(ops)==r and 0<r<=11
    solvepacked=L.solver(packed);sources=[L.xor(solutions,solvepacked(v)) for v in ops]
    assert all(sum(v<<(24*i) for i,v in enumerate(images(L,bs,D,c)))==op for c,op in zip(sources,ops))
    Dsolve=L.solver(D);coordinates=[Dsolve(reverse(d,n)) for d in pd]
    def convert_op(op):
        values=[op>>(24*i)&((1<<24)-1) for i in range(j)]
        return sum(Geo.to_primary(L,L.xor(values,w),ca)<<(24*i) for i,w in enumerate(coordinates))
    canonical_ops=[convert_op(v) for v in ops];assert L.rank(canonical_ops)==r
    pp=L.pivots(pops);assert all(not L.reduce(v,pp) for v in canonical_ops)
    surj=cert['all_surjective_operators'];byword={s['operator_binary_word']:s for s in surj}
    assert len(byword)==len(surj)
    primary_canonical={};witnesses=base64.b64decode(cert['nonzero_kernel_word_by_operator_base64'],validate=True)
    assert len(witnesses)==cert['all_induced_operators']==1<<r and cert['zero_byte_means_explicit_surjection']
    for word,k in enumerate(witnesses):
        op=L.xor(pops,word);values=[op>>(24*i)&((1<<24)-1) for i in range(j)]
        if k:assert 0<k<1<<j and not L.xor(values,k)
        else:
            s=byword[word];assert values==s['original_relation_images'] and L.minor(values,24,s['positive_surjection_minor'])==j
            c=s['original_C_source'];assert 0<=c<1<<(6*n) and all(not L.dot(c,row) for row in pE)
            assert images(L,pb,pd,c)==values and op not in primary_canonical
            primary_canonical[op]=word
    assert {word for word,k in enumerate(witnesses) if not k}==set(byword)
    recovered={};own_surj=set();own_failures=0
    for word in range(1<<r):
        op=L.xor(ops,word);values=[op>>(24*i)&((1<<24)-1) for i in range(j)]
        if failure(L,values):own_failures+=1;continue
        canonical=L.xor(canonical_ops,word);assert canonical in primary_canonical and canonical not in own_surj
        own_surj.add(canonical)
        if j==7:
            solve=L.solver(values);firstrows=[L.xor(D,solve(v)) for v in actual]
            ah=[sum((row>>i&1)<<k for k,row in enumerate(firstrows)) for i in range(n)]
            assert L.rank(ah)==7 and all(a and not a&64 for a in ah)
            recovered[primary_canonical[canonical]]=list(reversed(ah))
    assert own_surj==set(primary_canonical) and own_failures+len(own_surj)==1<<r
    return recovered,dict(route='FULL_OPERATOR_QUOTIENT',j=j,own_solution_dimension=len(solutions),
                          own_zero_operator_dimension=len(ownzero),own_operator_dimension=r,operators=1<<r,
                          surjections=len(own_surj),own_zero_kernel_digest=L.digest(ownzero))
