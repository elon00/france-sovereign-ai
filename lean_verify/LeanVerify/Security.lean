import LeanVerify.Invariants
namespace LeanVerify
theorem france_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : france_sovereign_aiExecute st n c sig = none := by
  simp [france_sovereign_aiExecute, hP]

theorem france_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    france_sovereign_aiExecute st n c false = none := by
  simp [france_sovereign_aiExecute]

theorem france_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : france_sovereign_aiExecute st n c sig = none := by
  unfold france_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
