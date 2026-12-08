import LeanVerify.Transitions
namespace LeanVerify
def bountyhunter_osSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bountyhunter_osMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
