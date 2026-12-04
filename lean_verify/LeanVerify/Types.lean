-- Grounded in poisez (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def poisezUnitCostWei : Nat := 1
def poisezMaxCap : Nat := 10000
def poisezDecimals : Nat := 9
inductive PoisezErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
