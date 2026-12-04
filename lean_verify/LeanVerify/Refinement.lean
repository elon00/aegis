import LeanVerify.Correctness
namespace LeanVerify
def aegisInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aegisMint aegisInit 2 (2 * aegisUnitCostWei)).isSome = true := by decide
example : aegisMint { aegisInit with locked := 2 } 1 aegisUnitCostWei = none := by decide
example : aegisAcceptOwner aegisInit 0 = none := by decide
end LeanVerify
