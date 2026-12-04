import LeanVerify.Correctness
namespace LeanVerify
def detectInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (detectMint detectInit 2 (2 * detectUnitCostWei)).isSome = true := by decide
example : detectMint { detectInit with locked := 2 } 1 detectUnitCostWei = none := by decide
example : detectAcceptOwner detectInit 0 = none := by decide
end LeanVerify
