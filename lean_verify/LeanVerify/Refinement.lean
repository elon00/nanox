import LeanVerify.Correctness
namespace LeanVerify
def nanoxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nanoxMint nanoxInit 2 (2 * nanoxUnitCostWei)).isSome = true := by decide
example : nanoxMint { nanoxInit with locked := 2 } 1 nanoxUnitCostWei = none := by decide
example : nanoxAcceptOwner nanoxInit 0 = none := by decide
end LeanVerify
