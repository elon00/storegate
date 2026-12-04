-- Grounded in storegate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def storegateUnitCostWei : Nat := 100000
def storegateMaxCap : Nat := 10000
def storegateDecimals : Nat := 18
inductive StoregateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
