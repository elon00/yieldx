-- Grounded in yieldx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def yieldxUnitCostWei : Nat := 1
def yieldxMaxCap : Nat := 10000
def yieldxDecimals : Nat := 9
inductive YieldxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
