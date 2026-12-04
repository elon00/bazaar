import LeanVerify.Transitions
namespace LeanVerify
def bazaarSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bazaarMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
