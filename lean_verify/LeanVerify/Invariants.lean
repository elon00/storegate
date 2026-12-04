import LeanVerify.Transitions
namespace LeanVerify
def storegateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= storegateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
