import LeanVerify.Transitions
namespace LeanVerify
def foresxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= foresxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
