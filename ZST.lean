/-- Zak Standard Time, in minutes as quoted by Zak. -/
structure ZST where
  quoted : Nat

/-- The conversion formula: one ZST minute is two real minutes. -/
def ZST.toReal (t : ZST) : Nat := 2 * t.quoted

/-- The observed data point: "maybe 30 min" means one hour. -/
theorem its_over : (ZST.mk 30).toReal = 60 := rfl

/-- Zak is never early. -/
theorem zak_never_early (t : ZST) : t.quoted ≤ t.toReal := by
  unfold ZST.toReal; omega

/-- The only estimate Zak gets right is "now". -/
theorem only_on_time_when_zero (t : ZST) : t.toReal = t.quoted ↔ t.quoted = 0 := by
  unfold ZST.toReal; omega

/-- Lateness is unbounded: for any delay d, some quote is at least d minutes late. -/
theorem lateness_unbounded (d : Nat) : ∃ t : ZST, t.toReal - t.quoted ≥ d :=
  ⟨⟨d⟩, by show 2 * d - d ≥ d; omega⟩
