-- Grounded in foresx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def foresxUnitCostWei : Nat := 1
def foresxMaxCap : Nat := 10000
def foresxDecimals : Nat := 9
inductive ForesxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
