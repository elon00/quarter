import LeanVerify.Transitions
namespace LeanVerify
def quarterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quarterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
