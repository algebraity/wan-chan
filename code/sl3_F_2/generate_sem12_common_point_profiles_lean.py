"""Export all frozen common-point leaves via 175 distinct profile/point pairs."""
import argparse, hashlib, importlib.util, json, sys
from pathlib import Path
sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
NAME = 'semisimple_minimal12_point6_minor_obstruction18'
SOURCE = ROOT / 'proofs/sl3_F_2' / NAME / 'proof.py'
SOURCE_SHA = '5dee5b74e214d19b9373fd0bfc6328f33ea51ec550fd07e1b697109f3f6cd983'


def export():
    assert hashlib.sha256(SOURCE.read_bytes()).hexdigest() == SOURCE_SHA
    spec = importlib.util.spec_from_file_location('frozen_common_profiles', SOURCE)
    proof = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(proof)
    cases = []
    for p in sorted(SOURCE.parent.glob('certificates_shard*.json')):
        cases.extend(json.loads(p.read_text())['cases'])
    cases = sorted((c for c in cases if c['leaf'] == 'COMMON_POINT_XOR'), key=lambda c: c['case'])
    assert len(cases) == 896 and len({tuple(c['case']) for c in cases}) == 896
    for case in cases:
        proof.check_certificate(case)
    pairs = sorted({(c['case'][0], c['common']['point']) for c in cases})
    assert len(pairs) == 175 and len({rep for rep, point in pairs}) == 24
    entries = []
    for rep, point in pairs:
        profiles = proof.load()['representatives40'][rep]['first_W12']
        r = [q for q in profiles if not q & 4]
        parity = proof.xor(r)
        assert len(r) == 6 and parity
        witness = next(proof.bits(parity))
        coordinates = sum(((point >> p) & 1) << h for h, p in enumerate([0, 2, 6, 7]))
        assert proof.lin([1, 4, 64, 128], coordinates) == point
        assert sum(proof.dot(q, coordinates) for q in r) >= 2
        profiles_text = '!['+','.join(map(str, profiles))+']'
        entries.append('⟨⟨'+profiles_text+','+str(witness)+'⟩,'+str(coordinates)+'⟩')
    case_entries = []
    for c in cases:
        key = '('+','.join(map(str,c['case']))+')'
        index = pairs.index((c['case'][0],c['common']['point']))
        case_entries.append('⟨'+key+','+str(index)+'⟩')
    text = f'''import sl3_F_2.{NAME}.CommonPointProfiles

namespace Sl3Rank.Sl3.Sem12CommonPoint
open Matrix Finset Bits
set_option maxHeartbeats 90000000
set_option maxRecDepth 100000

def commonPointPairs175 : Fin 175 → CountedCommonPointProfileLeaf :=
  !['''+',\n    '.join(entries)+''']

theorem commonPointPairs175_good : ∀ i : Fin 175,(commonPointPairs175 i).good := by
  decide +kernel

structure CommonPointCaseRecord where
  key : ℕ × ℕ × ℕ
  pair : Fin 175

def commonPointCases896 : Fin 896 → CommonPointCaseRecord :=
  !['''+',\n    '.join(case_entries)+''']

def commonPointCaseLeaf (i : Fin 896) : CountedCommonPointProfileLeaf :=
  commonPointPairs175 (commonPointCases896 i).pair

theorem commonPointCaseLeaf_good (i : Fin 896) : (commonPointCaseLeaf i).good :=
  commonPointPairs175_good (commonPointCases896 i).pair

/-- Literal profile parities and middle-point counts are discharged for all
896 entries. Actual rank-four geometry and original support containments stay
explicit; normalization and transport to the entries are separate. -/
theorem all_common_point_case_original_impossible (i : Fin 896)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (W : Fin 4 → Fin 8 → F2)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ W h=bitF ((commonPointCaseLeaf i).profiles t) h.val)
    (y : Fin 8 → F2)
    (hy : y=∑ h : Fin 4,(vec 4 (commonPointCaseLeaf i).pointCoordinates h) • W h)
    (hyRank : (tau.contract1 y).rank=4)
    (hA : firstSupport D y⊆representedR e (commonPointCaseLeaf i).profiles)
    (hC : thirdSupport D y⊆representedR e (commonPointCaseLeaf i).profiles) : False :=
  (commonPointCaseLeaf i).original_impossible (commonPointCaseLeaf_good i) D hD e W hq y hy hyRank hA hC

end Sl3Rank.Sl3.Sem12CommonPoint
#print axioms Sl3Rank.Sl3.Sem12CommonPoint.commonPointPairs175_good
#print axioms Sl3Rank.Sl3.Sem12CommonPoint.commonPointCaseLeaf_good
#print axioms Sl3Rank.Sl3.Sem12CommonPoint.all_common_point_case_original_impossible
'''
    assert hashlib.sha256(SOURCE.read_bytes()).hexdigest() == SOURCE_SHA
    return {'CommonPointLeaves.lean': text}


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    for name, text in export().items():
        (args.output / name).write_text(text)
