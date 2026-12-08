import Mathlib

/-- The table at step n stores the right endpoints through vertex n.
The entry at zero is a placeholder. -/
def kokEndpointTable : ℕ → Array ℕ
  | 0 => Array.mk [0]
  | n + 1 =>
    let table := kokEndpointTable n
    let indegree := ((Finset.range (n + 1)).filter fun i =>
      1 ≤ i ∧ n + 1 ≤ table[i]!).card
    table.push (2 * (n + 1) - indegree)

def kokRightEndpoint (i : ℕ) : ℕ :=
  (kokEndpointTable i).back!

abbrev KokJacoVertex (n : ℕ) := ↑(Finset.Icc 1 n)

/-- The underlying simple graph of the linear Jaco graph on vertices 1 through n. -/
def kokJaco (n : ℕ) : SimpleGraph (KokJacoVertex n) where
  Adj v w :=
    (v.val < w.val ∧ w.val ≤ kokRightEndpoint v.val) ∨
    (w.val < v.val ∧ v.val ≤ kokRightEndpoint w.val)
  symm := ⟨fun _ _ h => h.symm⟩
  loopless := ⟨fun v h => h.elim
    (fun h' => (Nat.lt_irrefl v.val) h'.1)
    (fun h' => (Nat.lt_irrefl v.val) h'.1)⟩

private instance (n : ℕ) : DecidableRel (kokJaco n).Adj := by
  intro v w
  simp only [kokJaco]
  infer_instance

def kokMaxDegree (n : ℕ) : ℤ :=
  (kokJaco n).maxDegree

/-- A positive maximum-degree value attained at exactly one order at least two. -/
def kokUniqueMaxValue (k : ℤ) : Prop :=
  1 ≤ k ∧ ∃ n : ℕ, 2 ≤ n ∧ kokMaxDegree n = k ∧
    ∀ m : ℕ, 2 ≤ m → kokMaxDegree m = k → m = n

noncomputable def kokA003622 (t : ℕ) : ℤ :=
  ⌊(t : ℝ) * Real.goldenRatio ^ 2⌋ - 1

/-- The value classification and one infinite family realizing the sequence. -/
def wishpool_target_prop : Prop :=
  (∀ k : ℤ, 1 ≤ k → (kokUniqueMaxValue k ↔ ∃ t : ℕ, 1 ≤ t ∧ k = kokA003622 t)) ∧
  (∃ r : ℕ → ℕ, ∀ t : ℕ, 1 ≤ t →
    2 ≤ r t ∧ 1 ≤ kokA003622 t ∧ kokMaxDegree (r t) = kokA003622 t ∧
    ∀ m : ℕ, 1 ≤ m → kokMaxDegree m = kokA003622 t → m = r t)
