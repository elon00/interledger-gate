import LeanVerify.Transitions
namespace LeanVerify
def interledger_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= interledger_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
