import LeanVerify.Correctness
namespace LeanVerify
def stampzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stampzMint stampzInit 2 (2 * stampzUnitCostWei)).isSome = true := by decide
example : stampzMint { stampzInit with locked := 2 } 1 stampzUnitCostWei = none := by decide
example : stampzAcceptOwner stampzInit 0 = none := by decide
end LeanVerify
