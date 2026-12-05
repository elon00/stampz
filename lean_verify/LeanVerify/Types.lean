-- Grounded in stampz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stampzUnitCostWei : Nat := 1
def stampzMaxCap : Nat := 10000
def stampzDecimals : Nat := 9
inductive StampzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
