"""Bounded complete finite raw-row obligations for the 5670 side modes."""
import argparse,hashlib,json
from pathlib import Path
from prepare_sem12_full_line_mode_bridge import NAME

PRE='Sl3Rank.Sl3.Sem12SevenEightLineModes.'
def export_chunk(chunk):
    assert 0<=chunk<178
    size=min(32,5670-32*chunk)
    return f'''import sl3_F_2.{NAME}.LineModeData

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits
set_option maxHeartbeats 120000000
set_option maxRecDepth 200000

theorem mode_finite_checks_{chunk:03d} : ∀ j : Fin {size},
    ModeFiniteCheck ⟨{32*chunk}+j.val,by omega⟩ := by decide +kernel

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms {PRE}mode_finite_checks_{chunk:03d}
'''

def export_main():
    s=''.join(f'import sl3_F_2.{NAME}.LineModeFiniteCheck{i:03d}\n'for i in range(178))
    s+='''
namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits
set_option maxHeartbeats 120000000
set_option maxRecDepth 200000

theorem all5670_mode_finite_checks (n : Fin 5670) : ModeFiniteCheck n := by
  have hn : n.val/32≤177 := by omega
  have he : n=⟨32*(n.val/32)+n.val%32,by omega⟩ := by
    apply Fin.ext
    omega
  rw [he]
  interval_cases h : n.val/32
'''
    for i in range(178):
        size=min(32,5670-32*i)
        s+=f'  · exact mode_finite_checks_{i:03d} ⟨n.val%32,by omega⟩\n'
    s+='''
end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all5670_mode_finite_checks
'''
    return s

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
    ap.add_argument('--chunk',type=int);a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
    files=({f'LineModeFiniteCheck{a.chunk:03d}.lean':export_chunk(a.chunk)}if a.chunk is not None else
        {**{f'LineModeFiniteCheck{i:03d}.lean':export_chunk(i)for i in range(178)},'LineModeFiniteMain.lean':export_main()})
    for n,s in files.items():
        p=a.output/n
        if p.exists():assert p.read_text()==s
        else:p.write_text(s)
    print(json.dumps({n:hashlib.sha256(s.encode()).hexdigest()for n,s in files.items()}))
