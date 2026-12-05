import LeanVerify.Transitions
namespace LeanVerify
def archimedes_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= archimedes_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
