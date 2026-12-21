"""Deterministically export 588 positive physical coefficient witnesses.

Every exported equality and coefficient is rechecked by the Lean kernel.
The generator's reviewed finite-domain coverage remains a separate bridge
from the original precise normal form.
"""
import argparse
import hashlib
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18'
DATA=ROOT/'proofs/sl3_F_2'/NAME/'data.json'
DATA_SHA='9c92be5a8792b737fd51bbee2b7b8bb5dde59322eca19be5aa5b917d51449a92'
NS='Sl3Rank.Sl3.OffsetZeroSixRankFive'


def exports():
    assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
    rows=json.loads(DATA.read_text())['all588_positive_actual_paired_slice_nonmembership_witnesses']
    assert len(rows)==588
    result={}
    for chunk in range(7):
        selected=rows[chunk*84:(chunk+1)*84]
        literal=[]
        for r in selected:
            basis=','.join(map(str,r['full_H_plus_Z_first_span_L_basis5']))
            literal.append('  ⟨'+','.join(str(r[k]) for k in ['old_SEM_x','original_IH_kernel_t',
                'paired_point_y','positive_literal_My_input_w','positive_physical_test_f_annihilating_L'])+
                ',!['+basis+']⟩')
        result[f'Witnesses{chunk}.lean']=f'''import sl3_F_2.{NAME}.Core

namespace {NS}.Chunk{chunk}
set_option maxHeartbeats 24000000
set_option maxRecDepth 100000

def contexts : Fin 84 → PhysicalWitness := ![
'''+',\n'.join(literal)+f''']

theorem contexts_ready : ∀ i : Fin 84,(contexts i).ready := by
  unfold PhysicalWitness.ready
  decide +kernel

end {NS}.Chunk{chunk}
#print axioms {NS}.Chunk{chunk}.contexts_ready
'''
    result['Main.lean']='\n'.join(f'import sl3_F_2.{NAME}.Witnesses{k}' for k in range(7))+f'''

namespace {NS}
open Matrix Finset Bits

def contexts : Fin 7 → Fin 84 → PhysicalWitness :=
  ![Chunk0.contexts,Chunk1.contexts,Chunk2.contexts,Chunk3.contexts,
    Chunk4.contexts,Chunk5.contexts,Chunk6.contexts]

theorem contexts_ready (i : Fin 7) (j : Fin 84) : (contexts i j).ready := by
  fin_cases i
'''+''.join(f'  · exact Chunk{k}.contexts_ready j\n' for k in range(7))+f'''
/-- A conditional contradiction on every full original slot for each of
the 588 actual physical positive coefficient records. -/
theorem all588_original_cover_impossible {{r : ℕ}}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (i : Fin 7) (j : Fin 84)
    (hcover : ∀ u,
      (∀ z : Fin 8 → F2,z∈radical tau (vec 8 (contexts i j).x) → D.b u ⬝ᵥ z=0) ∨
      D.b u ⬝ᵥ vec 8 (contexts i j).x=D.b u ⬝ᵥ vec 8 (contexts i j).t ∨
      D.a u∈(contexts i j).firstPlane) : False :=
  physical_witness_original_cover_impossible D hD (contexts i j) (contexts_ready i j) hcover

end {NS}
#print axioms {NS}.contexts_ready
#print axioms {NS}.all588_original_cover_impossible
'''
    return result


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args()
    args.output.mkdir(parents=True,exist_ok=True)
    for name,text in exports().items():
        (args.output/name).write_text(text)
    print(json.dumps(dict(exports=8,contexts=588,sha256={n:hashlib.sha256(t.encode()).hexdigest() for n,t in exports().items()})))


if __name__=='__main__':
    main()
