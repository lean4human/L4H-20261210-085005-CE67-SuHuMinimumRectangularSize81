import Mathlib

open scoped BigOperators Classical
open Finset

variable {α β : Type*} [Fintype α]

/-- Expectation under a finite probability mass function. -/
noncomputable def suHu2026RectangularExpect (p : PMF α) (f : α → ℝ) : ℝ :=
  ∑ x, (p x).toReal * f x

/-- Covariance under a finite probability mass function. -/
noncomputable def suHu2026RectangularCov (p : PMF α) (f g : α → ℝ) : ℝ :=
  suHu2026RectangularExpect p (fun x => f x * g x) -
    suHu2026RectangularExpect p f * suHu2026RectangularExpect p g

/-- Weighted sum on a fiber of a finite projection. -/
noncomputable def suHu2026RectangularFiberSum (q : α → β) (b : β) (w : α → ℝ) : ℝ :=
  ∑ x ∈ univ.filter (fun x => q x = b), w x

/-- Real probability mass of a projection fiber. -/
noncomputable def suHu2026RectangularMass (p : PMF α) (q : α → β) (b : β) : ℝ :=
  suHu2026RectangularFiberSum q b (fun x => (p x).toReal)

/-- Conditional mean on a projection fiber of positive mass. -/
noncomputable def suHu2026RectangularCond (p : PMF α) (q : α → β) (b : β) (f : α → ℝ) : ℝ :=
  suHu2026RectangularFiberSum q b (fun x => (p x).toReal * f x) / suHu2026RectangularMass p q b

variable {ι : Type*} {C : ι → Type*}

/-- Projection to the coordinates in a block. -/
def suHu2026RectangularProject (I : Finset ι) (x : ∀ i, C i) (i : I) : C i := x i

variable [∀ i, Fintype (C i)] [Fintype ι] [∀ i, LinearOrder (C i)]

/-- Full negative regression for disjoint response and conditioning blocks. -/
def suHu2026RectangularFullNRD (p : PMF (∀ i, C i)) : Prop :=
  ∀ (I J : Finset ι), Disjoint I J → ∀ (f : (∀ i : I, C i) → ℝ), Monotone f →
    ∀ (a b : ∀ j : J, C j), a ≤ b →
      0 < suHu2026RectangularMass p (suHu2026RectangularProject J) a →
      0 < suHu2026RectangularMass p (suHu2026RectangularProject J) b →
        suHu2026RectangularCond p (suHu2026RectangularProject J) b (f ∘ suHu2026RectangularProject I) ≤
          suHu2026RectangularCond p (suHu2026RectangularProject J) a (f ∘ suHu2026RectangularProject I)

/-- Negative association for increasing real tests on disjoint blocks. -/
def suHu2026RectangularNA (p : PMF (∀ i, C i)) : Prop :=
  ∀ (I J : Finset ι), Disjoint I J → ∀ (f : (∀ i : I, C i) → ℝ)
    (g : (∀ j : J, C j) → ℝ), Monotone f → Monotone g →
      suHu2026RectangularCov p (f ∘ suHu2026RectangularProject I) (g ∘ suHu2026RectangularProject J) ≤ 0

/-- The product of the cardinalities of the actual one-coordinate supports. -/
noncomputable def suHu2026RectangularMarginalProduct (p : PMF (∀ i, C i)) : ℕ :=
  ∏ i, Fintype.card ((p.map (fun x => x i)).support : Set (C i))

/-- The four ternary coordinates in the published table. -/
abbrev suHu2026RectangularState := Fin 4 → Fin 3

def wishpool_target_prop : Prop :=
  (∀ (ι : Type*) (C : ι → Type*) [Fintype ι]
      [∀ i, Fintype (C i)] [∀ i, Nonempty (C i)]
      [∀ i, LinearOrder (C i)] (p : PMF (∀ i, C i)),
      suHu2026RectangularFullNRD p → ¬ suHu2026RectangularNA p →
        81 ≤ suHu2026RectangularMarginalProduct p) ∧
    (∃ p : PMF suHu2026RectangularState,
      (∀ x, 0 < p x) ∧ suHu2026RectangularMarginalProduct p = 81 ∧
        suHu2026RectangularFullNRD p ∧ ¬ suHu2026RectangularNA p)
