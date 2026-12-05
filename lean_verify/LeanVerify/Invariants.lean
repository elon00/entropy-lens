import LeanVerify.Transitions
namespace LeanVerify
def entropy_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= entropy_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
