import LeanVerify.Invariants
namespace LeanVerify
theorem qatar_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : qatar_sovereign_aiExecute st n c sig = none := by
  simp [qatar_sovereign_aiExecute, hP]

theorem qatar_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    qatar_sovereign_aiExecute st n c false = none := by
  simp [qatar_sovereign_aiExecute]

theorem qatar_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : qatar_sovereign_aiExecute st n c sig = none := by
  unfold qatar_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
