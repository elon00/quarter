import LeanVerify.Correctness
namespace LeanVerify
def quarterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quarterMint quarterInit 2 (2 * quarterUnitCostWei)).isSome = true := by decide
example : quarterMint { quarterInit with locked := 2 } 1 quarterUnitCostWei = none := by decide
example : quarterAcceptOwner quarterInit 0 = none := by decide
end LeanVerify
