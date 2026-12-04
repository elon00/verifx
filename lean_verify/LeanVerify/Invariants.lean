import LeanVerify.Transitions
namespace LeanVerify
def verifxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= verifxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
