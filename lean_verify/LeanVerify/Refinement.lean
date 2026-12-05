import LeanVerify.Correctness
namespace LeanVerify
def craftx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (craftx_runMint craftx_runInit 2 (2 * craftx_runUnitCostWei)).isSome = true := by decide
example : craftx_runMint { craftx_runInit with locked := 2 } 1 craftx_runUnitCostWei = none := by decide
example : craftx_runAcceptOwner craftx_runInit 0 = none := by decide
end LeanVerify
