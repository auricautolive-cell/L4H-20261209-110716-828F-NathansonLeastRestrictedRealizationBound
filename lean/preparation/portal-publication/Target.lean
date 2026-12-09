import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Range
import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.Factorial.Basic

/-- Sums of exactly `h` distinct elements of an integer finset. -/
def NathansonRestrictedRealization.restrictedSumset (h : ℕ) (A : Finset ℤ) : Finset ℤ :=
  (A.powersetCard h).image (fun S => S.sum id)

/-- Cardinalities realized by `k`-element sets in the integer interval `[0,N]`. -/
def NathansonRestrictedRealization.sizesAt (h k N : ℕ) : Finset ℕ :=
  let interval := (Finset.range (N + 1)).image (fun a : ℕ => (a : ℤ))
  (interval.powersetCard k).image (fun A => (NathansonRestrictedRealization.restrictedSumset h A).card)

/-- Count the endpoints below the factorial cutoff that miss a size found at the cutoff. -/
def NathansonRestrictedRealization.candidate (h k : ℕ) : ℕ :=
  let cutoff := Nat.factorial (k - 1)
  ((Finset.range cutoff).filter (fun N =>
    NathansonRestrictedRealization.sizesAt h k N ≠
      NathansonRestrictedRealization.sizesAt h k cutoff)).card

/-- Nathanson, arXiv:2411.02365v5, Problem 3, least bound clause. -/
def wishpool_target_prop : Prop :=
  ∀ (h k : ℕ), 0 < h → 0 < k → ∀ N : ℕ,
    (∀ t : ℕ,
      (∃ A : Finset ℤ, A.card = k ∧
        (NathansonRestrictedRealization.restrictedSumset h A).card = t) →
      t ∈ NathansonRestrictedRealization.sizesAt h k N) ↔
    NathansonRestrictedRealization.candidate h k ≤ N
