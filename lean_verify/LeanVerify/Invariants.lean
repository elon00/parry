import LeanVerify.Transitions
namespace LeanVerify
def parrySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= parryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
