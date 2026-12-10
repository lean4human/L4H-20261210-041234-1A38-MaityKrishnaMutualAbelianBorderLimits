import Mathlib

open Finset Filter
open scoped Topology

abbrev MaityKrishnaBorderLimits.Word (n : ℕ) := Fin n → Bool

/-- A proper suffix of the first word and a proper prefix of the second have
the same letter counts at some positive length. -/
def MaityKrishnaBorderLimits.internal {n : ℕ}
    (p : MaityKrishnaBorderLimits.Word n × MaityKrishnaBorderLimits.Word n) : Prop :=
  ∃ r ∈ Finset.Icc 1 (n - 1), ∀ b : Bool,
    ((List.ofFn p.1).drop (n - r)).count b = ((List.ofFn p.2).take r).count b

/-- A proper prefix of the first word and a proper suffix of the second have
the same letter counts at some positive length. -/
def MaityKrishnaBorderLimits.external {n : ℕ}
    (p : MaityKrishnaBorderLimits.Word n × MaityKrishnaBorderLimits.Word n) : Prop :=
  ∃ r ∈ Finset.Icc 1 (n - 1), ∀ b : Bool,
    ((List.ofFn p.1).take r).count b = ((List.ofFn p.2).drop (n - r)).count b

private instance {n : ℕ}
    (p : MaityKrishnaBorderLimits.Word n × MaityKrishnaBorderLimits.Word n) :
    Decidable (MaityKrishnaBorderLimits.internal p) := by
  unfold MaityKrishnaBorderLimits.internal
  infer_instance

private instance {n : ℕ}
    (p : MaityKrishnaBorderLimits.Word n × MaityKrishnaBorderLimits.Word n) :
    Decidable (MaityKrishnaBorderLimits.external p) := by
  unfold MaityKrishnaBorderLimits.external
  infer_instance

/-- The number of ordered pairs with both kinds of border. -/
def MaityKrishnaBorderLimits.M (n : ℕ) : ℕ :=
  ((Finset.univ : Finset (MaityKrishnaBorderLimits.Word n × MaityKrishnaBorderLimits.Word n)).filter
    (fun p => MaityKrishnaBorderLimits.internal p ∧ MaityKrishnaBorderLimits.external p)).card

/-- The number of ordered pairs with neither kind of border. -/
def MaityKrishnaBorderLimits.Mbar (n : ℕ) : ℕ :=
  ((Finset.univ : Finset (MaityKrishnaBorderLimits.Word n × MaityKrishnaBorderLimits.Word n)).filter
    (fun p => ¬ MaityKrishnaBorderLimits.internal p ∧ ¬ MaityKrishnaBorderLimits.external p)).card

/-- Both normalized counts converge in the reals. -/
def wishpool_target_prop : Prop :=
  (∃ L : ℝ, Tendsto (fun n : ℕ => (MaityKrishnaBorderLimits.M n : ℝ) / (4 : ℝ) ^ n) atTop (𝓝 L)) ∧
  (∃ L : ℝ, Tendsto (fun n : ℕ => (MaityKrishnaBorderLimits.Mbar n : ℝ) / (4 : ℝ) ^ n) atTop (𝓝 L))
