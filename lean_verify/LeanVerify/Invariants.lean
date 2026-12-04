import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_crosschain_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_crosschain_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
