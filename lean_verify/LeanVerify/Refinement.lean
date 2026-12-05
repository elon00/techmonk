import LeanVerify.Correctness
namespace LeanVerify
def techmonkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (techmonkMint techmonkInit 2 (2 * techmonkUnitCostWei)).isSome = true := by decide
example : techmonkMint { techmonkInit with locked := 2 } 1 techmonkUnitCostWei = none := by decide
example : techmonkAcceptOwner techmonkInit 0 = none := by decide
end LeanVerify
