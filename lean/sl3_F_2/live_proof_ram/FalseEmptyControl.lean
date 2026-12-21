import Sl3Rank.Sat.CentralizerCert
namespace Sl3Rank.Sat.FalseEmptyControl
open Std.Tactic.BVDecide
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000
def state : St := ⟨#[.input 0,.input 1,.input 2],#[[1,2],[-1],[2],[3]]⟩
def cnf := toCNF state
def certificate : String := "5 2 0 2 1 0\n5 d 1 0\n6 2 0 5 0\n6 d 5 0\n7 0 6 3 0\n"
def assignment (n : ℕ) : Bool := decide (0<n)
theorem sat_control : cnf.eval assignment=true := by decide +kernel
theorem false_empty_rejected : Reflect.verifyCert cnf certificate=false := by
  cases h : Reflect.verifyCert cnf certificate with
  | false => rfl
  | true =>
    have hu := Reflect.verifyCert_correct cnf certificate h
    have hh := hu assignment
    rw [sat_control] at hh
    exact Bool.noConfusion hh
#eval Reflect.verifyCert cnf certificate
#print axioms false_empty_rejected
end Sl3Rank.Sat.FalseEmptyControl
