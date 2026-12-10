import Mathlib

open Finset
open scoped symmDiff

abbrev FixedCapacityCube.Vertex (n : ℕ) := Finset (Fin n)

/-- Propagate from every previously burned vertex by one graph step. -/
def FixedCapacityCube.spread {n : ℕ}
    (burned : Finset (FixedCapacityCube.Vertex n)) : Finset (FixedCapacityCube.Vertex n) :=
  burned ∪ burned.biUnion (fun a => (univ : Finset (Fin n)).image fun i => a ∆ {i})

/-- Winning within the given number of rounds, with all previous reveals retained. -/
def FixedCapacityCube.Wins {n : ℕ} (k : ℕ) :
    ℕ → Finset (FixedCapacityCube.Vertex n) → Finset (FixedCapacityCube.Vertex n) → Prop
  | 0, burned, _ => burned = univ
  | t + 1, burned, revealed =>
    FixedCapacityCube.spread burned = univ ∨
      ∀ menu : Finset (FixedCapacityCube.Vertex n),
        (menu ⊆ univ \ (FixedCapacityCube.spread burned ∪ revealed) ∧
          menu.card = min k (univ \ (FixedCapacityCube.spread burned ∪ revealed)).card) →
        ∃ a ∈ (revealed ∪ menu) \ FixedCapacityCube.spread burned,
          FixedCapacityCube.Wins k t (insert a (FixedCapacityCube.spread burned)) (revealed ∪ menu)

/-- The least winning horizon starting with no burned or revealed vertices. -/
noncomputable def FixedCapacityCube.burningTime (k n : ℕ) : ℕ :=
  sInf {t | FixedCapacityCube.Wins (n := n) k t ∅ ∅}

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    FixedCapacityCube.burningTime k n = n - 1
