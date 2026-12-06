import LeanVerify.Transitions
namespace LeanVerify
def somnia_insurance_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_insurance_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
