import LeanVerify.Transitions
namespace LeanVerify
def tpmguard_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tpmguard_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
