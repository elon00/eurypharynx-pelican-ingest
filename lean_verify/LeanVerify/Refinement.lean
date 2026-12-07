import LeanVerify.Correctness
namespace LeanVerify
def eurypharynx_pelican_ingestInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (eurypharynx_pelican_ingestMint eurypharynx_pelican_ingestInit 2 (2 * eurypharynx_pelican_ingestUnitCostWei)).isSome = true := by decide
example : eurypharynx_pelican_ingestMint { eurypharynx_pelican_ingestInit with locked := 2 } 1 eurypharynx_pelican_ingestUnitCostWei = none := by decide
example : eurypharynx_pelican_ingestAcceptOwner eurypharynx_pelican_ingestInit 0 = none := by decide
end LeanVerify
