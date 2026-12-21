import T_7_2.rank_16_lower_bound.Data
import T_7_2.rank_16_lower_bound.NumericNodes
import T_7_2.rank_16_lower_bound.PointBounds
import T_7_2.rank_16_lower_bound.SquareLeaves
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem leaf000_proven : Proven (decodedNode node000) := by
  have he : (fun j : Fin 2 => Contraction.mask (node000.basis.getD j.val 0)) =
      ![Contraction.mask 1, Contraction.mask 2] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node000.basis.getD j.val 0)), 10⟩
  rw [he]
  exact point_plane_proven ⟨1, by decide⟩ ⟨2, by decide⟩ 10 (by decide)
#print axioms leaf000_proven

theorem leaf001_proven : Proven (decodedNode node001) := by
  have he : (fun j : Fin 2 => Contraction.mask (node001.basis.getD j.val 0)) =
      ![Contraction.mask 1, Contraction.mask 4] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node001.basis.getD j.val 0)), 10⟩
  rw [he]
  exact point_plane_proven ⟨1, by decide⟩ ⟨4, by decide⟩ 10 (by decide)
#print axioms leaf001_proven

theorem leaf002_proven : Proven (decodedNode node002) := by
  have he : (fun j : Fin 2 => Contraction.mask (node002.basis.getD j.val 0)) =
      ![Contraction.mask 2, Contraction.mask 4] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node002.basis.getD j.val 0)), 9⟩
  rw [he]
  exact point_plane_proven ⟨2, by decide⟩ ⟨4, by decide⟩ 9 (by decide)
#print axioms leaf002_proven

theorem leaf003_proven : Proven (decodedNode node003) := by
  have he : (fun j : Fin 2 => Contraction.mask (node003.basis.getD j.val 0)) =
      ![Contraction.mask 3, Contraction.mask 4] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node003.basis.getD j.val 0)), 10⟩
  rw [he]
  exact point_plane_proven ⟨3, by decide⟩ ⟨4, by decide⟩ 10 (by decide)
#print axioms leaf003_proven

theorem leaf005_proven : Proven (decodedNode node005) := by
  have he : (fun j : Fin 2 => Contraction.mask (node005.basis.getD j.val 0)) =
      ![Contraction.mask 1, Contraction.mask 8] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node005.basis.getD j.val 0)), 9⟩
  rw [he]
  exact point_plane_proven ⟨1, by decide⟩ ⟨8, by decide⟩ 9 (by decide)
#print axioms leaf005_proven

theorem leaf006_proven : Proven (decodedNode node006) := by
  have he : (fun j : Fin 2 => Contraction.mask (node006.basis.getD j.val 0)) =
      ![Contraction.mask 2, Contraction.mask 8] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node006.basis.getD j.val 0)), 8⟩
  rw [he]
  exact point_plane_proven ⟨2, by decide⟩ ⟨8, by decide⟩ 8 (by decide)
#print axioms leaf006_proven

theorem leaf008_proven : Proven (decodedNode node008) := by
  have he : (fun j : Fin 2 => Contraction.mask (node008.basis.getD j.val 0)) =
      ![Contraction.mask 4, Contraction.mask 8] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node008.basis.getD j.val 0)), 7⟩
  rw [he]
  exact point_plane_proven ⟨4, by decide⟩ ⟨8, by decide⟩ 7 (by decide)
#print axioms leaf008_proven

theorem leaf009_proven : Proven (decodedNode node009) := by
  have he : (fun j : Fin 2 => Contraction.mask (node009.basis.getD j.val 0)) =
      ![Contraction.mask 11, Contraction.mask 12] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node009.basis.getD j.val 0)), 10⟩
  rw [he]
  exact point_plane_proven ⟨11, by decide⟩ ⟨12, by decide⟩ 10 (by decide)
#print axioms leaf009_proven

theorem leaf012_proven : Proven (decodedNode node012) := by
  have he : (fun j : Fin 2 => Contraction.mask (node012.basis.getD j.val 0)) =
      ![Contraction.mask 6, Contraction.mask 8] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node012.basis.getD j.val 0)), 8⟩
  rw [he]
  exact point_plane_proven ⟨6, by decide⟩ ⟨8, by decide⟩ 8 (by decide)
#print axioms leaf012_proven

theorem leaf018_proven : Proven (decodedNode node018) := by
  have he : (fun j : Fin 2 => Contraction.mask (node018.basis.getD j.val 0)) =
      ![Contraction.mask 1, Contraction.mask 16] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node018.basis.getD j.val 0)), 10⟩
  rw [he]
  exact square_leaf_proven (Contraction.mask 1) (Contraction.mask 16) 10 7 3
    (outputReduction 7 0 1) (inputInclusion 7) (reducedToeplitz 7 16)
    (fun j : Fin 3 => ⟨4 + j.val, by omega⟩)
    (fun j : Fin 3 => ⟨j.val, by omega⟩) (minorColumns 3 #[1,2,4])
    (by decide) (by decide) (by decide) (by decide) (by decide)
#print axioms leaf018_proven

theorem leaf019_proven : Proven (decodedNode node019) := by
  have he : (fun j : Fin 2 => Contraction.mask (node019.basis.getD j.val 0)) =
      ![Contraction.mask 2, Contraction.mask 16] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node019.basis.getD j.val 0)), 9⟩
  rw [he]
  exact square_leaf_proven (Contraction.mask 2) (Contraction.mask 16) 9 6 3
    (outputReduction 6 1 1) (inputInclusion 6) (reducedToeplitz 6 8)
    (fun j : Fin 3 => ⟨3 + j.val, by omega⟩)
    (fun j : Fin 3 => ⟨j.val, by omega⟩) (minorColumns 3 #[1,2,4])
    (by decide) (by decide) (by decide) (by decide) (by decide)
#print axioms leaf019_proven

theorem leaf020_proven : Proven (decodedNode node020) := by
  have he : (fun j : Fin 2 => Contraction.mask (node020.basis.getD j.val 0)) =
      ![Contraction.mask 3, Contraction.mask 16] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node020.basis.getD j.val 0)), 10⟩
  rw [he]
  exact square_leaf_proven (Contraction.mask 3) (Contraction.mask 16) 10 7 3
    (outputReduction 7 0 127) (inputInclusion 7) (reducedToeplitz 7 112)
    (fun j : Fin 3 => ⟨4 + j.val, by omega⟩)
    (fun j : Fin 3 => ⟨j.val, by omega⟩) (minorColumns 3 #[3,6,4])
    (by decide) (by decide) (by decide) (by decide) (by decide)
#print axioms leaf020_proven

theorem leaf022_proven : Proven (decodedNode node022) := by
  have he : (fun j : Fin 2 => Contraction.mask (node022.basis.getD j.val 0)) =
      ![Contraction.mask 4, Contraction.mask 16] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node022.basis.getD j.val 0)), 7⟩
  rw [he]
  exact point_plane_proven ⟨4, by decide⟩ ⟨16, by decide⟩ 7 (by decide)
#print axioms leaf022_proven

theorem leaf023_proven : Proven (decodedNode node023) := by
  have he : (fun j : Fin 2 => Contraction.mask (node023.basis.getD j.val 0)) =
      ![Contraction.mask 5, Contraction.mask 16] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node023.basis.getD j.val 0)), 10⟩
  rw [he]
  exact square_leaf_proven (Contraction.mask 5) (Contraction.mask 16) 10 7 3
    (outputReduction 7 0 85) (inputInclusion 7) (reducedToeplitz 7 80)
    (fun j : Fin 3 => ⟨4 + j.val, by omega⟩)
    (fun j : Fin 3 => ⟨j.val, by omega⟩) (minorColumns 3 #[5,2,4])
    (by decide) (by decide) (by decide) (by decide) (by decide)
#print axioms leaf023_proven

theorem leaf029_proven : Proven (decodedNode node029) := by
  have he : (fun j : Fin 2 => Contraction.mask (node029.basis.getD j.val 0)) =
      ![Contraction.mask 8, Contraction.mask 16] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node029.basis.getD j.val 0)), 6⟩
  rw [he]
  exact point_plane_proven ⟨8, by decide⟩ ⟨16, by decide⟩ 6 (by decide)
#print axioms leaf029_proven

theorem leaf030_proven : Proven (decodedNode node030) := by
  have he : (fun j : Fin 2 => Contraction.mask (node030.basis.getD j.val 0)) =
      ![Contraction.mask 22, Contraction.mask 24] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node030.basis.getD j.val 0)), 8⟩
  rw [he]
  exact point_plane_proven ⟨22, by decide⟩ ⟨24, by decide⟩ 8 (by decide)
#print axioms leaf030_proven

theorem leaf039_proven : Proven (decodedNode node039) := by
  have he : (fun j : Fin 2 => Contraction.mask (node039.basis.getD j.val 0)) =
      ![Contraction.mask 12, Contraction.mask 16] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node039.basis.getD j.val 0)), 7⟩
  rw [he]
  exact point_plane_proven ⟨12, by decide⟩ ⟨16, by decide⟩ 7 (by decide)
#print axioms leaf039_proven

theorem leaf056_proven : Proven (decodedNode node056) := by
  have he : (fun j : Fin 2 => Contraction.mask (node056.basis.getD j.val 0)) =
      ![Contraction.mask 1, Contraction.mask 32] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node056.basis.getD j.val 0)), 9⟩
  rw [he]
  exact square_leaf_proven (Contraction.mask 1) (Contraction.mask 32) 9 7 2
    (outputReduction 7 0 1) (inputInclusion 7) (reducedToeplitz 7 32)
    (fun j : Fin 2 => ⟨5 + j.val, by omega⟩)
    (fun j : Fin 2 => ⟨j.val, by omega⟩) (minorColumns 2 #[1,2])
    (by decide) (by decide) (by decide) (by decide) (by decide)
#print axioms leaf056_proven

theorem leaf057_proven : Proven (decodedNode node057) := by
  have he : (fun j : Fin 2 => Contraction.mask (node057.basis.getD j.val 0)) =
      ![Contraction.mask 2, Contraction.mask 32] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node057.basis.getD j.val 0)), 8⟩
  rw [he]
  exact square_leaf_proven (Contraction.mask 2) (Contraction.mask 32) 8 6 2
    (outputReduction 6 1 1) (inputInclusion 6) (reducedToeplitz 6 16)
    (fun j : Fin 2 => ⟨4 + j.val, by omega⟩)
    (fun j : Fin 2 => ⟨j.val, by omega⟩) (minorColumns 2 #[1,2])
    (by decide) (by decide) (by decide) (by decide) (by decide)
#print axioms leaf057_proven

theorem leaf059_proven : Proven (decodedNode node059) := by
  have he : (fun j : Fin 2 => Contraction.mask (node059.basis.getD j.val 0)) =
      ![Contraction.mask 4, Contraction.mask 32] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node059.basis.getD j.val 0)), 7⟩
  rw [he]
  exact square_leaf_proven (Contraction.mask 4) (Contraction.mask 32) 7 5 2
    (outputReduction 5 2 1) (inputInclusion 5) (reducedToeplitz 5 8)
    (fun j : Fin 2 => ⟨3 + j.val, by omega⟩)
    (fun j : Fin 2 => ⟨j.val, by omega⟩) (minorColumns 2 #[1,2])
    (by decide) (by decide) (by decide) (by decide) (by decide)
#print axioms leaf059_proven

theorem leaf061_proven : Proven (decodedNode node061) := by
  have he : (fun j : Fin 2 => Contraction.mask (node061.basis.getD j.val 0)) =
      ![Contraction.mask 6, Contraction.mask 32] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node061.basis.getD j.val 0)), 8⟩
  rw [he]
  exact square_leaf_proven (Contraction.mask 6) (Contraction.mask 32) 8 6 2
    (outputReduction 6 1 63) (inputInclusion 6) (reducedToeplitz 6 48)
    (fun j : Fin 2 => ⟨4 + j.val, by omega⟩)
    (fun j : Fin 2 => ⟨j.val, by omega⟩) (minorColumns 2 #[3,2])
    (by decide) (by decide) (by decide) (by decide) (by decide)
#print axioms leaf061_proven

theorem leaf066_proven : Proven (decodedNode node066) := by
  have he : (fun j : Fin 2 => Contraction.mask (node066.basis.getD j.val 0)) =
      ![Contraction.mask 8, Contraction.mask 32] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node066.basis.getD j.val 0)), 6⟩
  rw [he]
  exact square_leaf_proven (Contraction.mask 8) (Contraction.mask 32) 6 4 2
    (outputReduction 4 3 1) (inputInclusion 4) (reducedToeplitz 4 4)
    (fun j : Fin 2 => ⟨2 + j.val, by omega⟩)
    (fun j : Fin 2 => ⟨j.val, by omega⟩) (minorColumns 2 #[1,2])
    (by decide) (by decide) (by decide) (by decide) (by decide)
#print axioms leaf066_proven

theorem leaf078_proven : Proven (decodedNode node078) := by
  have he : (fun j : Fin 2 => Contraction.mask (node078.basis.getD j.val 0)) =
      ![Contraction.mask 16, Contraction.mask 32] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node078.basis.getD j.val 0)), 4⟩
  rw [he]
  exact point_plane_proven ⟨16, by decide⟩ ⟨32, by decide⟩ 4 (by decide)
#print axioms leaf078_proven

theorem leaf091_proven : Proven (decodedNode node091) := by
  have he : (fun j : Fin 2 => Contraction.mask (node091.basis.getD j.val 0)) =
      ![Contraction.mask 24, Contraction.mask 32] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node091.basis.getD j.val 0)), 6⟩
  rw [he]
  exact square_leaf_proven (Contraction.mask 24) (Contraction.mask 32) 6 4 2
    (outputReduction 4 3 15) (inputInclusion 4) (reducedToeplitz 4 12)
    (fun j : Fin 2 => ⟨2 + j.val, by omega⟩)
    (fun j : Fin 2 => ⟨j.val, by omega⟩) (minorColumns 2 #[3,2])
    (by decide) (by decide) (by decide) (by decide) (by decide)
#print axioms leaf091_proven

theorem leaf117_proven : Proven (decodedNode node117) := by
  have he : (fun j : Fin 2 => Contraction.mask (node117.basis.getD j.val 0)) =
      ![Contraction.mask 1, Contraction.mask 64] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node117.basis.getD j.val 0)), 8⟩
  rw [he]
  exact point_plane_proven ⟨1, by decide⟩ ⟨64, by decide⟩ 8 (by decide)
#print axioms leaf117_proven

theorem leaf118_proven : Proven (decodedNode node118) := by
  have he : (fun j : Fin 2 => Contraction.mask (node118.basis.getD j.val 0)) =
      ![Contraction.mask 2, Contraction.mask 64] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node118.basis.getD j.val 0)), 7⟩
  rw [he]
  exact point_plane_proven ⟨2, by decide⟩ ⟨64, by decide⟩ 7 (by decide)
#print axioms leaf118_proven

theorem leaf120_proven : Proven (decodedNode node120) := by
  have he : (fun j : Fin 2 => Contraction.mask (node120.basis.getD j.val 0)) =
      ![Contraction.mask 4, Contraction.mask 64] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node120.basis.getD j.val 0)), 6⟩
  rw [he]
  exact point_plane_proven ⟨4, by decide⟩ ⟨64, by decide⟩ 6 (by decide)
#print axioms leaf120_proven

theorem leaf125_proven : Proven (decodedNode node125) := by
  have he : (fun j : Fin 2 => Contraction.mask (node125.basis.getD j.val 0)) =
      ![Contraction.mask 8, Contraction.mask 64] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node125.basis.getD j.val 0)), 5⟩
  rw [he]
  exact point_plane_proven ⟨8, by decide⟩ ⟨64, by decide⟩ 5 (by decide)
#print axioms leaf125_proven

theorem leaf137_proven : Proven (decodedNode node137) := by
  have he : (fun j : Fin 2 => Contraction.mask (node137.basis.getD j.val 0)) =
      ![Contraction.mask 16, Contraction.mask 64] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node137.basis.getD j.val 0)), 4⟩
  rw [he]
  exact point_plane_proven ⟨16, by decide⟩ ⟨64, by decide⟩ 4 (by decide)
#print axioms leaf137_proven

theorem leaf164_proven : Proven (decodedNode node164) := by
  have he : (fun j : Fin 2 => Contraction.mask (node164.basis.getD j.val 0)) =
      ![Contraction.mask 32, Contraction.mask 64] := by decide
  change Proven ⟨2, (fun j : Fin 2 => Contraction.mask (node164.basis.getD j.val 0)), 3⟩
  rw [he]
  exact point_plane_proven ⟨32, by decide⟩ ⟨64, by decide⟩ 3 (by decide)
#print axioms leaf164_proven

end TanukiT72.InternalRank16
