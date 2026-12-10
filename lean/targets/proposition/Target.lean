import Mathlib

abbrev DysonMcKayTarget.Vert (comps : List (ℕ × ℕ)) : Type :=
  Σ i : Fin comps.length, Fin (comps.get i).1 × Fin (comps.get i).2

def DysonMcKayTarget.CycleClose (r a b : ℕ) : Prop :=
  a = b ∨ (a + 1) % r = b ∨ (b + 1) % r = a

def DysonMcKayTarget.unionGraph (comps : List (ℕ × ℕ)) :
    SimpleGraph (DysonMcKayTarget.Vert comps) :=
  SimpleGraph.fromRel fun u v =>
    ∃ _ : u.1 = v.1,
      DysonMcKayTarget.CycleClose (comps.get u.1).1 u.2.1.val v.2.1.val

open Classical in
def DysonMcKayTarget.HasRegularInduced (comps : List (ℕ × ℕ)) (p : ℕ) : Prop :=
  ∃ S : Finset (DysonMcKayTarget.Vert comps), S.card = p ∧ ∃ d : ℕ,
    ∀ v ∈ S, (S.filter fun w => (DysonMcKayTarget.unionGraph comps).Adj v w).card = d

def DysonMcKayTarget.Admissible (comps : List (ℕ × ℕ)) : Prop :=
  ∀ c ∈ comps, 3 ≤ c.1 ∧ 1 ≤ c.2

def DysonMcKayTarget.order (comps : List (ℕ × ℕ)) : ℕ :=
  (comps.map fun c => c.1 * c.2).sum

def DysonMcKayTarget.bound (p : ℕ) : ℕ :=
  if p % 12 = 1 ∨ p % 12 = 5 then 9 * (p - 1) ^ 2 / 8
  else if p % 12 = 7 then (p - 1) * (9 * p - 7) / 8
  else (p - 1) * (9 * p - 11) / 8

def wishpool_target_prop : Prop :=
  ∀ p : ℕ, p.Prime → 13 ≤ p →
    (∀ comps : List (ℕ × ℕ), DysonMcKayTarget.Admissible comps →
      ¬ DysonMcKayTarget.HasRegularInduced comps p →
      DysonMcKayTarget.order comps ≤ DysonMcKayTarget.bound p) ∧
    ∃ comps : List (ℕ × ℕ), DysonMcKayTarget.Admissible comps ∧
      ¬ DysonMcKayTarget.HasRegularInduced comps p ∧
      DysonMcKayTarget.order comps = DysonMcKayTarget.bound p
