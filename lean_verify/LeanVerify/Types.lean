-- Grounded in breakerx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def breakerxUnitCostWei : Nat := 100000
def breakerxMaxCap : Nat := 10000
def breakerxDecimals : Nat := 18
inductive BreakerxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
