import LeanVerify.Security
namespace LeanVerify
theorem eurypharynx_pelican_ingest_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : eurypharynx_pelican_ingestMint st amt val = some st') :
    st'.totalSupply <= eurypharynx_pelican_ingestMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold eurypharynx_pelican_ingestMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem eurypharynx_pelican_ingest_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : eurypharynx_pelican_ingestMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold eurypharynx_pelican_ingestMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
