import LeanVerify.Invariants
namespace LeanVerify
theorem netherlands_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : netherlands_sovereign_aiExecute st n c sig = none := by
  simp [netherlands_sovereign_aiExecute, hP]

theorem netherlands_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    netherlands_sovereign_aiExecute st n c false = none := by
  simp [netherlands_sovereign_aiExecute]

theorem netherlands_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : netherlands_sovereign_aiExecute st n c sig = none := by
  unfold netherlands_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
