from pathlib import Path
import argparse
R=Path(__file__).resolve().parents[2]
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep5_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True)
D=out;pre='sl3_F_2.flag_middle_ten_rep5_mode_reduction18.';ns='Sl3Rank.BinaryMinor.Rep5'
s=''.join('import '+pre+f'TransportCheck{i:02}\n'for i in range(795))+''.join('import '+pre+f'PositiveLink{i:02}\n'for i in range(31))+'namespace '+ns+'''
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000

theorem all_transport_good (k : Fin 6356) : transportGood k := by
'''
def dispatch(lo,hi,step,n,prefix,pad,index,body):
 if hi-lo==1:
  j=lo
  return body(j,index)
 mid=(lo+hi)//2
 return index+f'by_cases h{lo}_{hi} : k.val < {step*mid}\n'+index+'·\n'+dispatch(lo,mid,step,n,prefix,pad,index+' ',body)+index+'·\n'+dispatch(mid,hi,step,n,prefix,pad,index+' ',body)
def transport_leaf(j,ind):
 return ind+f'have hh := transport_good_{j:02} ⟨k.val-{8*j},by omega⟩\n'+ind+f'have he : (⟨{8*j}+(k.val-{8*j}),by omega⟩ : Fin 6356)=k := Fin.ext (by simp only [Fin.val_mk];omega)\n'+ind+'simpa only [he] using hh\n'
s+=dispatch(0,795,8,6356,'transport_good_',2,' ',transport_leaf)
s+='''def transportPerm (k : Fin 6356) : Equiv.Perm (Fin 13) where
 toFun := (transports k).order
 invFun := (transports k).inverseOrder
 left_inv t := (all_transport_good k).1 t |>.1
 right_inv t := (all_transport_good k).1 t |>.2

theorem all_positive_links (i j : Fin 248) (h : (pairMask i j).val=583) :
 (transports (transportRef i j)).sourceU=i ∧ (transports (transportRef i j)).sourceV=j := by
'''
def positive_tree(lo,hi,ind):
 if hi-lo==1:
  b=lo
  return ind+f'have hh := positive_link_{b:02} ⟨i.val-{8*b},by omega⟩ j\n'+ind+f'have he : (⟨{8*b}+(i.val-{8*b}),by omega⟩ : Fin 248)=i := Fin.ext (by simp only [Fin.val_mk];omega)\n'+ind+'rw [he] at hh\n'+ind+'exact hh h\n'
 mid=(lo+hi)//2
 return ind+f'by_cases h{lo}_{hi} : i.val < {8*mid}\n'+ind+'·\n'+positive_tree(lo,mid,ind+' ')+ind+'·\n'+positive_tree(mid,hi,ind+' ')
s+=positive_tree(0,31,' ')
s+='''theorem transport_basis_image (k : Fin 6356) (side : Bool) (t : Fin 13)
 (u : ℕ) (hu : u∈transportBasis k side t) :
 (stabilizerMaps (transports k).aut).B*ᵥ vec 7 u∈spanL 7 (transportTarget k side t) := by
 have hh := of_decide_eq_true (List.all_eq_true.1 ((all_transport_good k).2.2 side t) u hu)
 unfold StabilizerMap.B
 rw [← mulVecCode7_vec]
 exact vec_mem_span_of_reduce_zero 7 _ _ hh

/-- The same original thirteen terms are mapped simultaneously, reindexed,
and optionally exchanged in the two opposite modes. -/
theorem ordinary_positive_pullback
 (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
 (he : E.eval=smallTarget) (hq : ∀ t,E.a t=vec 4 (firstCodes 5 t).val)
 (i j : Fin 248) (hu : ∀ t,E.b t∈spanL 7 (bases (retainedBasis i t)))
 (hv : ∀ t,E.c t∈spanL 7 (bases (retainedBasis j t)))
 (h : (pairMask i j).val=583) :
 ∃ k : Fin 846,∃ F : Decomp (Fin 4) (Fin 7) (Fin 7) 13,
 F.eval=smallTarget ∧ (∀ t,F.a t=vec 4 (firstCodes 5 t).val) ∧
 (∀ t,F.b t∈spanL 7 (canonicalU k t)) ∧
 (∀ t,F.c t∈spanL 7 (canonicalV k t)) := by
 let r := transportRef i j
 have hh := all_positive_links i j h
 change (transports r).sourceU=i ∧ (transports r).sourceV=j at hh
 let F := ordinaryTransform E (transports r).aut (transportPerm r) (transports r).swap
 refine ⟨(transports r).leaf,F,ordinaryTransform_target E he _ _ _,?_,?_⟩
 · have hf := ordinaryTransform_first E (fun t => vec 4 (firstCodes 5 t).val)
     (funext hq) (transports r).aut (transportPerm r) (transports r).swap
     (all_transport_good r).2.1
   exact congrFun hf
 · apply ordinaryTransform_memberships E (transports r).aut (transportPerm r) (transports r).swap
     (fun t => bases (retainedBasis i t)) (fun t => bases (retainedBasis j t))
     (canonicalU (transports r).leaf) (canonicalV (transports r).leaf) hu hv
   · intro t u hut
     apply transport_basis_image r true t u
     cases hs : (transports r).swap <;>
       simpa [transportBasis,hs,hh.1,hh.2,transportPerm] using hut
   · intro t u hut
     apply transport_basis_image r false t u
     cases hs : (transports r).swap <;>
       simpa [transportBasis,hs,hh.1,hh.2,transportPerm] using hut
end '''+ns+'\n#print axioms '+ns+'.ordinary_positive_pullback\n';(D/'Transports.lean').write_text(s)
