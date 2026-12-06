import LeanVerify.Transitions
namespace LeanVerify
def rlvault_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rlvault_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
