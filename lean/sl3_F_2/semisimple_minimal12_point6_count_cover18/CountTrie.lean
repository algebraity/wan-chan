import Mathlib.Tactic

namespace Sl3Rank.Sem12CountCover
set_option maxHeartbeats 4000000

inductive CountTrie where
  | reject
  | accept
  | node (zero one two : CountTrie)
  deriving DecidableEq,Repr

def CountTrie.accepts : CountTrie → List ℕ → Bool
  | .reject,_ => false
  | .accept,[] => true
  | .accept,_::_ => false
  | .node _ _ _,[] => false
  | .node a _ _,0::xs => a.accepts xs
  | .node _ b _,1::xs => b.accepts xs
  | .node _ _ c,2::xs => c.accepts xs
  | .node _ _ _,_::_ => false

def CountTrie.rows : CountTrie → List (List ℕ)
  | .reject => []
  | .accept => [[]]
  | .node a b c => a.rows.map (0::·)++(b.rows.map (1::·)++c.rows.map (2::·))

/-- A successful finite-table lookup gives exact tuple membership, without
hashing, encoded-key collisions, ordering assumptions or external data trust. -/
theorem CountTrie.accepts_mem_rows (trie : CountTrie) (xs : List ℕ)
    (h : trie.accepts xs=true) : xs∈trie.rows := by
  induction trie generalizing xs with
  | reject => simp [accepts] at h
  | accept =>
    cases xs with
    | nil => simp [rows]
    | cons x xs => simp [accepts] at h
  | node a b c iha ihb ihc =>
    cases xs with
    | nil => simp [accepts] at h
    | cons x xs =>
      cases x with
      | zero =>
        exact List.mem_append_left _ (List.mem_map.2 ⟨xs,iha xs h,rfl⟩)
      | succ x =>
        cases x with
        | zero =>
          exact List.mem_append_right _ (List.mem_append_left _
            (List.mem_map.2 ⟨xs,ihb xs h,rfl⟩))
        | succ x =>
          cases x with
          | zero =>
            exact List.mem_append_right _ (List.mem_append_right _
              (List.mem_map.2 ⟨xs,ihc xs h,rfl⟩))
          | succ x => simp [accepts] at h

theorem all_flatten_eq {α : Type*} (xss : List (List α)) (p : α → Bool) :
    xss.flatten.all p=xss.all (fun xs => xs.all p) := by
  induction xss with
  | nil => rfl
  | cons xs xss ih => simp only [List.flatten_cons,List.all_append,List.all_cons,ih]

end Sl3Rank.Sem12CountCover
#print axioms Sl3Rank.Sem12CountCover.CountTrie.accepts_mem_rows
#print axioms Sl3Rank.Sem12CountCover.all_flatten_eq
