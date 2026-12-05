import LeanVerify.Invariants
namespace LeanVerify
theorem educredential_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : educredential_aiExecute st n c sig = none := by
  simp [educredential_aiExecute, hP]

theorem educredential_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    educredential_aiExecute st n c false = none := by
  simp [educredential_aiExecute]

theorem educredential_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : educredential_aiExecute st n c sig = none := by
  unfold educredential_aiExecute
  rw [hSeen]
  simp
end LeanVerify
