import LeanVerify.Correctness
namespace LeanVerify
def hidenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hidenMint hidenInit 2 (2 * hidenUnitCostWei)).isSome = true := by decide
example : hidenMint { hidenInit with locked := 2 } 1 hidenUnitCostWei = none := by decide
example : hidenAcceptOwner hidenInit 0 = none := by decide
end LeanVerify
