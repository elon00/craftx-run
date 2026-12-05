-- Grounded in craftx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def craftx_runUnitCostWei : Nat := 100000
def craftx_runMaxCap : Nat := 10000
def craftx_runDecimals : Nat := 18
inductive CraftxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
