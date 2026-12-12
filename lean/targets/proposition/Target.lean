import Mathlib

def wishpool_target_prop : Prop :=
  let sortable := fun (r s n : ℕ) (π : Equiv.Perm (Fin n)) =>
    let State := List (Fin n) × List (Fin n) × List (Fin n)
    let step : State → State → Prop := fun before after =>
      (∃ (x : Fin n) (input stackPrefix stackSuffix output : List (Fin n)),
        stackPrefix.length < r ∧
        before = (x :: input, stackPrefix ++ stackSuffix, output) ∧
        after = (input, stackPrefix ++ (x :: stackSuffix), output)) ∨
      (∃ (x : Fin n) (input stackPrefix stackSuffix output : List (Fin n)),
        stackPrefix.length < s ∧
        before = (input, stackPrefix ++ (x :: stackSuffix), output) ∧
        after = (input, stackPrefix ++ stackSuffix, output ++ [x]))
    Relation.ReflTransGen step
      (List.ofFn (fun i : Fin n => π i), [], [])
      ([], [], List.ofFn (fun i : Fin n => i))
  let count := fun (r s n : ℕ) =>
    Nat.card { π : Equiv.Perm (Fin n) // sortable r s n π }
  ∀ r s : ℕ, 1 ≤ r → 1 ≤ s →
    let F : PowerSeries ℚ := PowerSeries.mk (fun n => (count r s n : ℚ))
    let coefficientMap : Polynomial ℚ →+* PowerSeries ℚ :=
      Polynomial.eval₂RingHom (algebraMap ℚ (PowerSeries ℚ))
        (PowerSeries.X : PowerSeries ℚ)
    ∃ P : Polynomial (Polynomial ℚ), P ≠ 0 ∧ Polynomial.eval₂ coefficientMap F P = 0
