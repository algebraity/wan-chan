"""Export the 144 reviewed physical radical-pair pencil records to Lean.

The export is deterministic. All geometric and coefficient facts are proved
again by the Lean kernel, rather than assumed from this generator.
"""
import argparse
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
NAME = "semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18"
DATA = ROOT/"proofs/sl3_F_2"/NAME/"data.json"
DATA_SHA = "d65b7960c74ea7b005379abb009d040ba6fd6b040723e1dd6378844241c6c228"
PENCILS = ROOT/"proofs/sl3_F_2/pencil_capacity18/data.json"
PENCILS_SHA = "478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def export():
    assert sha(DATA) == DATA_SHA and sha(PENCILS) == PENCILS_SHA
    rows = json.loads(DATA.read_text())["all144_rank4_nonzeroP_physical_pencil_records"]
    catalogue = {tuple(r["points"]): r for r in json.loads(PENCILS.read_text())["pencils"]}
    assert len(rows) == 144
    literals = []
    for r in rows:
        a, b = r["actual_T_basis"]
        p = catalogue[tuple(sorted([a, b, a ^ b]))]
        assert p["rank"] == r["certified_pencil_rank_lower"] == 8
        s0, s1 = r["full_AH_plane_basis"]
        literals.append(f"⟨{s0},{s1},{r['unique_G_kernel_v']},{r['physical_outer_input_in_AnnS_with_Mx_v_value1']},⟨{a},{b},{a ^ b},8,{p['witness']}⟩⟩")
    return '''import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.ActualPencil

namespace Sl3Rank.Sl3.P3H4Pencil
open Matrix Finset Bits Sat.SharedCounters
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

structure PhysicalContext where
  s0 : ℕ
  s1 : ℕ
  v : ℕ
  w : ℕ
  pencil : PencilRec

def contexts : Fin 144 → PhysicalContext := ![
''' + ",\n".join("  "+s for s in literals) + ''']

theorem contexts_ready : ∀ i : Fin 144,
    (contexts i).pencil.geometryOK=true ∧ (contexts i).pencil.bound=8 ∧
    tau.contract1 (vec 8 (contexts i).pencil.x)*ᵥvec 8 64=0 ∧
    tau.contract1 (vec 8 (contexts i).pencil.y)*ᵥvec 8 64=0 ∧
    tau.contract1 (vec 8 (contexts i).pencil.x)*ᵥvec 8 (contexts i).v=0 ∧
    tau.contract1 (vec 8 (contexts i).pencil.y)*ᵥvec 8 (contexts i).v=0 ∧
    vec 8 (contexts i).s0 ⬝ᵥ vec 8 (contexts i).w=0 ∧
    vec 8 (contexts i).s1 ⬝ᵥ vec 8 (contexts i).w=0 ∧
    tau.form (vec 8 (contexts i).w) (vec 8 64) (vec 8 (contexts i).v)=1 := by
  decide +kernel

theorem context_pencil_two_radicals (i : Fin 144)
    (D : Decomp (Fin 2) (Fin 8) (Fin 8) 9)
    (hD : D.eval=pencilT (tau.contract1 (vec 8 (contexts i).pencil.x))
      (tau.contract1 (vec 8 (contexts i).pencil.y)))
    (hBx : ∃ t,D.b t ⬝ᵥ vec 8 64≠0)
    (hCz : ∃ t,D.c t ⬝ᵥ vec 8 (contexts i).v≠0) :
    ∃ k,D.a k=0 ∧ D.b k ⬝ᵥ vec 8 64=1 ∧ D.c k ⬝ᵥ vec 8 (contexts i).v=1 ∧
      ∀ t,t≠k → D.b t ⬝ᵥ vec 8 64=0 ∧ D.c t ⬝ᵥ vec 8 (contexts i).v=0 := by
  have h := contexts_ready i
  exact actual_pencil_two_radicals (contexts i).pencil h.1 (by rw [h.2.1]) D hD
    (vec 8 64) (vec 8 (contexts i).v) h.2.2.1 h.2.2.2.1 h.2.2.2.2.1 h.2.2.2.2.2.1 hBx hCz

end Sl3Rank.Sl3.P3H4Pencil
#print axioms Sl3Rank.Sl3.P3H4Pencil.contexts_ready
#print axioms Sl3Rank.Sl3.P3H4Pencil.context_pencil_two_radicals
'''


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    path = args.output/"Contexts.lean"
    path.write_text(export())
    print(json.dumps(dict(exports=1, contexts=144, target=str(path), sha256=sha(path))))


if __name__ == "__main__":
    main()
