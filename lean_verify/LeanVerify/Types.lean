-- Grounded in quarter (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def quarterUnitCostWei : Nat := 1
def quarterMaxCap : Nat := 10000
def quarterDecimals : Nat := 9
inductive QuarterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
