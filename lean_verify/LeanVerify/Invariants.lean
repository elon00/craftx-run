import LeanVerify.Transitions
namespace LeanVerify
def craftx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= craftx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
