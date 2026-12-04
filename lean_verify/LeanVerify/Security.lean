import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_bancor_defi_analysis_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_bancor_defi_analysisMint st amt val = none := by
  simp [qmoosa_bancor_defi_analysisMint, hLock]

theorem qmoosa_bancor_defi_analysis_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_bancor_defi_analysisUnitCostWei) : qmoosa_bancor_defi_analysisMint st amt val = none := by
  unfold qmoosa_bancor_defi_analysisMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_bancor_defi_analysis_zero_owner_rejected (st : ContractState) :
    qmoosa_bancor_defi_analysisAcceptOwner st 0 = none := by
  simp [qmoosa_bancor_defi_analysisAcceptOwner]
end LeanVerify
