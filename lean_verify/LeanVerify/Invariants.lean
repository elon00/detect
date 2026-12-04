import LeanVerify.Transitions
namespace LeanVerify
def detectSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= detectMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
