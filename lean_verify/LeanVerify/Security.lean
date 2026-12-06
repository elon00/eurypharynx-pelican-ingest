import LeanVerify.Invariants
namespace LeanVerify
theorem eurypharynx_pelican_ingest_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : eurypharynx_pelican_ingestMint st amt val = none := by
  simp [eurypharynx_pelican_ingestMint, hLock]

theorem eurypharynx_pelican_ingest_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * eurypharynx_pelican_ingestUnitCostWei) : eurypharynx_pelican_ingestMint st amt val = none := by
  unfold eurypharynx_pelican_ingestMint
  simp [Nat.not_le_of_lt hUnder]

theorem eurypharynx_pelican_ingest_zero_owner_rejected (st : ContractState) :
    eurypharynx_pelican_ingestAcceptOwner st 0 = none := by
  simp [eurypharynx_pelican_ingestAcceptOwner]
end LeanVerify
