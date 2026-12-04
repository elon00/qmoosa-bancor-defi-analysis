import LeanVerify.State
namespace LeanVerify
def qmoosa_bancor_defi_analysisMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * qmoosa_bancor_defi_analysisUnitCostWei then none
  else if st.totalSupply + amount > qmoosa_bancor_defi_analysisMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def qmoosa_bancor_defi_analysisAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
