import LeanVerify.Transitions
namespace LeanVerify
def singxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= singxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
