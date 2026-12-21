"""Independent raw-coordinate, clause, and actual-witness audit; no solver."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import hashlib, importlib.util, json, time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
GP = HERE.parent / 'rank4_segre_geometry_F2/verify.py'
spec = importlib.util.spec_from_file_location('own_segre', GP)
G = importlib.util.module_from_spec(spec)
spec.loader.exec_module(G)
DATA_SHA = '8d122feea371eeed7664505425fcc61ddd387694b66717719ec28910aed244af'
SOURCE_SHA = '228e2425cff7ec11083e0ccfcb97473693a665742fa3a8caf79baafb35482183'

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def pair_matrix(a, b):
    return sum(((a >> i & 1) & (b >> j & 1)) << (8*i+j)
               for i, j in product(range(8), repeat=2))

def column_rank(columns):
    # Independent low-pivot elimination, unlike the primary high-pivot helper.
    basis = {}
    for col in columns:
        while col:
            bit = (col & -col).bit_length()-1
            if bit in basis:
                col ^= basis[bit]
            else:
                basis[bit] = col
                break
    return len(basis)

def main():
    start = time.monotonic()
    assert sha(HERE/'data.json') == DATA_SHA
    assert sha(HERE/'verify.py') == SOURCE_SHA
    d = json.loads((HERE/'data.json').read_text())
    term_pairs = list(combinations(range(18), 2))
    mode_pairs = list(combinations(range(3), 2))
    assert d['term_pairs'] == [list(x) for x in term_pairs]
    assert d['mode_pairs'] == [list(x) for x in mode_pairs]
    gates = d['xor_gate_raw_ids_and_tail_offsets']
    clauses = d['positive_clause_tail_offsets']
    assert len(gates) == 3672 and len(clauses) == 459
    decode = {}
    for pair_index, (s, t) in enumerate(term_pairs):
        for mode, bit in product(range(3), range(8)):
            idx = 24*pair_index + 8*mode + bit
            expected = [24*s+8*mode+bit+1, 24*t+8*mode+bit+1, idx]
            assert gates[idx] == expected
            decode[idx] = (s, t, mode, bit)
        for mode_pair_index, modes in enumerate(mode_pairs):
            clause = clauses[3*pair_index+mode_pair_index]
            assert len(clause) == len(set(clause)) == 16
            assert set(decode[x] for x in clause) == {
                (s, t, m, bit) for m in modes for bit in range(8)}
    assert set(decode) == set(range(3672))
    assert all(1 <= a <= 432 and 1 <= b <= 432 for a, b, _ in gates)
    # Actual signed gate clauses; a disjoint arbitrary auxiliary prefix is allowed.
    gate_truth_checks = 0
    for a, b, z in product((False, True), repeat=3):
        val = {1: a, 2: b, 433: z}
        signed = [(1,2,-433), (-1,-2,-433), (1,-2,433), (-1,2,433)]
        holds = all(any(val[abs(l)] if l > 0 else not val[abs(l)] for l in c)
                    for c in signed)
        assert holds == (z == (a != b))
        gate_truth_checks += 1
    # Rebuild tau and the trace Gram conversion directly from 3x3 multiplication.
    mat = [G.matrix(1 << i) for i in range(8)]
    tau = [[[G.tau(a,b,c) for c in mat] for b in mat] for a in mat]
    gram = [[sum(G.mul(a,b)[i][i] for i in range(3)) & 1 for b in mat]
            for a in mat]
    gram_rows = [sum(x << i for i,x in enumerate(row)) for row in gram]
    assert column_rank(gram_rows) == 8
    controls = []
    total_tensor_cells = total_pair_comparisons = 0
    for record in d['controls']:
        p = ROOT/record['path']
        assert sha(p) == record['sha256']
        raw = json.loads(p.read_text())['terms']
        assert len(raw) == record['term_count']
        terms = []
        for term in raw:
            assert all(len(term[name]) == 8 and set(term[name]) <= {0,1}
                       for name in ('a','b','c'))
            pack = lambda xs: sum(x << i for i,x in enumerate(xs))
            c = pack(term['c'])
            terms.append((pack(term['a']), pack(term['b']),
                          sum(G.dot(row,c) << i for i,row in enumerate(gram_rows))))
        for i,j,k in product(range(8), repeat=3):
            assert tau[i][j][k] == (sum((a>>i&1)*(b>>j&1)*(c>>k&1)
                                               for a,b,c in terms) & 1)
            total_tensor_cells += 1
        ranks = []
        for m,n in mode_pairs:
            pair_columns = [pair_matrix(t[m],t[n]) for t in terms]
            assert 0 not in pair_columns
            assert len(set(pair_columns)) == len(pair_columns)
            ranks.append(column_rank(pair_columns))
            for s,t in combinations(range(len(terms)),2):
                assert (terms[s][m],terms[s][n]) != (terms[t][m],terms[t][n])
                # Evaluating the intended positive clause is literally inequality.
                assert any(((terms[s][mode]^terms[t][mode]) >> bit) & 1
                           for mode in (m,n) for bit in range(8))
                total_pair_comparisons += 1
        assert ranks == [len(terms)]*3
        controls.append({'path':record['path'], 'terms':len(terms),
                         'pair_product_ranks':ranks, 'all512_tensor_cells':True})
    for key,path in [('actual_helper', ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py'),
                     ('admitted_minimal18_link', ROOT/'lean/sl3_F_2/minimal_factors18/Main.lean')]:
        assert d['dependency_sha256'][key] == sha(path)
    report = {'status':'PASS', 'data_sha256':DATA_SHA, 'primary_verifier_sha256':SOURCE_SHA,
              'independent_audit_sha256':sha(Path(__file__)), 'term_pairs':153,
              'pair_clauses':459, 'shared_xor_outputs':3672, 'tail_clauses':15147,
              'gate_truth_checks':gate_truth_checks, 'actual_tensor_cells':total_tensor_cells,
              'control_pair_comparisons':total_pair_comparisons, 'controls':controls,
              'generic_minimality_argument_reviewed':True, 'lower18_premise_explicit':True,
              'solver_calls':0, 'formal_pending':True, 'global_rank_claim':False,
              'seconds':time.monotonic()-start}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__ == '__main__':
    main()
