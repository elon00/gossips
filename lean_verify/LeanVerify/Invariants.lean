import LeanVerify.Transitions
namespace LeanVerify
def gossipsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gossipsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
