-- Grounded in nanox (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nanoxUnitCostWei : Nat := 1
def nanoxMaxCap : Nat := 10000
def nanoxDecimals : Nat := 9
inductive NanoxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
