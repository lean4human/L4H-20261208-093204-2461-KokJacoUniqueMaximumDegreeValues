-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.ConceptDynamics.GraphColoring.JacoUniqueMaximumValues

open D5.S0.Certificates.JacoExponentialDominationRefutation
open D5.S3.ConceptDynamics.GraphColoring.JacoDomPathDiameterRefutation
open D5.S3.ConceptDynamics.GraphColoring.JacoUniqueMaximumValues

private theorem kokEndpointTable_eq (n : ℕ) : kokEndpointTable n = endpointTable n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [kokEndpointTable, endpointTable, extendEndpoints, ih]

private theorem kokJaco_eq (n : ℕ) : kokJaco n = jaco n := by
  ext v w
  simp only [kokJaco, jaco, Adj, kokRightEndpoint, jacoRight, kokEndpointTable_eq]

private theorem maxDegree_congr {V : Type} [Fintype V] (G H : SimpleGraph V)
    [left : DecidableRel G.Adj] [right : DecidableRel H.Adj] (h : G = H) :
    G.maxDegree = H.maxDegree := by
  subst H
  have instancesEqual : left = right := Subsingleton.elim _ _
  cases instancesEqual
  rfl

private theorem kokMaxDegree_eq (n : ℕ) :
    kokMaxDegree n = ((jaco n).maxDegree : ℤ) := by
  exact congrArg (fun degree : ℕ => (degree : ℤ))
    (maxDegree_congr (kokJaco n) (jaco n) (kokJaco_eq n))

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨classify, r, _, realizes⟩ :=
    D5.S3.ConceptDynamics.GraphColoring.JacoUniqueMaximumValues.result
  refine ⟨?_, r, ?_⟩
  · simpa only [kokUniqueMaxValue, UniqueValue, kokMaxDegree_eq, kokA003622, sequenceValue]
      using classify
  · simpa only [kokMaxDegree_eq, kokA003622, sequenceValue] using realizes
