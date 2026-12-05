import LeanVerify.Correctness
namespace LeanVerify
def merqle_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (merqle_lensMint merqle_lensInit 2 (2 * merqle_lensUnitCostWei)).isSome = true := by decide
example : merqle_lensMint { merqle_lensInit with locked := 2 } 1 merqle_lensUnitCostWei = none := by decide
example : merqle_lensAcceptOwner merqle_lensInit 0 = none := by decide
end LeanVerify
