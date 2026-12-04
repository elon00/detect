-- Grounded in detect (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def detectUnitCostWei : Nat := 1
def detectMaxCap : Nat := 10000
def detectDecimals : Nat := 9
inductive DetectErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
