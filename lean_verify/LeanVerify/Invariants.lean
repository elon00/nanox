import LeanVerify.Transitions
namespace LeanVerify
def nanoxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nanoxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
