import Lean

namespace RepairBudgetChallenge

/-- Construct a term of this type from the two supplied proofs. -/
def Challenge : Prop :=
  ∀ (damage repaired residual capacity : Nat),
    repaired + residual ≤ damage →
    damage ≤ capacity →
    repaired + residual ≤ capacity ∧
    repaired ≤ capacity ∧
    residual ≤ capacity

end RepairBudgetChallenge
