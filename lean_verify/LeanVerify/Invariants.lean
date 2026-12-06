import LeanVerify.Transitions
namespace LeanVerify
def saccopharynx_gulper_bufferSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= saccopharynx_gulper_bufferMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
