import LeanVerify.Transitions
namespace LeanVerify
def sentinelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sentinelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
