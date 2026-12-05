import LeanVerify.Transitions
namespace LeanVerify
def merqle_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= merqle_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
