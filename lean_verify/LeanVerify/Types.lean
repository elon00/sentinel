-- Grounded in sentinel (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sentinelUnitCostWei : Nat := 100000
def sentinelMaxCap : Nat := 10000
def sentinelDecimals : Nat := 18
inductive SentinelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
