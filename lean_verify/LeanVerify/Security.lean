import LeanVerify.Invariants
namespace LeanVerify
theorem united_states_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : united_states_sovereign_aiExecute st n c sig = none := by
  simp [united_states_sovereign_aiExecute, hP]

theorem united_states_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    united_states_sovereign_aiExecute st n c false = none := by
  simp [united_states_sovereign_aiExecute]

theorem united_states_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : united_states_sovereign_aiExecute st n c sig = none := by
  unfold united_states_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
