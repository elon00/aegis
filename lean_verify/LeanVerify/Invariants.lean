import LeanVerify.Transitions
namespace LeanVerify
def aegisSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aegisMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
