-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Graph.Hypercube.LiminalBurningFixedCapacity

open Finset
open D5.S3.Combinatorics.Graph.Hypercube.LiminalBurning

private theorem cube_wins_iff {n : ℕ} (k t : ℕ)
    (burned revealed : Finset (FixedCapacityCube.Vertex n)) :
    FixedCapacityCube.Wins k t burned revealed ↔ Wins k t ⟨burned, revealed⟩ := by
  induction t generalizing burned revealed with
  | zero => rfl
  | succ t ih =>
      rw [FixedCapacityCube.Wins, Wins]
      change
        (spread burned = univ ∨
          ∀ menu : Finset (FixedCapacityCube.Vertex n),
            (menu ⊆ univ \ (spread burned ∪ revealed) ∧
              menu.card = min k (univ \ (spread burned ∪ revealed)).card) →
            ∃ a ∈ (revealed ∪ menu) \ spread burned,
              FixedCapacityCube.Wins k t (insert a (spread burned)) (revealed ∪ menu)) ↔
        (spread burned = univ ∨
          ∀ menu : Finset (FixedCapacityCube.Vertex n),
            (menu ⊆ univ \ (spread burned ∪ revealed) ∧
              menu.card = min k (univ \ (spread burned ∪ revealed)).card) →
            ∃ a ∈ (revealed ∪ menu) \ spread burned,
              Wins k t ⟨insert a (spread burned), revealed ∪ menu⟩)
      simp only [ih]

private theorem cube_time_eq (k n : ℕ) :
    FixedCapacityCube.burningTime k n = burningTime k n := by
  have h :
      {t : ℕ | FixedCapacityCube.Wins (n := n) k t ∅ ∅} =
        {t : ℕ | Wins k t (initial n)} :=
    Set.ext (fun t => cube_wins_iff (n := n) k t ∅ ∅)
  exact congrArg (fun s : Set ℕ => sInf s) h

theorem wishpool_solution : wishpool_target_prop := by
  intro k hk
  refine ⟨4 * k + 5, ?_⟩
  intro n hn
  rw [cube_time_eq]
  exact fixed_k_burning_time_eq hk hn
