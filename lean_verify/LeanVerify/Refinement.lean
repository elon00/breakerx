import LeanVerify.Correctness
namespace LeanVerify
def breakerxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (breakerxMint breakerxInit 2 (2 * breakerxUnitCostWei)).isSome = true := by decide
example : breakerxMint { breakerxInit with locked := 2 } 1 breakerxUnitCostWei = none := by decide
example : breakerxAcceptOwner breakerxInit 0 = none := by decide
end LeanVerify
