import Lean

namespace RepairBudget

/-- A certificate that accounted-for repair and residual damage
    fit within the correction budget. -/
def Certificate (repaired residual capacity : Nat) : Prop :=
  repaired + residual ≤ capacity ∧
  repaired ≤ capacity ∧
  residual ≤ capacity

/-- Damage accounting and a capacity bound imply a certificate. -/
theorem certified_repair_redundancy_budget
    (damage repaired residual capacity : Nat)
    (accounting : repaired + residual ≤ damage)
    (budget : damage ≤ capacity) :
    Certificate repaired residual capacity := by
  simp only [Certificate]
  omega

end RepairBudget
