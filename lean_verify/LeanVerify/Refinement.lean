import LeanVerify.Correctness
namespace LeanVerify
def entropy_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (entropy_lensMint entropy_lensInit 2 (2 * entropy_lensUnitCostWei)).isSome = true := by decide
example : entropy_lensMint { entropy_lensInit with locked := 2 } 1 entropy_lensUnitCostWei = none := by decide
example : entropy_lensAcceptOwner entropy_lensInit 0 = none := by decide
end LeanVerify
