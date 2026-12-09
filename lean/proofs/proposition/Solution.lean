-- trureturing-ref: 150fa8326d7ceb83d193426db10090878718f520
import Target
import D5.S3.QuantumBounds.Designs.CrossFrameWelchBoundRefutation

open D5.S3.QuantumBounds.Designs.CrossFrameWelchBoundRefutation
open scoped InnerProductSpace

private theorem crossFrameWelchBound_real_iff : crossFrameWelchBound ℝ ↔ claim := by
  constructor
  · intro h n k F G hn hk hF hG
    have hDual : crossFrameDual F G := by
      exact ⟨hG.1, by simpa only [real_inner_comm] using hG.2.1,
        by simpa only [real_inner_comm] using hG.2.2⟩
    simpa only [crossFrameCoherence, coherence, Real.norm_eq_abs, real_inner_comm] using
      h n k F G hn hk hF hDual
  · intro h n k F G hn hk hF hG
    have hDual : IsDualFrame F G := by
      exact ⟨hG.1, by simpa only [real_inner_comm] using hG.2.1,
        by simpa only [real_inner_comm] using hG.2.2⟩
    simpa only [crossFrameCoherence, coherence, Real.norm_eq_abs, real_inner_comm] using
      h n k F G hn hk hF hDual

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  exact result (crossFrameWelchBound_real_iff.mp h.1)
