import LeanVerify.Transitions
namespace LeanVerify
def yieldxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= yieldxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
