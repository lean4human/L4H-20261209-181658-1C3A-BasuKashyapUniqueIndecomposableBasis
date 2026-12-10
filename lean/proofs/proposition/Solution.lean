-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.SubspaceCodes.BasuKashyapUniqueIndecomposableBasisRefutation

/-- The upstream counterexample refutes the full frozen target. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  apply D5.S3.Combinatorics.SubspaceCodes.BasuKashyapUniqueIndecomposableBasisRefutation.result
  unfold D5.S3.Combinatorics.SubspaceCodes.BasuKashyapUniqueIndecomposableBasisRefutation.claim
  intro F field fintype n L
  exact h F field fintype n L.U L.botMem L.op L.assoc L.comm
    L.leftId L.rightId L.inverse L.self L.isometry
