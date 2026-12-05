import LeanVerify.Correctness
namespace LeanVerify
def yieldxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (yieldxMint yieldxInit 2 (2 * yieldxUnitCostWei)).isSome = true := by decide
example : yieldxMint { yieldxInit with locked := 2 } 1 yieldxUnitCostWei = none := by decide
example : yieldxAcceptOwner yieldxInit 0 = none := by decide
end LeanVerify
