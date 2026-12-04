import LeanVerify.Transitions
namespace LeanVerify
def poisezSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= poisezMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
