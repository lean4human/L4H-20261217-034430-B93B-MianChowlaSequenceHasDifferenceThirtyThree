import Mathlib

-- Scan the positive integers in order. The pairs with equal entries are included.
private def erdos340Below : ℕ → Finset ℕ
  | 0 => ∅
  | n + 1 =>
    let previous := erdos340Below n
    let proposed := insert (n + 1) previous
    let pairs := (proposed.product proposed).filter (fun ab => ab.1 ≤ ab.2)
    let sums := pairs.image (fun ab => ab.1 + ab.2)
    if sums.card = pairs.card then proposed else previous

-- Membership at a value means the scan accepts that value.
def wishpool_target_prop : Prop :=
  ∃ a b : ℕ, a ∈ erdos340Below a ∧ b ∈ erdos340Below b ∧ a + 33 = b
