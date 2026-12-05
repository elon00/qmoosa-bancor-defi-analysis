import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_bancor_defi_analysisInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_bancor_defi_analysisMint qmoosa_bancor_defi_analysisInit 2 (2 * qmoosa_bancor_defi_analysisUnitCostWei)).isSome = true := by decide
example : qmoosa_bancor_defi_analysisMint { qmoosa_bancor_defi_analysisInit with locked := 2 } 1 qmoosa_bancor_defi_analysisUnitCostWei = none := by decide
example : qmoosa_bancor_defi_analysisAcceptOwner qmoosa_bancor_defi_analysisInit 0 = none := by decide
end LeanVerify
