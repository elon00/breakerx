import LeanVerify.Transitions
namespace LeanVerify
def breakerxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= breakerxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
