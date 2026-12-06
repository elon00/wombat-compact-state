import LeanVerify.Transitions
namespace LeanVerify
def wombat_compact_stateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wombat_compact_stateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
