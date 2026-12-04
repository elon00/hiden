import LeanVerify.Transitions
namespace LeanVerify
def hidenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hidenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
