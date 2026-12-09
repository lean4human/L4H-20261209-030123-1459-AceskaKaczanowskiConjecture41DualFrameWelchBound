import Mathlib.Analysis.InnerProductSpace.PiL2

open scoped InnerProductSpace

/-- A finite frame spans its Euclidean space. -/
def crossFrameSpans {𝕜 : Type} [RCLike 𝕜] {n k : ℕ}
    (F : Fin k → EuclideanSpace 𝕜 (Fin n)) : Prop :=
  Submodule.span 𝕜 (Set.range F) = ⊤

/-- The second family spans and both dual reconstruction identities hold.
Mathlib's inner product is linear in its second argument. -/
def crossFrameDual {𝕜 : Type} [RCLike 𝕜] {n k : ℕ}
    (F G : Fin k → EuclideanSpace 𝕜 (Fin n)) : Prop :=
  crossFrameSpans G ∧
    (∀ x, ∑ i, ⟪G i, x⟫_𝕜 • F i = x) ∧
    (∀ x, ∑ i, ⟪F i, x⟫_𝕜 • G i = x)

/-- The supremum is a maximum for a family of length at least two. -/
noncomputable def crossFrameCoherence {𝕜 : Type} [RCLike 𝕜] {n k : ℕ}
    (F G : Fin k → EuclideanSpace 𝕜 (Fin n)) : ℝ :=
  ⨆ p : {p : Fin k × Fin k // p.1 ≠ p.2}, ‖⟪G p.val.2, F p.val.1⟫_𝕜‖

def crossFrameWelchBound (𝕜 : Type) [RCLike 𝕜] : Prop :=
  ∀ (n k : ℕ) (F G : Fin k → EuclideanSpace 𝕜 (Fin n)),
    n ≤ k → 2 ≤ k → crossFrameSpans F → crossFrameDual F G →
      Real.sqrt (((n : ℝ) * k - (n : ℝ) ^ 2) /
        ((k : ℝ) ^ 2 * ((k : ℝ) - 1))) ≤ crossFrameCoherence F G

/-- Aceska and Kaczanowski, arXiv:2205.05613v3, Conjecture 41, equation (21). -/
def wishpool_target_prop : Prop :=
  crossFrameWelchBound ℝ ∧ crossFrameWelchBound ℂ
