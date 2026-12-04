import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_bancor_defi_analysisSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_bancor_defi_analysisMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
