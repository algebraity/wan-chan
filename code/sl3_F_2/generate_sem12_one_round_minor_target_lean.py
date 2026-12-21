"""Export original-variable one-round minor contradictions, compacting readouts.

The free coordinates remain literal coordinates of the original 300-vector.
Only coordinates actually used by the cited minor readouts are retained.
"""
import argparse, hashlib, importlib.util, json, sys
from itertools import combinations
from pathlib import Path
sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
BASE = 'semisimple_minimal12_point6_minor_obstruction18'
SOURCE = ROOT / 'proofs/sl3_F_2' / BASE / 'proof.py'
SOURCE_SHA = '5dee5b74e214d19b9373fd0bfc6328f33ea51ec550fd07e1b697109f3f6cd983'


def export(case=(6, 8, 9)):
    assert hashlib.sha256(SOURCE.read_bytes()).hexdigest() == SOURCE_SHA
    spec = importlib.util.spec_from_file_location('frozen_one_round_minors', SOURCE)
    proof = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(proof)
    cases = []
    for p in sorted(SOURCE.parent.glob('certificates_shard*.json')):
        cases.extend(json.loads(p.read_text())['cases'])
    certificate = next(c for c in cases if tuple(c['case']) == tuple(case))
    assert certificate['leaf'] == 'MINOR_CONSTANT_ONE' and not certificate['diagonal_all_six']
    assert len(certificate['rounds']) == 1
    proof.check_certificate(certificate)
    profiles, bases, _, _ = proof.layout(*case)
    equations = proof.coefficient_system(*case, False)
    (values, original_free), bad = proof.affine(equations, 300)
    assert bad is None and original_free == certificate['initial_free']
    hint = list(proof.bits(proof.decode_hint(certificate['rounds'][0]['constant_one_hint'])))
    pairs = list(combinations(range(5), 2))
    labels, coordinates = [], []
    for index in hint:
        term = index//100
        i0, i1 = pairs[(index%100)//10]
        k0, k1 = pairs[index%10]
        labels.append((term, i0, i1, k0, k1))
        coordinates.append([25*term+5*i+k for i,k in [(i0,k0),(i0,k1),(i1,k0),(i1,k1)]])
    used = sorted({v for cs in coordinates for j in cs for v in proof.bits(values[j] >> 1)})
    free_at = [original_free[v] for v in used]
    assert len(set(free_at)) == len(free_at) and all(0 <= v < 300 for v in free_at)
    compressed = {j: (values[j]&1) | sum(((values[j]>>(v+1))&1)<<(i+1)
                  for i,v in enumerate(used)) for cs in coordinates for j in cs}
    pivots = {}
    for index, row in enumerate(equations):
        witness = 1 << index
        while row:
            lead = row.bit_length()-1
            if lead in pivots:
                old, old_witness = pivots[lead]
                row ^= old
                witness ^= old_witness
            else:
                pivots[lead] = row, witness
                break
    refs = {}
    for coordinate, form in compressed.items():
        scatter = sum(1 << free_at[j] for j in proof.bits(form >> 1))
        required = (1 << coordinate) ^ scatter ^ ((form&1) << 300)
        residual, witness = required, 0
        while residual:
            old, old_witness = pivots[residual.bit_length()-1]
            residual ^= old
            witness ^= old_witness
        refs[coordinate] = list(proof.bits(witness))
        assert proof.xor(equations[j] for j in refs[coordinate]) == required
    mixed = {(i,j):len(used)+1+t for t,(i,j) in enumerate(combinations(range(1,len(used)+1),2))}
    assert proof.xor(proof.product_poly(compressed[cs[0]],compressed[cs[3]],mixed) ^
                     proof.product_poly(compressed[cs[1]],compressed[cs[2]],mixed)
                     for cs in coordinates) == 1
    fmt = lambda xs: '['+','.join(map(str,xs))+']'
    arr = lambda xs: '!['+','.join(map(str,xs))+']'
    free_text = arr(free_at) if free_at else 'Fin.elim0'
    readouts = '!['+','.join('!['+','.join('⟨'+str(1<<j)+','+str(compressed[j])+','+
                         fmt(refs[j])+'⟩' for j in cs)+']' for cs in coordinates)+']'
    labels_text = '!['+','.join('⟨'+','.join(map(str,label))+'⟩' for label in labels)+']'
    label = '_'.join(map(str,case))
    leaf = 'oneRoundMinor_'+label
    left = '!['+','.join(arr(u) for u,v in bases)+']'
    right = '!['+','.join(arr(v) for u,v in bases)+']'
    text = f'''import sl3_F_2.{BASE}.MinorTargets
import sl3_F_2.{BASE}.CanonicalTarget

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 180000000
set_option maxRecDepth 200000

def {leaf} : OriginalMinorTarget :=
  {{ profiles := {arr(profiles)}
    left := {left}
    right := {right}
    target := canonicalTargetCode
    step := {{
      free := {len(free_at)}
      freeAt := {free_text}
      count := {len(hint)}
      readouts := {readouts}
      targetRow := 0
      targetRhs := 1
      targetForm := 1 }}
    labels := {labels_text} }}

theorem {leaf}_good : {leaf}.good := by decide +kernel

theorem {leaf}_ordinary_impossible (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 ({leaf}.profiles t) h*(af t i*cf t k)=
      restrictionTarget canonicalW h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 ({leaf}.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 ({leaf}.right t j))) : False := by
  apply {leaf}.ordinary_impossible {leaf}_good af cf
  · intro h i k
    change _=literalTarget256 canonicalTargetCode h i k
    rw [← canonical_target_eq]
    exact hT h i k
  · exact hA
  · exact hC

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.{leaf}_good
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.{leaf}_ordinary_impossible
'''
    assert hashlib.sha256(SOURCE.read_bytes()).hexdigest() == SOURCE_SHA
    return {'OneRoundMinor'+label+'.lean': text}


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    ap.add_argument('--case', default='6,8,9')
    args = ap.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    for name, text in export(tuple(map(int,args.case.split(',')))).items():
        (args.output/name).write_text(text)
