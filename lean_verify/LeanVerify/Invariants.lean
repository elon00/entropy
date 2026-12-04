import LeanVerify.Transitions
namespace LeanVerify
def entropySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= entropyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
