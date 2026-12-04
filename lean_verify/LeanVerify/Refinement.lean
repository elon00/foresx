import LeanVerify.Correctness
namespace LeanVerify
def foresxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (foresxMint foresxInit 2 (2 * foresxUnitCostWei)).isSome = true := by decide
example : foresxMint { foresxInit with locked := 2 } 1 foresxUnitCostWei = none := by decide
example : foresxAcceptOwner foresxInit 0 = none := by decide
end LeanVerify
