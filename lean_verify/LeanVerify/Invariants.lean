import LeanVerify.Transitions
namespace LeanVerify
def stampzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stampzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
