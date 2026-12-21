"""Generate kernel-only finite geometry/bound checks in43 small Lean modules."""
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
out=ROOT/'lean/sl3_F_2/pencil_capacity18'
for i in range(43):
    s=f'''import sl3_F_2.pencil_capacity18.Geometry
namespace Sl3Rank.Sat.SharedCounters
set_option maxRecDepth 100000
set_option maxHeartbeats 20000000
theorem pencil_chunk_{i}_checked :
    pencils18Chunk{i:02}.all PencilRec.ready = true := by decide +kernel
end Sl3Rank.Sat.SharedCounters
#print axioms Sl3Rank.Sat.SharedCounters.pencil_chunk_{i}_checked
'''
    (out/f'Check{i:02}.lean').write_text(s)
print('43 finite check modules generated')
combined=''.join(f'import sl3_F_2.pencil_capacity18.Check{i:02}\n' for i in range(43))
combined+='namespace Sl3Rank.Sat.SharedCounters\nset_option maxRecDepth 100000\n'
combined+='theorem pencils18_ready : pencils18.all PencilRec.ready = true := by\n'
combined+='  simp only [pencils18,List.all_flatten,List.all_cons,List.all_nil,'
combined+=','.join(f'pencil_chunk_{i}_checked' for i in range(43))+',Bool.true_and]\n'
combined+='end Sl3Rank.Sat.SharedCounters\n#print axioms Sl3Rank.Sat.SharedCounters.pencils18_ready\n'
(out/'Checks.lean').write_text(combined)
