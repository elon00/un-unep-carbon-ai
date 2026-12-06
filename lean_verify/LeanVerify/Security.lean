import LeanVerify.Invariants
namespace LeanVerify
theorem un_unep_carbon_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : un_unep_carbon_aiExecute st n c sig = none := by
  simp [un_unep_carbon_aiExecute, hP]

theorem un_unep_carbon_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    un_unep_carbon_aiExecute st n c false = none := by
  simp [un_unep_carbon_aiExecute]

theorem un_unep_carbon_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : un_unep_carbon_aiExecute st n c sig = none := by
  unfold un_unep_carbon_aiExecute
  rw [hSeen]
  simp
end LeanVerify
