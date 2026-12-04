import LeanVerify.Transitions
namespace LeanVerify
def factionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= factionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
