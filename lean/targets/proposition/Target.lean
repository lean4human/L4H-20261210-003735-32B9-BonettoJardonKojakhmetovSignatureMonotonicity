import Mathlib

universe u

def BonettoSignatureTarget.IsEdgePartition {V : Type u} (F G H : SimpleGraph V) : Prop :=
  Disjoint G H ∧ G ⊔ H = F

noncomputable def BonettoSignatureTarget.mixedMatrix
    {V : Type u} [Fintype V] [DecidableEq V]
    (G H : SimpleGraph V) (weight : ℝ) : Matrix V V ℝ := by
  classical
  exact G.lapMatrix ℝ + weight • H.adjMatrix ℝ

noncomputable def BonettoSignatureTarget.signature
    {V : Type u} [Fintype V] [DecidableEq V] (Q : Matrix V V ℝ) : ℤ := by
  classical
  exact ((Q.charpoly.roots.filter (fun x => 0 < x)).card : ℤ) -
    ((Q.charpoly.roots.filter (fun x => x < 0)).card : ℤ)

def wishpool_target_prop : Prop :=
  ∀ {V : Type u} [Fintype V] [DecidableEq V] (F G H : SimpleGraph V),
    BonettoSignatureTarget.IsEdgePartition F G H →
    ∀ {s t : ℝ}, 0 < s → s ≤ t →
      BonettoSignatureTarget.signature (BonettoSignatureTarget.mixedMatrix G H t) ≤
        BonettoSignatureTarget.signature (BonettoSignatureTarget.mixedMatrix G H s)
