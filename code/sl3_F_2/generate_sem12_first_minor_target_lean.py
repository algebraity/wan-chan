"""Export the frozen [6,0,5] original-slot constant-minor certificate."""
import argparse, hashlib, importlib.util, json, sys
from itertools import combinations
from pathlib import Path
sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
NAME = 'semisimple_minimal12_point6_minor_obstruction18'
SOURCE = ROOT / 'proofs/sl3_F_2' / NAME / 'proof.py'
SOURCE_SHA = '5dee5b74e214d19b9373fd0bfc6328f33ea51ec550fd07e1b697109f3f6cd983'


def export():
    assert hashlib.sha256(SOURCE.read_bytes()).hexdigest() == SOURCE_SHA
    spec = importlib.util.spec_from_file_location('frozen_sem12_minor', SOURCE)
    proof = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(proof)
    cases = []
    for p in sorted(SOURCE.parent.glob('certificates_shard*.json')):
        cases.extend(json.loads(p.read_text())['cases'])
    certificate = next(c for c in cases if c['case'] == [6, 0, 5])
    assert certificate['leaf'] == 'MINOR_CONSTANT_ONE' and not certificate['diagonal_all_six']
    assert certificate['rounds'] == [{'parameter_count': 152, 'constant_one_hint': [944]}]
    proof.check_certificate(certificate)
    profiles, bases, _, _ = proof.layout(6, 0, 5)
    equations = proof.coefficient_system(6, 0, 5, False)
    (values, free), bad = proof.affine(equations, 300)
    assert bad is None and len(free) == 152
    row_pairs = list(combinations(range(5), 2))
    minor_index = 944
    term = minor_index // 100
    i0, i1 = row_pairs[(minor_index % 100) // 10]
    k0, k1 = row_pairs[minor_index % 10]
    coordinates = [25*term+5*i+k for i, k in [(i0,k0),(i0,k1),(i1,k0),(i1,k1)]]
    forms = [values[j] for j in coordinates]
    assert coordinates == [231, 232, 236, 237] and forms == [0, 1, 1, 0]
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
    references = []
    for coordinate, constant in zip(coordinates, forms):
        residual, witness = (1 << coordinate) | (constant << 300), 0
        while residual:
            lead = residual.bit_length()-1
            old, old_witness = pivots[lead]
            residual ^= old
            witness ^= old_witness
        refs = list(proof.bits(witness))
        assert proof.xor(equations[j] for j in refs) == (1 << coordinate) | (constant << 300)
        references.append(refs)
    arr = lambda xs: '!['+','.join(map(str,xs))+']'
    fmt = lambda xs: '['+','.join(map(str,xs))+']'
    left = '!['+','.join(arr(u) for u,v in bases)+']'
    right = '!['+','.join(arr(v) for u,v in bases)+']'
    readouts = '!['+','.join('⟨'+str(1<<coordinate)+','+str(form)+','+fmt(refs)+'⟩'
                           for coordinate,form,refs in zip(coordinates,forms,references))+']'
    text = f'''import sl3_F_2.{NAME}.MinorTargets
import sl3_F_2.{NAME}.CanonicalTarget

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 80000000
set_option maxRecDepth 100000

def minorLeaf_6_0_5 : OriginalMinorTarget :=
  {{ profiles := {arr(profiles)}
    left := {left}
    right := {right}
    target := canonicalTargetCode
    step := {{
      free := 0
      freeAt := Fin.elim0
      count := 1
      readouts := ![{readouts}]
      targetRow := 0
      targetRhs := 1
      targetForm := 1 }}
    labels := ![⟨{term},{i0},{i1},{k0},{k1}⟩] }}

theorem minorLeaf_6_0_5_good : minorLeaf_6_0_5.good := by decide +kernel

theorem minorLeaf_6_0_5_ordinary_impossible (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 (minorLeaf_6_0_5.profiles t) h*(af t i*cf t k)=
      restrictionTarget canonicalW h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (minorLeaf_6_0_5.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (minorLeaf_6_0_5.right t j))) : False := by
  apply minorLeaf_6_0_5.ordinary_impossible minorLeaf_6_0_5_good af cf
  · intro h i k
    change _=literalTarget256 canonicalTargetCode h i k
    rw [← canonical_target_eq]
    exact hT h i k
  · exact hA
  · exact hC

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.minorLeaf_6_0_5_good
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.minorLeaf_6_0_5_ordinary_impossible
'''
    assert hashlib.sha256(SOURCE.read_bytes()).hexdigest() == SOURCE_SHA
    return {'MinorLeaf6_0_5.lean': text}


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    for name, text in export().items():
        (args.output / name).write_text(text)
