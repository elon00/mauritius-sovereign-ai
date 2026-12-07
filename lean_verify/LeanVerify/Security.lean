import LeanVerify.Invariants
namespace LeanVerify
theorem mauritius_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : mauritius_sovereign_aiExecute st n c sig = none := by
  simp [mauritius_sovereign_aiExecute, hP]

theorem mauritius_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    mauritius_sovereign_aiExecute st n c false = none := by
  simp [mauritius_sovereign_aiExecute]

theorem mauritius_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : mauritius_sovereign_aiExecute st n c sig = none := by
  unfold mauritius_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
