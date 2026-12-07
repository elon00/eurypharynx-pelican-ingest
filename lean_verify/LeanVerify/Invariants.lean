import LeanVerify.Transitions
namespace LeanVerify
def eurypharynx_pelican_ingestSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= eurypharynx_pelican_ingestMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
