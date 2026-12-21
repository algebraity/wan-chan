"""Export thin Boolean frame controls and64 cases; field soundness remains separate."""
import hashlib
import json
from pathlib import Path

ROOT = Path('/hdd/math/sl3_tensor_rank')
HERE = ROOT / 'lean/sl3_F_2/semisimple_minimal12_tight4_remainder_ranks18'
PREP = ROOT / '.work/agent3/sem12_tight4_positive_frame_catalogue_preparation/preparation.json'
PREP_SHA = 'd0e21796a1fd11b7a99535d7ae1c767baf191b435023c88d72bbe6e7df7663ef'


def array(rows):
    if rows and isinstance(rows[0], (list, tuple)):
        return '![' + ','.join(map(array, rows)) + ']'
    return '![' + ','.join(map(str, rows)) + ']'


def render_boolean_pilot(chosen, records):
    text = "import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.BooleanFrameControlCore\nimport Mathlib.Data.Fintype.Fin\nimport Mathlib.Tactic.FinCases\n\nnamespace Sl3Rank.BooleanFrameControls\nset_option maxHeartbeats 100000000\nset_option maxRecDepth 100000\n\ndef pilotCodes : Fin 64 → ℕ := " + array(chosen) + "\ndef pilotWitnesses : Fin 64 → Fin 3 → ℕ := " + array([records[i] for i in chosen]) + "\n\n"
    for i, code in enumerate(chosen):
        kernel, partner, witness = records[code]
        text += f"private theorem booleanFrameCase_{i:03d} : WitnessCheck {code} {kernel} {partner} {witness} := by\n  decide +kernel\n\n"
    text += "theorem boolean_pilot64_control_checks : ∀ i : Fin 64,\n    WitnessCheck (pilotCodes i) (pilotWitnesses i 0) (pilotWitnesses i 1) (pilotWitnesses i 2) := by\n  intro i\n  fin_cases i\n"
    text += ''.join(f"  · exact booleanFrameCase_{i:03d}\n" for i in range(64))
    text += "\nend Sl3Rank.BooleanFrameControls\n#print axioms Sl3Rank.BooleanFrameControls.boolean_pilot64_control_checks\n"
    return text

def export():
    assert hashlib.sha256(PREP.read_bytes()).hexdigest() == PREP_SHA
    assert hashlib.sha256((HERE / 'PositiveFrameCodeData.lean').read_bytes()).hexdigest() == \
        '9f1e4ab33dd798ca03541471da42bde12eff0147a51ab8a95f8ab4a8ac4cd1a5'
    assert hashlib.sha256((HERE / 'PositiveFrameCodePilot.lean').read_bytes()).hexdigest() == \
        '11aadd0eaa65d25aba97966bbc6e3676e900c42b0eaca60190efd13048e6d8e6'
    data = json.loads(PREP.read_text())
    core = HERE / 'BooleanFrameControlCore.lean'
    pilot = HERE / 'BooleanFrameControlPilot.lean'
    assert not core.exists() and not pilot.exists()
    reps = data['representative_full_pairs']
    core.write_text('''import Mathlib.Data.Fin.VecNotation

namespace Sl3Rank.BooleanFrameControls
set_option maxRecDepth 100000
set_option maxHeartbeats 20000000

def dot4 (a b : Fin 4 → Bool) : Bool :=
  ((a 0 && b 0) ^^ (a 1 && b 1)) ^^ ((a 2 && b 2) ^^ (a 3 && b 3))

def zPositions : Fin 4 → ℕ := ![1,3,4,5]
def sliceRows : Fin 4 → ℕ := ![4,8,1,2]
def stabilizerRows : Fin 12 → Fin 8 → ℕ := ''' + array(data['symmetry_images']) + '''
def representativeFirst : Fin 59 → Fin 4 → ℕ := ''' + array([r['B'] for r in reps]) + '''
def representativeThird : Fin 59 → Fin 4 → ℕ := ''' + array([r['C'] for r in reps]) + '''
def slotCodes : Fin 24 → Fin 4 → Fin 4 := ''' + array(data['shared_permutations']) + '''

def representativeIndex (w : ℕ) : Fin 59 := ⟨((w-1)/576)%59, Nat.mod_lt _ (by decide)⟩
def symmetryIndex (w : ℕ) : Fin 12 := ⟨((w-1)/48)%12, Nat.mod_lt _ (by decide)⟩
def swapFlag (w : ℕ) : Bool := decide (((w-1)/24)%2=1)
def permutationIndex (w : ℕ) : Fin 24 := ⟨(w-1)%24, Nat.mod_lt _ (by decide)⟩
def frameBit (code : ℕ) (t i : Fin 4) : Bool := code.testBit (i.val+4*t.val)

def PairCheck (code partner : ℕ) : Prop := ∀ i j : Fin 4,
  dot4 (fun t => frameBit code t i) (fun t => frameBit partner t j)=
    (sliceRows i).testBit j.val

def NormalizationCheck (code partner w : ℕ) : Prop := ∀ t : Fin 4, ∀ k : Fin 8,
  dot4 (fun i => (stabilizerRows (symmetryIndex w) k).testBit (zPositions i))
    (fun i => frameBit (if swapFlag w then partner else code)
      (slotCodes (permutationIndex w) t) i)=
      (representativeFirst (representativeIndex w) t).testBit k.val ∧
  dot4 (fun i => (stabilizerRows (symmetryIndex w) k).testBit (zPositions i))
    (fun i => frameBit (if swapFlag w then code else partner)
      (slotCodes (permutationIndex w) t) i)=
      (representativeThird (representativeIndex w) t).testBit k.val

def WitnessCheck (code kernel partner w : ℕ) : Prop :=
  if kernel=0 then
    0<w ∧ w≤33984 ∧ partner<65536 ∧ PairCheck code partner ∧ NormalizationCheck code partner w
  else
    0<kernel ∧ kernel<16 ∧ ∀ i : Fin 4,
      dot4 (fun t => frameBit code t i) (fun t => kernel.testBit t.val)=false

instance (code kernel partner w : ℕ) : Decidable (WitnessCheck code kernel partner w) := by
  unfold WitnessCheck PairCheck NormalizationCheck
  infer_instance

theorem literal_boolean_tables_bounded :
    (∀ s : Fin 12, ∀ k : Fin 8, stabilizerRows s k<256) ∧
    (∀ r : Fin 59, ∀ t : Fin 4,
      representativeFirst r t<256 ∧ representativeThird r t<256) := by
  decide +kernel

end Sl3Rank.BooleanFrameControls
#print axioms Sl3Rank.BooleanFrameControls.literal_boolean_tables_bounded
''')
    records = data['code_witness_records']
    chosen = []
    for rep in range(59):
        chosen.append(next(i for i, (k, c, w) in enumerate(records) if k == 0 and (w-1)//576 == rep))
    chosen += [0, 1]
    for predicate in [lambda k, c, w: k == 0 and ((w-1)//48)%12 != 0,
                      lambda k, c, w: k == 0 and ((w-1)//24)%2 == 1,
                      lambda k, c, w: k == 0 and (w-1)%24 != 0]:
        chosen.append(next(i for i, record in enumerate(records) if i not in chosen and predicate(*record)))
    assert len(set(chosen)) == len(chosen) == 64
    assert 'def pilotFrameCodes : Fin 64 → ℕ := ' + array(chosen) in \
        (HERE / 'PositiveFrameCodePilot.lean').read_text()
    pilot.write_text(render_boolean_pilot(chosen, records))
    return [core, pilot]


if __name__ == '__main__':
    print(json.dumps({str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest()
                      for p in export()}, indent=2))
