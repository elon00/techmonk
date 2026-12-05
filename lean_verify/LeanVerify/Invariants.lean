import LeanVerify.Transitions
namespace LeanVerify
def techmonkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= techmonkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
