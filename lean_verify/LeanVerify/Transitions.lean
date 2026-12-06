import LeanVerify.State
namespace LeanVerify
def eurypharynx_pelican_ingestMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * eurypharynx_pelican_ingestUnitCostWei then none
  else if st.totalSupply + amount > eurypharynx_pelican_ingestMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def eurypharynx_pelican_ingestAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
