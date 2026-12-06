-- Grounded in eurypharynx-pelican-ingest (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def eurypharynx_pelican_ingestUnitCostWei : Nat := 100000
def eurypharynx_pelican_ingestMaxCap : Nat := 10000
def eurypharynx_pelican_ingestDecimals : Nat := 18
inductive EurypharynxPelicanIngestErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
