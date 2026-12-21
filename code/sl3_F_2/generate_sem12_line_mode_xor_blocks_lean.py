"""Bounded positive original-row XOR witnesses; no ordinary leaf rebuilds."""
import argparse,hashlib,json
from pathlib import Path
from prepare_sem12_full_line_mode_bridge import ROOT,NAME
PREP=Path('.work/agent3/sem12_raw_row_xor_controls_preparation/preparation.json')
PREP_SHA='a138044686e03a515e8abd20d5484b9ff99faf0ea7d1559fd2e1bdc845eb5bee'

def export_block(block):
    assert 0<=block<709 and hashlib.sha256((ROOT/PREP).read_bytes()).hexdigest()==PREP_SHA
    rows=json.loads((ROOT/PREP).read_text())['controls'][8*block:8*(block+1)]
    size=len(rows);assert size==min(8,5670-8*block)
    values=[v for m in rows for t in m for v in t];assert len(values)==96*size
    packed=sum(v<<(17*i)for i,v in enumerate(values));assert all(0<=v<2**17 for v in values)
    return f'''import sl3_F_2.{NAME}.LineModeXorControls

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

def xorMaskBlock{block:03d}Packed : ℕ := {hex(packed)}
def xorMaskBlock{block:03d} (i : Fin {size}) (t : Fin 12) (j : Fin 8) : ℕ :=
  (xorMaskBlock{block:03d}Packed >>> (17*(96*i.val+8*t.val+j.val)))%131072

theorem mode_positive_xor_controls_{block:03d} : ∀ i : Fin {size},
    ModePositiveXorControl ⟨{8*block}+i.val,by omega⟩ (xorMaskBlock{block:03d} i) := by decide +kernel

theorem mode_row_consequences_{block:03d} (i : Fin {size}) :
    ModeRowConsequences ⟨{8*block}+i.val,by omega⟩ :=
  mode_row_consequences_of_positive_xor _ _ (mode_positive_xor_controls_{block:03d} i)

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.mode_positive_xor_controls_{block:03d}
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.mode_row_consequences_{block:03d}
'''

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
    ap.add_argument('--block',type=int,required=True);a=ap.parse_args()
    a.output.mkdir(parents=True,exist_ok=True);s=export_block(a.block)
    p=a.output/f'LineModeXorBlock{a.block:03d}.lean'
    if p.exists():assert p.read_text()==s
    else:p.write_text(s)
    print(json.dumps(dict(source=str(p),sha256=hashlib.sha256(s.encode()).hexdigest())))
