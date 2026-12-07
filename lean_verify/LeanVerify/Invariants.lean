import LeanVerify.Transitions
namespace LeanVerify
def hubble_cosmic_reflectorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hubble_cosmic_reflectorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
