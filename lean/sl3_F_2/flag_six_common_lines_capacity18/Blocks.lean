import sl3_F_2.flag_six_common_lines_capacity18.Support

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive PC
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv mapS counterRows
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

theorem blockCircuit_spec (lines marks : ℕ → ℕ → ℕ → ℕ → Bool) (hw : WitnessSpec D lines marks)
    {s : St} (hs : Inv ENV s) {points : List (List PointRow)} {projections : List (List (List (List ℤ)))}
    (hpoints : TableSpec D ch points s) (hprojections : ProjectionTableSpec D ch projections s)
    (base : ℕ) (hiV : InputValues ENV base lines marks) (i : ℕ) (hi : i<21) (m : Fin 3) :
    Inv ENV (blockCircuit points projections base (i,m.val) s).2 ∧
      Ext s (blockCircuit points projections base (i,m.val) s).2 ∧
      GuardsReady ENV (blockCircuit points projections base (i,m.val) s).2
        (blockCircuit points projections base (i,m.val) s).1 := by
  let ls := mapS (freshLine base i m.val) (List.range 2) s
  obtain ⟨l1,l2,l3⟩ := mapS_spec (env := ENV) (freshLine base i m.val) s (List.range 2)
    (fun k zs s => List.Forall₂ (Holds ENV s) zs ((List.range 4).map (lines i m k)))
    (fun _ _ _ _ h he => Forall₂_ext h he)
    (by
      intro k hk s' he hinv
      obtain ⟨a,b,c⟩ := freshLine_spec hinv base i m k
      have heq : ((List.range 4).map fun j => ENV (lineKey base i m k j))=
          (List.range 4).map (lines i m k) := List.map_congr_left (fun j hj =>
            hiV.1 i hi m m.isLt k (List.mem_range.1 hk) j (List.mem_range.1 hj))
      exact ⟨a,b,heq ▸ c⟩)
    s (Ext.refl _) hs
  let ms := mapS (freshMarkers base i m.val) (List.range 2) ls.2
  obtain ⟨m1,m2,m3⟩ := mapS_spec (env := ENV) (freshMarkers base i m.val) ls.2 (List.range 2)
    (fun k zs s => List.Forall₂ (Holds ENV s) zs ((List.range 18).map (marks i m k)))
    (fun _ _ _ _ h he => Forall₂_ext h he)
    (by
      intro k hk s' he hinv
      obtain ⟨a,b,c⟩ := freshMarkers_spec hinv base i m k
      have heq : ((List.range 18).map fun t => ENV (markerKey base i m k t))=
          (List.range 18).map (marks i m k) := List.map_congr_left (fun t ht =>
            hiV.2 i hi m m.isLt k (List.mem_range.1 hk) t (List.mem_range.1 ht))
      exact ⟨a,b,heq ▸ c⟩)
    ls.2 (Ext.refl _) l1
  let supports := mapS (supportCircuit points projections i m.val ls.1 ms.1) (List.range 2) ms.2
  obtain ⟨s1,s2,s3⟩ := mapS_spec (env := ENV) (supportCircuit points projections i m.val ls.1 ms.1)
    ms.2 (List.range 2) (fun k q s => SupportSpec D ch lines marks i m k q s)
    (fun _ _ _ _ h he => SupportSpec.ext D ch h he)
    (by
      intro k hk s' he hinv
      have hk2 := List.mem_range.1 hk
      have hls := (forall2_range [] l3).2 k hk2
      have hms := (forall2_range [] m3).2 k hk2
      exact supportCircuit_spec D ch lines marks hw hinv
        (TableSpec.ext D ch hpoints (l2.trans (m2.trans he)))
        (ProjectionTableSpec.ext D ch hprojections (l2.trans (m2.trans he))) i hi m k hk2 ls.1 ms.1
        (Forall₂_ext hls (m2.trans he)) (Forall₂_ext hms he))
    ms.2 (Ext.refl _) m1
  have hs0 := (forall2_range ([],[]) s3).2 0 (by omega)
  have hs1 := (forall2_range ([],[]) s3).2 1 (by omega)
  let both := mapS (fun pair s => gAND pair.1 pair.2 s)
    (((supports.1.getD 0 ([],[])).2).zip ((supports.1.getD 1 ([],[])).2)) supports.2
  obtain ⟨b1,b2,b3⟩ := andZip_spec s1 hs0.2 hs1.2
  have hb : List.Forall₂ (Holds ENV both.2) both.1 ((List.range 18).map fun t =>
      (aBit D m (FlagLive14Capacity.flagAt i) t && marks i m 0 t) &&
      (aBit D m (FlagLive14Capacity.flagAt i) t && marks i m 1 t)) := by
    simpa only [zip_same_map,List.map_map,Function.comp_def] using b3
  have hlen : both.1.length=18 := by rw [hb.length_eq];simp
  have hne : both.1≠[] := by intro he;rw [he] at hlen;contradiction
  let parity := xorAll both.1 both.2
  obtain ⟨p1,p2,p3⟩ := xorAll_spec b1 hb hne
  have hp := TableSpec.ext D ch hpoints (l2.trans (m2.trans (s2.trans (b2.trans p2))))
  have hr := tablePoint_spec D ch hp i hi m
  have gparity : GuardsReady ENV parity.2 [[(ownPoint points m i).low5,(ownPoint points m i).high7,-parity.1]] := by
    intro c hc
    have hc' : c=[(ownPoint points m i).low5,(ownPoint points m i).high7,-parity.1] := by simpa using hc
    subst c
    exact ⟨_,.cons hr.2.1 (.cons hr.2.2 (.cons p3.neg .nil)),parityBool_true _ _
      (fun hw' => (hw i hi m m.isLt hw').2.2.2)⟩
  have gs : GuardsReady ENV parity.2 (supports.1.flatMap fun q => q.1) := by
    intro c hc
    obtain ⟨q,hq,hc⟩ := List.mem_flatMap.1 hc
    obtain ⟨k,hk,hkq⟩ := forall2_mem_right s3 hq
    exact ((hkq.1 c hc).ext (b2.trans p2))
  exact ⟨p1,l2.trans (m2.trans (s2.trans (b2.trans p2))),guardsReady_append gs gparity⟩

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.blockCircuit_spec
