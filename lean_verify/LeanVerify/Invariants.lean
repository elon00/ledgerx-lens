import LeanVerify.Transitions
namespace LeanVerify
def ledgerx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ledgerx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
