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

/-! ## Relativistic corrections

ZST is defined relative to Zak. In his own frame there is no dilation at all:
30 minutes feels like 30 minutes. Only outside observers measure the factor. -/

/-- Time as experienced by Zak himself. -/
def ZST.zakFrame (t : ZST) : Nat := t.quoted

/-- Why Zak cannot derive the formula: in his frame, nothing is wrong. -/
theorem no_dilation_in_zak_frame (t : ZST) : t.zakFrame = t.quoted := rfl

/-- Outside observers always measure a dilation factor of exactly 2. -/
theorem observers_measure_2x (t : ZST) (h : t.quoted > 0) : t.toReal / t.quoted = 2 := by
  unfold ZST.toReal; exact Nat.mul_div_cancel 2 h

/-- "so he gonna be free in 1h": the wait beyond the quote equals the quote. -/
theorem extra_wait_is_the_whole_quote (t : ZST) : t.toReal - t.zakFrame = t.quoted := by
  unfold ZST.toReal ZST.zakFrame; omega

/-- The universe has not collapsed: no quote ever resolves early. -/
theorem universe_intact : ¬ ∃ t : ZST, t.toReal < t.quoted := by
  intro ⟨t, h⟩; unfold ZST.toReal at h; omega
